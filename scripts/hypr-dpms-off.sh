#!/usr/bin/env sh
# Lua 設定の Hyprland では `dispatch dpms off` が構文エラーになるため hl.dsp 形式で呼ぶ。
/usr/sbin/hyprctl dispatch 'hl.dsp.dpms({ action = "off" })'
