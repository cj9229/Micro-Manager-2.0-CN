param([int]$OwnerPid)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$sh = New-Object -ComObject WScript.Shell
$ok = $sh.AppActivate($OwnerPid)
Write-Output ('APPACTIVATE=' + $ok)
Start-Sleep -Milliseconds 700
$sh.SendKeys('{ENTER}')
Start-Sleep -Milliseconds 1500
$sh.SendKeys('{ENTER}')
Start-Sleep -Seconds 2
Write-Output 'SENT'
