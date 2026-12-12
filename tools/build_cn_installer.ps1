$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$iss = 'C:\Users\PC\Desktop\2\tools\cn_installer.iss'
$iscc = 'C:\Users\PC\AppData\Local\Programs\Inno Setup 6\ISCC.exe'

# Inno Setup needs UTF-8 with BOM for non-ASCII text
$text = [System.IO.File]::ReadAllText($iss, [Text.UTF8Encoding]::new($false))
[System.IO.File]::WriteAllText($iss, $text, [Text.UTF8Encoding]::new($true))
Write-Output 'ISS_REWRITTEN_UTF8_BOM'

if (-not (Test-Path $iscc)) { Write-Output 'NO_ISCC'; exit 2 }

$dist = 'C:\Users\PC\Desktop\2\dist'
if (-not (Test-Path $dist)) { New-Item -ItemType Directory -Force -Path $dist | Out-Null }

$log = 'C:\Users\PC\Desktop\2\tools\iscc.log'
& $iscc '/Qp' "/O$dist" $iss > $log 2>&1
Write-Output ('ISCC_EXIT=' + $LASTEXITCODE)
Get-Content $log -Tail 30
foreach ($f in (Get-ChildItem $dist -File -ErrorAction SilentlyContinue)) {
   Write-Output ('OUT ' + $f.Name + ' ' + [math]::Round($f.Length / 1MB, 1) + ' MB')
}
