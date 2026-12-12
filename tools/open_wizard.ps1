$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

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
Start-Sleep -Seconds 4
[System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
Start-Sleep -Seconds 4

$bounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bmp = New-Object System.Drawing.Bitmap($bounds.Width, $bounds.Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($bounds.Location, [System.Drawing.Point]::Empty, $bounds.Size)
$bmp.Save('C:\Users\PC\Desktop\2\tools\step1_main.png', [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
Get-Process java -ErrorAction SilentlyContinue | Select-Object Id,MainWindowTitle | Format-Table -AutoSize
Write-Output 'STEP1_DONE'
