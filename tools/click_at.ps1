param(
   [Parameter(Mandatory=$true)][int]$X,
   [Parameter(Mandatory=$true)][int]$Y,
   [string]$Dst = 'C:\Users\PC\Desktop\2\tools\click.png',
   [int]$WaitMs = 1200,
   [switch]$FullScreen,
   [int]$OwnerPid = 0
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class W32Click {
   [DllImport("user32.dll")] public static extern bool SetCursorPos(int X, int Y);
   [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint dx, uint dy, uint d, IntPtr e);
   [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
}
"@

if ($OwnerPid -gt 0) {
   $p = Get-Process -Id $OwnerPid -ErrorAction SilentlyContinue
   if ($p -and $p.MainWindowHandle -ne 0) {
      [W32Click]::SetForegroundWindow($p.MainWindowHandle) | Out-Null
      Start-Sleep -Milliseconds 600
   }
}

[W32Click]::SetCursorPos($X, $Y) | Out-Null
Start-Sleep -Milliseconds 250
[W32Click]::mouse_event(0x0002, 0, 0, 0, [IntPtr]::Zero)
[W32Click]::mouse_event(0x0004, 0, 0, 0, [IntPtr]::Zero)
Start-Sleep -Milliseconds $WaitMs

if ($FullScreen) {
   $bounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
   $bmp = New-Object System.Drawing.Bitmap($bounds.Width, $bounds.Height)
   $g = [System.Drawing.Graphics]::FromImage($bmp)
   $g.CopyFromScreen($bounds.Location, [System.Drawing.Point]::Empty, $bounds.Size)
} else {
   $bounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
   $bmp = New-Object System.Drawing.Bitmap($bounds.Width, $bounds.Height)
   $g = [System.Drawing.Graphics]::FromImage($bmp)
   $g.CopyFromScreen($bounds.Location, [System.Drawing.Point]::Empty, $bounds.Size)
}
$bmp.Save($Dst, [System.Drawing.Imaging.ImageFormat]::Png)
Write-Output ('SHOT=' + $Dst + ' ' + $bmp.Width + 'x' + $bmp.Height)
$g.Dispose(); $bmp.Dispose()
