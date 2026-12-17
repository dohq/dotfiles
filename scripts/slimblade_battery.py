#!/usr/bin/env python3
"""Kensington SlimBlade Pro (2.4GHz レシーバ) のベンダー HID レポートを読む。

このトラックボールはドングル接続時に標準の HID バッテリー usage を持たないため
/sys/class/power_supply には現れない。代わりにベンダー定義の Feature レポート
0x06 (usage page 0xFF04) が 8 バイトを返す:

    00 02 64 64 64 5b f4 1b
                   ^^ ここがバッテリー残量パーセントと推測（未確証）

0x64(=100) が3つ並ぶのは KensingtonWorks 側の設定値と思われる。オフセット 5 の
値だけが 0-100 の範囲に収まっており、残量の候補。減り方を確認するため --log で
記録を残し、確証が得られたら BATTERY_OFFSET を確定させること。

hidraw は 0666 なので root 権限は不要。
"""

import argparse
import fcntl
import json
import os
import sys
import time
from pathlib import Path

VENDOR_ID = 0x047D
PRODUCT_ID = 0x80D6
REPORT_ID = 0x06
REPORT_LEN = 32  # 実際は 8 バイト返るが、余裕を持って要求する
BATTERY_OFFSET = 5  # 未確証


def _ioc(direction, letter, nr, size):
    return (direction << 30) | (size << 16) | (ord(letter) << 8) | nr


def get_feature(fd, report_id, size):
    """HIDIOCGFEATURE で Feature レポートを取得し、レポート ID を除いた中身を返す。"""
    buf = bytearray(size + 1)
    buf[0] = report_id
    n = fcntl.ioctl(fd, _ioc(3, "H", 0x07, len(buf)), buf, True)
    return bytes(buf[1:n])


def find_hidraw():
    """レポート 0x06 に応答する hidraw を探す。インタフェース番号は接続順で変わる。"""
    for node in sorted(Path("/sys/class/hidraw").glob("hidraw*")):
        uevent = (node / "device" / "uevent").read_text()
        if f"HID_ID=0003:{VENDOR_ID:08X}:{PRODUCT_ID:08X}" not in uevent.upper():
            continue
        dev = f"/dev/{node.name}"
        try:
            fd = os.open(dev, os.O_RDWR)
        except OSError:
            continue
        try:
            payload = get_feature(fd, REPORT_ID, REPORT_LEN)
        except OSError:
            payload = b""
        finally:
            os.close(fd)
        if any(payload):
            return dev, payload
    return None, b""


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--raw", action="store_true", help="レポート全体を hex で表示")
    parser.add_argument("--json", action="store_true", help="waybar 向けの JSON を出力")
    parser.add_argument("--log", metavar="FILE", help="タイムスタンプ付きで追記記録する")
    args = parser.parse_args()

    dev, payload = find_hidraw()
    if not payload:
        print("SlimBlade Pro が見つかりません（レシーバ未接続、または電源off）", file=sys.stderr)
        return 1

    level = payload[BATTERY_OFFSET]
    hexdump = payload.hex(" ")

    if args.log:
        with open(args.log, "a") as f:
            f.write(f"{time.strftime('%Y-%m-%dT%H:%M:%S%z')}\t{hexdump}\n")

    if args.json:
        print(json.dumps({
            "text": f"{level}%",
            "tooltip": f"SlimBlade Pro (推定): {level}%\n{dev}  report 0x{REPORT_ID:02x}: {hexdump}",
            "percentage": level,
        }))
    elif args.raw:
        print(f"{dev}  report 0x{REPORT_ID:02x}: {hexdump}")
    else:
        print(level)
    return 0


if __name__ == "__main__":
    sys.exit(main())
