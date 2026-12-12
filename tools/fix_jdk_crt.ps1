$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$jdkBin = 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin'
$backup = 'C:\Users\PC\Desktop\2\tools\jdk21-crt-backup'
if (-not (Test-Path $backup)) { New-Item -ItemType Directory -Force -Path $backup | Out-Null }

$dlls = @('msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll', 'concrt140.dll')
foreach ($d in $dlls) {
   $src = "C:\Windows\System32\$d"
   $dst = "$jdkBin\$d"
   if (Test-Path $src) {
      if (Test-Path $dst) { Copy-Item $dst "$backup\$d" -Force }
      Copy-Item $src $dst -Force
      $v = (Get-Item $dst).VersionInfo.FileVersion
      Write-Output ("replaced " + $d + " -> " + $v)
   } else {
      Write-Output ("system missing " + $d)
   }
}
