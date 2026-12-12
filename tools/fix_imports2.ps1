$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\hcwizard'
foreach ($name in @('LabelsPage.java','DelayPage.java','FinishPage.java','RolesPage.java')) {
   $p = Join-Path $dir $name
   $text = [System.IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
   $has = ($text -match 'import\s+org\.micromanager\.internal\.utils\.I18n;')
   Write-Output ($name + ' hasI18nImport=' + $has)
   if (-not $has -and ($text -match 'I18n\.')) {
      $text = [regex]::Replace($text, '(package\s+[\w\.]+;\s*\r?\n)', "`$1`r`nimport org.micromanager.internal.utils.I18n;`r`n", 1)
      [System.IO.File]::WriteAllText($p, $text, [Text.UTF8Encoding]::new($false))
      Write-Output ('  -> added import to ' + $name)
   }
}
Write-Output '=== DelayPage columnNames ==='
$dp = [System.IO.File]::ReadAllText((Join-Path $dir 'DelayPage.java'), [Text.Encoding]::UTF8)
$m = [regex]::Match($dp, 'columnNames\s*=\s*new String\[\]\s*\{[^}]*\}')
Write-Output $m.Value
