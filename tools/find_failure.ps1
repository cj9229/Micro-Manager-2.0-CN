$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$lines = Get-Content 'C:\Users\PC\Desktop\2\tools\build_java_all.log' -Encoding Default
$idx = 0
for ($i = 0; $i -lt $lines.Count; $i++) {
   if ($lines[$i] -match 'BUILD FAILED|BUILD SUCCESSFUL|编译失败|Compilation failed|FAILED') { $idx = $i; break }
}
Write-Output ('FOUND_AT=' + $idx)
$start = [Math]::Max(0, $idx - 5)
$lines | Select-Object -Skip $start -First 30
