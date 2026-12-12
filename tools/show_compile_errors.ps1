$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$lines = Get-Content 'C:\Users\PC\Desktop\2\tools\build_java_all.log' -Encoding Default
# Show lines around javac errors (GBK decoded) - look for symbol errors with caret lines
$lines | Where-Object { $_ -match '^\s*\^|symbol:|location:|需要:|找到:|required:|found:' } | Select-Object -First 20
Write-Output '=== LAST 40 LINES BEFORE FAILURE ==='
$failIdx = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
   if ($lines[$i] -match 'BUILD FAILED') { $failIdx = $i; break }
}
if ($failIdx -gt 0) {
   $lines | Select-Object -Skip ($fail - 40) -First 40
}
