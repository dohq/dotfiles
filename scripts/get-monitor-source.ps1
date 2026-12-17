# 現在の入力ソースコードを読む
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class Dxva {
    [DllImport("dxva2.dll")]
    public static extern bool GetVCPFeatureAndVCPFeatureReply(
        IntPtr hMonitor, byte bVCPCode, out uint pvct,
        out uint pdwCurrentValue, out uint pdwMaximumValue);
    [DllImport("dxva2.dll")]
    public static extern bool SetVCPFeature(IntPtr hMonitor, byte bVCPCode, uint dwNewValue);
    [DllImport("dxva2.dll")]
    public static extern bool GetNumberOfPhysicalMonitorsFromHMONITOR(IntPtr hMonitor, out uint pdwNumberOfPhysicalMonitors);
    [StructLayout(LayoutKind.Sequential)]
    public struct PHYSICAL_MONITOR {
        public IntPtr hPhysicalMonitor;
        [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 128)]
        public string szPhysicalMonitorDescription;
    }
    [DllImport("dxva2.dll")]
    public static extern bool GetPhysicalMonitorsFromHMONITOR(IntPtr hMonitor, uint dwPhysicalMonitorArraySize, [Out] PHYSICAL_MONITOR[] pPhysicalMonitorArray);
    [DllImport("user32.dll")]
    public static extern IntPtr MonitorFromWindow(IntPtr hwnd, uint dwFlags);
}
"@

$hMon = [Dxva]::MonitorFromWindow([IntPtr]::Zero, 2) # MONITOR_DEFAULTTOPRIMARY
[uint32]$num = 0
[Dxva]::GetNumberOfPhysicalMonitorsFromHMONITOR($hMon, [ref]$num)
$mons = New-Object Dxva+PHYSICAL_MONITOR[] $num
[Dxva]::GetPhysicalMonitorsFromHMONITOR($hMon, $num, $mons)
$h = $mons[0].hPhysicalMonitor

[uint32]$vt=0; [uint32]$cur=0; [uint32]$max=0
[Dxva]::GetVCPFeatureAndVCPFeatureReply($h, 0x60, [ref]$vt, [ref]$cur, [ref]$max)
"Current input code: 0x{0:X}" -f $cur
