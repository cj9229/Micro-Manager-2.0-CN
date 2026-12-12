param(
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\plugins'
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
# Labels/buttons whose text comes from a constant or field, not a literal and not tr().
$pat = 'new\s+(JLabel|JButton|JCheckBox|JRadioButton|JMenuItem|JCheckBoxMenuItem|Label|Button|CheckBox|ToggleButton)\s*\(\s*([A-Za-z_][A-Za-z0-9_]*\.[A-Za-z0-9_]+)\s*[,)]'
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
Write-Output ('CANDIDATES=' + $n)
