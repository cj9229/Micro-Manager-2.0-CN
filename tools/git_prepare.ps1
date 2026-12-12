$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$git = 'C:\Program Files\Git\cmd\git.exe'
$root = 'C:\Users\PC\Desktop\2'
Set-Location $root

if (-not (Test-Path (Join-Path $root '.git'))) {
   & $git init -b main 2>&1 | Write-Output
}
& $git '-c' 'core.longpaths=true' 'add' '.' 2>&1 | Select-Object -First 20 | Write-Output

$files = @(& $git 'ls-files' 2>&1)
Write-Output ('TRACKED_FILES=' + $files.Count)
$total = 0
$big = @()
foreach ($f in $files) {
   $p = Join-Path $root $f
   if (-not (Test-Path $p)) { continue }
   $item = Get-Item $p -ErrorAction SilentlyContinue
   if (-not $item) { continue }
   $total += $item.Length
   if ($item.Length -gt 100MB) { $big += ($f + ' ' + [math]::Round($item.Length / 1MB, 1) + ' MB') }
}
Write-Output ('TRACKED_MB=' + [math]::Round($total / 1MB, 1))
if ($big.Count -eq 0) { Write-Output 'BIG_FILES=NONE' } else { $big | ForEach-Object { Write-Output ('BIG ' + $_) } }
Write-Output '--- status (first 15) ---'
& $git 'status' '--short' 2>&1 | Select-Object -First 15 | Write-Output
