$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

Write-Output '--- drives ---'
foreach ($d in (Get-PSDrive -PSProvider FileSystem)) {
   Write-Output ($d.Name + ': used=' + [math]::Round($d.Used / 1GB, 1) + 'GB')
}

$roots = @()
foreach ($d in (Get-PSDrive -PSProvider FileSystem)) {
   $roots += ($d.Name + ':\')
}

$found = 0
foreach ($r in $roots) {
   if (-not (Test-Path $r)) { continue }
   Write-Output ('--- scanning ' + $r + ' ---')
   $hits = Get-ChildItem -Path $r -Filter 'javac.exe' -Recurse -File -ErrorAction SilentlyContinue -Force
   foreach ($h in $hits) {
      Write-Output ('JAVAC ' + $h.FullName)
      $found++
   }
   $jars = Get-ChildItem -Path $r -Filter 'tools.jar' -Recurse -File -ErrorAction SilentlyContinue -Force
   foreach ($h in $jars) {
      Write-Output ('TOOLSJAR ' + $h.FullName)
   }
}
Write-Output ('JAVAC_FOUND=' + $found)
