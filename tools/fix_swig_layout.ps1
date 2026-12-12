$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\build\intermediates\Swig'
$sub = Join-Path $dir 'mmcorej'
if (-not (Test-Path $sub)) { New-Item -ItemType Directory -Force -Path $sub | Out-Null }
Get-ChildItem $dir -File -Filter '*.java' | ForEach-Object {
   Move-Item $_.FullName (Join-Path $sub $_.Name) -Force
}
Write-Output ('MOVED=' + (Get-ChildItem $sub -Filter '*.java').Count)
Write-Output ('REMAINING_ROOT=' + (Get-ChildItem $dir -File -Filter '*.java').Count)
