$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$wg = Get-Command winget -ErrorAction SilentlyContinue
if ($wg) { Write-Output ('WINGET=' + $wg.Source) } else { Write-Output 'WINGET=NONE' }
try {
   $r = Invoke-WebRequest -Uri 'https://jrsoftware.org/isdl.php' -UseBasicParsing -TimeoutSec 10
   Write-Output ('NET_OK=' + $r.StatusCode + ' LEN=' + $r.RawContentLength)
} catch {
   Write-Output ('NET_FAIL=' + $_.Exception.Message)
}
$src = 'C:\Program Files\Micro-Manager-2.0'
$m = Get-ChildItem $src -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum
Write-Output ('MM_FILES=' + $m.Count + ' MM_MB=' + [math]::Round($m.Sum / 1MB, 1))
foreach ($d in (Get-ChildItem $src -Directory -ErrorAction SilentlyContinue)) {
   $s = Get-ChildItem $d.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum
   Write-Output ('  ' + $d.Name + ' = ' + [math]::Round($s.Sum / 1MB, 1) + ' MB')
}
