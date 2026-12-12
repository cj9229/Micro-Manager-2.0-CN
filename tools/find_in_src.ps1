param(
   [Parameter(Mandatory=$true)][string]$Root,
   [Parameter(Mandatory=$true)][string]$Pattern,
   [string]$Glob = '*.java'
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$files = Get-ChildItem $Root -Recurse -File -Filter $Glob
$n = 0
foreach ($f in $files) {
   $line = 0
   foreach ($l in [System.IO.File]::ReadAllLines($f.FullName, [System.Text.Encoding]::UTF8)) {
      $line++
      if ($l -match $Pattern) {
         $n++
         Write-Output ($f.FullName.Replace($Root, '') + ':' + $line + ' | ' + $l.Trim())
      }
   }
}
Write-Output ('MATCHES=' + $n)
