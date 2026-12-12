$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$candidates = @()
foreach ($k in @('HKLM:\SOFTWARE\JavaSoft\JDK\11.0.33.10001', 'HKLM:\SOFTWARE\JavaSoft\JDK\11')) {
   if (Test-Path $k) {
      $home = (Get-ItemProperty $k -ErrorAction SilentlyContinue).JavaHome
      if ($home) { $candidates += $home }
   }
}
foreach ($d in (Get-ChildItem 'C:\Program Files\Eclipse Adoptium' -Directory -ErrorAction SilentlyContinue)) {
   $candidates += $d.FullName
}

foreach ($c in $candidates) {
   $javac = Join-Path $c 'bin\javac.exe'
   if (Test-Path $javac) {
      Write-Output ('JAVAC=' + $javac)
      & $javac -version 2>&1 | ForEach-Object { Write-Output ('VERSION ' + $_) }
   } else {
      Write-Output ('NO_JAVAC ' + $c)
   }
}
