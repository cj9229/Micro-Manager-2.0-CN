param(
   [Parameter(Mandatory=$true)][string]$Path,
   [Parameter(Mandatory=$true)][string]$Pattern,
   [int]$After = 6
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$lines = [System.IO.File]::ReadAllLines($Path, [System.Text.Encoding]::UTF8)
for ($i = 0; $i -lt $lines.Count; $i++) {
   if ($lines[$i] -match $Pattern) {
      $end = [Math]::Min($i + $After, $lines.Count - 1)
      for ($j = $i; $j -le $end; $j++) {
         Write-Output (($j + 1).ToString() + ': ' + $lines[$j])
      }
      Write-Output '---'
   }
}
