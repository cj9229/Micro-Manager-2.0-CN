param([string]$OutFile = 'C:\Users\PC\Desktop\2\tools\menu_plugins.txt')
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$root = 'C:\Users\PC\Desktop\2\micro-manager-main'
$subPat = 'getSubMenu\s*\(\s*\)\s*\{[\s\S]{0,300}?return\s*"((?:[^"\\]|\\.)*)"'
$namePat = 'String\s+getName\s*\(\s*\)\s*\{[\s\S]{0,300}?return\s*"((?:[^"\\]|\\.)*)"'

$rows = New-Object System.Collections.ArrayList
foreach ($f in (Get-ChildItem $root -Recurse -File -Filter '*.java' -ErrorAction SilentlyContinue)) {
   if ($f.FullName -match '\\mmCoreAndDevices\\') { continue }
   $t = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
   if ($t -notmatch 'getSubMenu\s*\(\s*\)\s*\{') { continue }
   $sm = [regex]::Match($t, $subPat)
   $nm = [regex]::Match($t, $namePat)
   $sub = ''
   $name = ''
   if ($sm.Success) { $sub = $sm.Groups[1].Value }
   if ($nm.Success) { $name = $nm.Groups[1].Value }
   $row = $f.Name + "`t" + $sub + "`t" + $name
   [void]$rows.Add($row)
}

$rows = $rows | Sort-Object
[System.IO.File]::WriteAllLines($OutFile, [string[]]$rows.ToArray(), (New-Object System.Text.UTF8Encoding($true)))
Write-Output ('PLUGINS=' + $rows.Count)
$rows | ForEach-Object { Write-Output $_ }
