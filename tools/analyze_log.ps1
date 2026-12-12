$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$lines = Get-Content 'C:\Users\PC\Desktop\2\tools\build_java_all.log' -Encoding Default
$errors = $lines | Where-Object {
   $_ -match '错误:|error:|\.java:\d+:'
}
Write-Output ('ERROR_LINES=' + $errors.Count)
$errors | Select-Object -First 30
