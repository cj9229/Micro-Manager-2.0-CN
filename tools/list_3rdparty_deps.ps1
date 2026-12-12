$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$lines = Get-Content 'C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\ivy.xml' -Encoding UTF8
$i = 0
foreach ($l in $lines) {
   if ($l -match 'org=""') {
      Write-Output ('LINE ' + $i + ': ' + $l.Trim())
   }
   $i++
}
Write-Output '=== also show nearby comments ==='
$i = 0
foreach ($l in $lines) {
   if ($l -match 'Not in Maven|classext|3rdparty') {
      Write-Output ('LINE ' + $i + ': ' + $l.Trim())
   }
   $i++
}
