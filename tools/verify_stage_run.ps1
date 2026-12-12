$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$app = 'C:\Users\PC\Desktop\2\stage\Release\x64'
$java = Join-Path $app 'jre\bin\java.exe'
$log  = 'C:\Users\PC\Desktop\2\tools\stage_run.log'

Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2
if (Test-Path $log) { Remove-Item $log -Force }
if (Test-Path ($log + '.err')) { Remove-Item ($log + '.err') -Force }

$argLine = '-Xmx2000m -Dmm.i18n=true -cp "' + $app + '\ij.jar;' + $app + '\plugins\Micro-Manager\*" org.micromanager.internal.MMStudio'
$proc = Start-Process -FilePath $java -ArgumentList $argLine -WorkingDirectory $app -PassThru `
   -RedirectStandardOutput $log -RedirectStandardError ($log + '.err') -WindowStyle Hidden
Write-Output ('PID=' + $proc.Id)
Start-Sleep -Seconds 40
$proc.Refresh()
Write-Output ('HAS_EXITED=' + $proc.HasExited)
if (Test-Path ($log + '.err')) {
   Write-Output '--- stderr head ---'
   Get-Content ($log + '.err') -TotalCount 12
}
