$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2'
foreach ($p in (Get-ChildItem $root -Force)) {
   if ($p.PSIsContainer) {
      $m = Get-ChildItem $p.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum
      Write-Output ('DIR  ' + [math]::Round($m.Sum / 1MB, 1) + ' MB  ' + $m.Count + ' files  ' + $p.Name)
   } else {
      Write-Output ('FILE ' + [math]::Round($p.Length / 1MB, 1) + ' MB  ' + $p.Name)
   }
}
