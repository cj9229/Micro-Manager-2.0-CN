param(
   [string]$OutFile = 'C:\Users\PC\Desktop\2\tools\dict_gap.txt',
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$root = $Root
$dictFile = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\utils\I18n.java'

# existing dictionary keys
$dictText = [System.IO.File]::ReadAllText($dictFile, [Text.Encoding]::UTF8)
$keys = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($m in [regex]::Matches($dictText, 'put\(\s*"((?:[^"\\]|\\.)*)"\s*,')) {
   [void]$keys.Add($m.Groups[1].Value)
}

# strings that are now passed to I18n.tr()
$used = @{}
$callPat = 'I18n\.tr\(\s*"((?:[^"\\]|\\.)*)"((?:\s*\+\s*"(?:[^"\\]|\\.)*")*)\)'
$partPat = '"((?:[^"\\]|\\.)*)"'
foreach ($f in (Get-ChildItem $root -Recurse -File -Filter '*.java')) {
   $text = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
   foreach ($m in [regex]::Matches($text, $callPat)) {
      $key = $m.Groups[1].Value
      foreach ($p in [regex]::Matches($m.Groups[2].Value, $partPat)) { $key += $p.Groups[1].Value }
      if ($used.ContainsKey($key)) {
         $used[$key].Count++
      } else {
         $used[$key] = [PSCustomObject]@{ Count = 1; File = $f.Name }
      }
   }
}

# Menu helpers already call I18n.tr() internally, but their literals still need
# dictionary entries, so count them as "used" strings too.
$helperPats = @(
   'addMenuItem\s*\(\s*[A-Za-z0-9_\.]+\s*,\s*"((?:[^"\\]|\\.)*)"',
   'createMenuInMenuBar\s*\(\s*[A-Za-z0-9_\.]+\s*,\s*"((?:[^"\\]|\\.)*)"',
   'new\s+SortedMenu\s*\(\s*"((?:[^"\\]|\\.)*)"'
)
foreach ($f in (Get-ChildItem $root -Recurse -File -Filter '*.java')) {
   $text = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
   foreach ($hp in $helperPats) {
      foreach ($m in [regex]::Matches($text, $hp)) {
         $key = $m.Groups[1].Value
         if (-not $used.ContainsKey($key)) {
            $used[$key] = [PSCustomObject]@{ Count = 1; File = $f.Name }
         }
      }
   }
}

$missing = @($used.Keys | Where-Object { -not $keys.Contains($_) } | Sort-Object)
$out = New-Object System.Collections.ArrayList
[void]$out.Add('DICT_KEYS=' + $keys.Count + ' TR_UNIQUE=' + $used.Count + ' MISSING_KEYS=' + $missing.Count)
foreach ($k in $missing) {
   [void]$out.Add(('{0,3}  {1}  |  {2}' -f $used[$k].Count, $used[$k].File, $k))
}
[System.IO.File]::WriteAllLines($OutFile, [string[]]$out, (New-Object System.Text.UTF8Encoding($true)))
Write-Output ('DICT_KEYS=' + $keys.Count + ' TR_UNIQUE=' + $used.Count + ' MISSING_KEYS=' + $missing.Count)
Write-Output ('WROTE ' + $OutFile)
