param(
   [string]$InFile = 'C:\Users\PC\Desktop\2\tools\run.log.err',
   [string]$Pattern = 'Exception|Unable|NoClassDef|NoSuchMethod|ClassNotFound|SEVERE',
   [int]$Tail = 400
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$fs = New-Object System.IO.FileStream($InFile, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
$sr = New-Object System.IO.StreamReader($fs, [System.Text.Encoding]::UTF8)
$all = $sr.ReadToEnd()
$sr.Close(); $fs.Close()
$lines = $all -split "`r?`n"
$start = [Math]::Max(0, $lines.Count - $Tail)
$n = 0
for ($i = $start; $i -lt $lines.Count; $i++) {
   if ($lines[$i] -match $Pattern) {
      $n++
      Write-Output (($i + 1).ToString() + ': ' + $lines[$i].Trim())
   }
}
Write-Output ('MATCHES=' + $n + ' TOTAL_LINES=' + $lines.Count)
