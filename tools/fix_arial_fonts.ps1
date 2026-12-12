$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
$regex = 'new\s+Font\("Arial",\s*(Font\.\w+),\s*(\d+)\)'
$changed = @()

Get-ChildItem $root -Recurse -File -Filter '*.java' | ForEach-Object {
   $path = $_.FullName
   $text = [System.IO.File]::ReadAllText($path, [Text.Encoding]::UTF8)
   if ($text -match $regex) {
      $newText = [regex]::Replace($text, $regex, 'I18n.uiFont($1, $2)')

      # 判断包名，非 utils 包需要 import
      $needsImport = $true
      if ($newText -match 'package\s+org\.micromanager\.internal\.utils;') { $needsImport = $false }
      if ($newText -match 'import\s+org\.micromanager\.internal\.utils\.I18n;') { $needsImport = $false }
      if ($needsImport) {
         $newText = [regex]::Replace($newText, '(package\s+[\w\.]+;\s*\r?\n)', "`$1`r`nimport org.micromanager.internal.utils.I18n;`r`n", 1)
      }

      [System.IO.File]::WriteAllText($path, $newText, [Text.UTF8Encoding]::new($false))
      $changed += $path
   }
}
Write-Output ('CHANGED_FILES=' + $changed.Count)
$changed | ForEach-Object { Write-Output $_ }
