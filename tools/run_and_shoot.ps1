param(
   [int]$Wait = 25,
   [string]$Shot = 'C:\Users\PC\Desktop\2\tools\shot.png',
   [string]$Dump = ''
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$MM = 'C:\Program Files\Micro-Manager-2.0'
$Out = 'C:\Users\PC\Desktop\2\mm_patch'

$dumpArg = ''
if ($Dump -ne '') { $dumpArg = ' -Dmm.i18n.dump="' + $Dump + '"' }
$argLine = '-Xmx2000m -Dmm.i18n=true' + $dumpArg + ' -cp "' + $Out + ';' + $MM + '\ij.jar;' + $MM + '\plugins\Micro-Manager\*" org.micromanager.internal.MMStudio'
Write-Output ('ARGS=' + $argLine)

$proc = Start-Process -FilePath (Join-Path $MM 'jre\bin\java.exe') -ArgumentList $argLine -WorkingDirectory $MM -PassThru
Write-Output ('PID=' + $proc.Id)

Start-Sleep -Seconds $Wait
$proc.Refresh()
Write-Output ('HAS_EXITED=' + $proc.HasExited)
if ($proc.HasExited) { Write-Output ('EXIT_CODE=' + $proc.ExitCode) }

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type @'
using System;
using System.Runtime.InteropServices;
public class Win32Rect {
   [StructLayout(LayoutKind.Sequential)]
   public struct RECT { public int Left, Top, Right, Bottom; }
   [DllImport("user32.dll")]
   public static extern bool GetWindowRect(IntPtr hWnd, out RECT rect);
   [DllImport("user32.dll")]
   public static extern bool SetForegroundWindow(IntPtr hWnd);
}
'@

$handle = $proc.MainWindowHandle
$rect = New-Object Win32Rect+RECT
$ok = $false
if ($handle -ne [IntPtr]::Zero) {
   [void][Win32Rect]::SetForegroundWindow($handle)
   Start-Sleep -Milliseconds 800
   $ok = [Win32Rect]::GetWindowRect($handle, [ref]$rect)
}

if ($ok) {
   $w = $rect.Right - $rect.Left
   $h = $rect.Bottom - $rect.Top
   Write-Output ('WINDOW=' + $rect.Left + ',' + $rect.Top + ' ' + $w + 'x' + $h)
   $bmp = New-Object System.Drawing.Bitmap $w, $h
   $g = [System.Drawing.Graphics]::FromImage($bmp)
   $g.CopyFromScreen($rect.Left, $rect.Top, 0, 0, $bmp.Size)
} else {
   Write-Output 'WINDOW=none, capturing full screen'
   $vs = [System.Windows.Forms.SystemInformation]::VirtualScreen
   $bmp = New-Object System.Drawing.Bitmap $vs.Width, $vs.Height
   $g = [System.Drawing.Graphics]::FromImage($bmp)
   $g.CopyFromScreen($vs.Left, $vs.Top, 0, 0, $bmp.Size)
}
$bmp.Save($Shot, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()
$bmp.Dispose()
Write-Output ('SHOT=' + $Shot)
