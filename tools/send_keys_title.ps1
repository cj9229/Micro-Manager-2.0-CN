param(
   [Parameter(Mandatory=$true)][string]$TitleLike,
   [string]$Keys = '{F10}',
   [int]$WaitMs = 800
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Windows.Forms
Add-Type @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public class WinAct {
   public delegate bool EnumProc(IntPtr h, IntPtr p);
   [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr p);
   [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
   [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
   [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
   [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int cmd);
   public static IntPtr Find(string part) {
      IntPtr found = IntPtr.Zero;
      EnumWindows(delegate(IntPtr h, IntPtr p) {
         if (!IsWindowVisible(h)) return true;
         StringBuilder sb = new StringBuilder(512);
         GetWindowText(h, sb, sb.Capacity);
         string t = sb.ToString();
         if (t.Contains(part)) { found = h; return false; }
         return true;
      }, IntPtr.Zero);
      return found;
   }
}
"@
$h = [WinAct]::Find($TitleLike)
if ($h -eq [IntPtr]::Zero) { Write-Output 'WINDOW_NOT_FOUND'; exit 1 }
[WinAct]::ShowWindow($h, 3) | Out-Null
[WinAct]::SetForegroundWindow($h) | Out-Null
Start-Sleep -Milliseconds 800
$sh = New-Object -ComObject WScript.Shell
foreach ($p in $Keys.Split('|')) {
   if ($p -eq '') { continue }
   $sh.SendKeys($p)
   Start-Sleep -Milliseconds $WaitMs
}
Write-Output 'SENT'
