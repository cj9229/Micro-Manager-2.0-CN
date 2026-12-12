$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class W32b {
   [DllImport("user32.dll")] public static extern bool SetCursorPos(int X, int Y);
   [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint dx, uint dy, uint d, IntPtr e);
   [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
   [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
}
"@

$JAVA = 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin\java.exe'
$MM = 'C:\Users\PC\Desktop\2\micro-manager-main'
Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

$cp = @()
$cp += "$MM\build\Java\MMJ_.jar"
$cp += "$MM\build\Java\MMCoreJ.jar"
$cp += "$MM\build\Java\MMAcqEngine.jar"
$cp += "$MM\build\Java\AntExtensions.jar"
$cp += "$MM\build\Java\MM2MacroExtensions_.jar"
Get-ChildItem "$MM\dependencies\artifacts" -Recurse -File -Filter '*.jar' | ForEach-Object { $cp += $_.FullName }
$cpStr = $cp -join ';'
$argStr = '-Djava.library.path=' + $MM + '\build\Java -cp "' + $cpStr + '" org.micromanager.internal.MMStudio'
Start-Process -FilePath $JAVA -ArgumentList $argStr -WorkingDirectory "$MM\build\Java"

Start-Sleep -Seconds 16
[System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
Start-Sleep -Seconds 9
[System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
Start-Sleep -Seconds 3
[System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
Start-Sleep -Seconds 3

$proc = Get-Process java -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like '*Micro-Manager*' } | Select-Object -First 1
if ($proc) {
   [W32b]::ShowWindow($proc.MainWindowHandle, 3) | Out-Null
   [W32b]::SetForegroundWindow($proc.MainWindowHandle) | Out-Null
   Start-Sleep -Seconds 2
   # 点击"设备"菜单
   [W32b]::SetCursorPos(145, 66) | Out-Null
   Start-Sleep -Milliseconds 400
   [W32b]::mouse_event(0x0002,0,0,0,[IntPtr]::Zero)
   [W32b]::mouse_event(0x0004,0,0,0,[IntPtr]::Zero)
   Start-Sleep -Seconds 2
   # 键盘选中第2项 Hardware Configuration Wizard 并回车
   [System.Windows.Forms.SendKeys]::SendWait("{DOWN}{DOWN}{ENTER}")
   Start-Sleep -Seconds 6
}

$bounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bmp = New-Object System.Drawing.Bitmap($bounds.Width, $bounds.Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($bounds.Location, [System.Drawing.Point]::Empty, $bounds.Size)
$bmp.Save('C:\Users\PC\Desktop\2\tools\wizard.png', [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
Get-Process java -ErrorAction SilentlyContinue | Select-Object Id,MainWindowTitle | Format-Table -AutoSize
Write-Output 'WIZARD_SHOT'
