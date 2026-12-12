$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$ErrorActionPreference = 'Continue'
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices'
$count = 0
Get-ChildItem $root -Recurse -File -Filter '*.vcxproj' | ForEach-Object {
   $content = Get-Content $_.FullName -Raw -Encoding UTF8
   if ($content -match '<PlatformToolset>(v180|v170|v143)</PlatformToolset>') {
      $new = $content -replace '<PlatformToolset>(v180|v170|v143)</PlatformToolset>', '<PlatformToolset>v145</PlatformToolset>'
      [System.IO.File]::WriteAllText($_.FullName, $new, [Text.UTF8Encoding]::new($false))
      $count++
   }
}
Write-Output ('PATCHED_TO_V145=' + $count)
