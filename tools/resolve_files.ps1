param(
   [Parameter(Mandatory=$true)][string]$Root,
   [Parameter(Mandatory=$true)][string[]]$Names
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$files = Get-ChildItem $Root -Recurse -File -Filter '*.java'
foreach ($f in $files) {
   if ($Names -contains $f.Name) { Write-Output $f.FullName }
}
