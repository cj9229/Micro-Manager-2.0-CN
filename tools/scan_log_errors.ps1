param(
   [string]$Log = 'C:\Users\PC\Desktop\2\tools\run.log.err',
   [string]$Pattern = 'Exception|Error|Cannot|Unable|NoClassDef|NoSuchMethod|ClassNotFound'
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$lines = [System.IO.File]::ReadAllLines($Log, [System.Text.Encoding]::UTF8)
$n = 0
for ($i = 0; $i -lt $lines.Count; $i++) {
   if ($lines[$i] -match $Pattern) {
      $n++
      Write-Output (($i + 1).ToString() + ': ' + $lines[$i].Trim())
   }
}
Write-Output ('MATCHES=' + $n + ' TOTAL_LINES=' + $lines.Count)
