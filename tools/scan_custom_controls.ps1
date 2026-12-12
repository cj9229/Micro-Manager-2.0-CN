param(
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\plugins'
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$pat = 'new\s+(Button|Label|CheckBox|ComboBox|TextField|CheckBoxList|RadioButton|ToggleButton|MenuItem|TextArea|JTextArea)\s*\(\s*"[^"]*[A-Za-z]'
$files = Get-ChildItem $Root -Recurse -File -Filter '*.java'
$n = 0
foreach ($f in $files) {
   $line = 0
   foreach ($l in [System.IO.File]::ReadAllLines($f.FullName, [System.Text.Encoding]::UTF8)) {
      $line++
      if ($l -match $pat) {
         if ($l -match 'I18n\.tr') { continue }
         $n++
         Write-Output ($f.Name + ':' + $line + ' | ' + $l.Trim())
      }
   }
}
Write-Output ('TOTAL=' + $n)
