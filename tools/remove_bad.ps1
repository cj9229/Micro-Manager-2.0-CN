$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$f = 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts\compile\cdm-core-5.5.3.jar'
if (Test-Path $f) {
   Remove-Item $f -Force
   Write-Output 'removed corrupted cdm-core jar'
} else {
   Write-Output 'file not found'
}
$small = Get-ChildItem 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts' -Recurse -File -Filter '*.jar' | Where-Object { $_.Length -lt 1000 }
Write-Output ('suspicious small jars: ' + $small.Count)
$small | ForEach-Object { Write-Output $_.FullName }
