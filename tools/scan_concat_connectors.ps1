param(
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main'
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
# Concatenations where a translated prefix is glued to an English connector word.
$pat = 'I18n\.tr\([^)]*\)[^;]*" (of|in|to|at|for|on|from|and|or|with|by) "'
$files = Get-ChildItem $Root -Recurse -File -Filter '*.java'
$n = 0
foreach ($f in $files) {
   $line = 0
   foreach ($l in [System.IO.File]::ReadAllLines($f.FullName, [System.Text.Encoding]::UTF8)) {
      $line++
      if ($l -match $pat) {
         $n++
         Write-Output ($f.Name + ':' + $line + ' | ' + $l.Trim())
      }
   }
}
Write-Output ('MATCHES=' + $n)
