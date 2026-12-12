$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
foreach ($enc in @('UTF8','Default')) {
   Write-Output "=== ENCODING: $enc ==="
   $lines = Get-Content 'C:\Users\PC\Desktop\2\tools\build_java_all.log' -Encoding $enc
   $lines | Where-Object { $_ -match 'error:|错误|\.java:\d+:' } | Select-Object -First 15
}
Write-Output '=== TAIL 45 ==='
$lines = Get-Content 'C:\Users\PC\Desktop\2\tools\build_java_all.log' -Encoding Default
$lines | Select-Object -Last 45
