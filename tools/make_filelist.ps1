param([string]$OutFile = 'C:\Users\PC\Desktop\2\tools\patch_files.txt')
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
$list = New-Object System.Collections.ArrayList

# files that use I18n
foreach ($f in (Get-ChildItem $root -Recurse -File -Filter '*.java')) {
   $t = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
   if ($t -match 'I18n\.') {
      [void]$list.Add($f.FullName)
   }
}

# the I18n class itself never mentions "I18n." inside itself
$i18n = Join-Path $root 'org\micromanager\internal\utils\I18n.java'
if ((Test-Path $i18n) -and -not $list.Contains($i18n)) {
   [void]$list.Insert(0, $i18n)
}

[System.IO.File]::WriteAllLines($OutFile, [string[]]$list.ToArray(), (New-Object System.Text.UTF8Encoding($false)))
Write-Output ('PATCH_FILES=' + $list.Count)
