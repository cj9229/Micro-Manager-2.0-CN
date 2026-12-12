param(
   [Parameter(Mandatory=$true)][string]$Root,
   [Parameter(Mandatory=$true)][string]$Pattern,
   [string]$Filter = '*.ps1'
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$n = 0
foreach ($f in (Get-ChildItem $Root -Recurse -File -Filter $Filter)) {
   $line = 0
   foreach ($l in [System.IO.File]::ReadAllLines($f.FullName, [System.Text.Encoding]::UTF8)) {
      $line++
      if ($l -match $Pattern) {
         $n++
         Write-Output ($f.Name + ':' + $line + ' | ' + $l.Trim())
      }
   }
}
Write-Output ('MATCHES=' + $n)
