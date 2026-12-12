param(
   [string]$OutFile = 'C:\Users\PC\Desktop\2\tools\zh_keys.txt',
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$root = $Root
$dictFile = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\utils\I18n.java'

$dictText = [System.IO.File]::ReadAllText($dictFile, [Text.Encoding]::UTF8)
$keys = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($m in [regex]::Matches($dictText, 'put\(\s*"((?:[^"\\]|\\.)*)"\s*,')) {
   [void]$keys.Add($m.Groups[1].Value)
}

$used = New-Object 'System.Collections.Generic.HashSet[string]'
$callPat = 'I18n\.tr\(\s*"((?:[^"\\]|\\.)*)"((?:\s*\+\s*"(?:[^"\\]|\\.)*")*)\)'
$partPat = '"((?:[^"\\]|\\.)*)"'
foreach ($f in (Get-ChildItem $root -Recurse -File -Filter '*.java')) {
   $text = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
   foreach ($m in [regex]::Matches($text, $callPat)) {
      $key = $m.Groups[1].Value
      foreach ($p in [regex]::Matches($m.Groups[2].Value, $partPat)) { $key += $p.Groups[1].Value }
      [void]$used.Add($key)
   }
}

$missing = New-Object System.Collections.ArrayList
foreach ($k in $used) { if (-not $keys.Contains($k)) { [void]$missing.Add($k) } }
$arr = $missing.ToArray()
[Array]::Sort($arr, [System.StringComparer]::Ordinal)

$lines = New-Object System.Collections.ArrayList
$i = 0
foreach ($k in $arr) {
   $i++
   $row = ('{0}' + "`t" + '{1}') -f ($i, $k)
   [void]$lines.Add($row)
}
[System.IO.File]::WriteAllLines($OutFile, [string[]]$lines, (New-Object System.Text.UTF8Encoding($true)))
Write-Output ('KEYS=' + $arr.Count + ' -> ' + $OutFile)
