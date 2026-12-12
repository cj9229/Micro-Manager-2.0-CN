param(
   [int]$OwnerPid,
   [int]$Dx,
   [int]$Dy,
   [string]$Dst = 'C:\Users\PC\Desktop\2\tools\click_shot.png',
   [int]$Wait = 2
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type @'
using System;
using System.Runtime.InteropServices;
public class Ui {
   [StructLayout(LayoutKind.Sequential)]
   public struct RECT { public int Left, Top, Right, Bottom; }
   [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
   [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
   [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
   [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint dx, uint dy, uint d, IntPtr e);
   public const uint LEFTDOWN = 0x0002;
   public const uint LEFTUP = 0x0004;
}
'@

$proc = Get-Process -Id $OwnerPid -ErrorAction Stop
$h = $proc.MainWindowHandle
if ($h -eq [IntPtr]::Zero) { Write-Output 'NO_WINDOW'; exit 1 }

$r = New-Object Ui+RECT
[void][Ui]::GetWindowRect($h, [ref]$r)
[void][Ui]::SetForegroundWindow($h)
Start-Sleep -Milliseconds 600

$tx = $r.Left + $Dx
$ty = $r.Top + $Dy
[void][Ui]::SetCursorPos($tx, $ty)
Start-Sleep -Milliseconds 200
[Ui]::mouse_event([Ui]::LEFTDOWN, 0, 0, 0, [IntPtr]::Zero)
Start-Sleep -Milliseconds 80
[Ui]::mouse_event([Ui]::LEFTUP, 0, 0, 0, [IntPtr]::Zero)

Start-Sleep -Seconds $Wait

$w = $r.Right - $r.Left
$hh = $r.Bottom - $r.Top
$bmp = New-Object System.Drawing.Bitmap $w, $hh
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($r.Left, $r.Top, 0, 0, $bmp.Size)
$bmp.Save($Dst, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()
$bmp.Dispose()
Write-Output ('CLICKED ' + $tx + ',' + $ty + ' SHOT=' + $Dst)
