$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$roots = @(
   'C:\Program Files',
   'C:\Program Files (x86)',
   (Join-Path $env:LOCALAPPDATA 'Programs'),
   (Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages')
)
$found = $null
foreach ($r in $roots) {
   if (-not (Test-Path $r)) { continue }
   $hits = Get-ChildItem $r -Recurse -Filter 'ISCC.exe' -ErrorAction SilentlyContinue -Depth 4
   foreach ($h in $hits) {
      Write-Output ('ISCC=' + $h.FullName)
      if (-not $found) { $found = $h.FullName }
   }
}
if (-not $found) { Write-Output 'ISCC_NOT_FOUND' } else {
   $lang = Join-Path (Split-Path $found -Parent) 'Languages'
   Write-Output ('LANG_DIR=' + $lang)
   if (Test-Path $lang) {
      foreach ($f in (Get-ChildItem $lang -File)) { Write-Output ('  ' + $f.Name) }
   }
}
