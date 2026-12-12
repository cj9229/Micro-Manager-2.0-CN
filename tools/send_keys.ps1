param(
   [int]$OwnerPid,
   [string]$Keys = '{F10}',
   [int]$WaitMs = 900
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$sh = New-Object -ComObject WScript.Shell
$ok = $sh.AppActivate($OwnerPid)
Write-Output ('APPACTIVATE=' + $ok)
Start-Sleep -Milliseconds 700
$parts = $Keys.Split('|')
foreach ($p in $parts) {
   if ($p -eq '') { continue }
   $sh.SendKeys($p)
   Start-Sleep -Milliseconds $WaitMs
}
Write-Output 'SENT'
