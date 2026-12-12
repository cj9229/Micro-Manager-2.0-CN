param(
   [string]$App = 'C:\Users\PC\Desktop\2\verify-install',
   [int]$Wait = 40
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$java = Join-Path $App 'jre\bin\java.exe'
$log  = Join-Path $App 'run.log'

Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2
if (Test-Path $log) { Remove-Item $log -Force }
if (Test-Path ($log + '.err')) { Remove-Item ($log + '.err') -Force }

$argLine = '-Xmx2000m -Dmm.i18n=true -cp "' + $App + '\ij.jar;' + $App + '\plugins\Micro-Manager\*" org.micromanager.internal.MMStudio'
$proc = Start-Process -FilePath $java -ArgumentList $argLine -WorkingDirectory $App -PassThru `
   -RedirectStandardOutput $log -RedirectStandardError ($log + '.err') -WindowStyle Hidden
Write-Output ('PID=' + $proc.Id)
Start-Sleep -Seconds $Wait
$proc.Refresh()
Write-Output ('HAS_EXITED=' + $proc.HasExited)
