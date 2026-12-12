$ErrorActionPreference = 'SilentlyContinue'
$log = 'C:\Users\PC\Desktop\2\tools\fetchdeps.log'
$bat = 'C:\Users\PC\Desktop\2\tools\fetchdeps.bat'
$cacheRoot = 'C:\Users\PC\.ivy2\cache\'
$prefix = 'https://maven.scijava.org/content/groups/public/'

for ($round = 1; $round -le 25; $round++) {
   Write-Output "=== ROUND $round ==="

   if (Test-Path $log) { Remove-Item $log -Force }
   Start-Process -FilePath $bat -WindowStyle Hidden
   Start-Sleep -Seconds 25

   $done = $false
   if (Test-Path $log) {
      $raw = Get-Content $log -Raw
      if ($raw -match 'BUILD SUCCESSFUL') { Write-Output 'RESULT=SUCCESS'; $done = $true }
      elseif ($raw -match 'BUILD FAILED') { Write-Output 'RESULT=FAILED'; $done = $true }
   }
   if ($done) { break }

   Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force
   Start-Sleep -Seconds 2

   $parts = Get-ChildItem $cacheRoot -Recurse -Filter '*.part'
   foreach ($p in $parts) {
      $dest = $p.FullName.Substring(0, $p.FullName.Length - 5)
      Move-Item $p.FullName $dest -Force

      $rel = $dest.Substring($cacheRoot.Length)
      $seg = $rel -split '\\'
      $orgPath = $seg[0].Replace('.', '/')
      $name = $seg[1]
      $fileName = $seg[3]
      $rev = $fileName.Substring($name.Length + 1, $fileName.Length - $name.Length - 5)
      $url = $prefix + $orgPath + '/' + $name + '/' + $rev + '/' + $fileName

      Write-Output ("RESUME " + $url)
      & curl.exe -L -C - --retry 2 --max-time 180 -o $dest $url 2>$null | Out-Null
   }
}

Write-Output 'SCRIPT_DONE'
