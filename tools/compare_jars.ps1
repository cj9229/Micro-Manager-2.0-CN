$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$built = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\plugins'
$inst = 'C:\Program Files\Micro-Manager-2.0\mmplugins'
$b = @{}
foreach ($f in (Get-ChildItem $built -File -Filter '*.jar')) { $b[$f.Name] = $f.FullName }
$i = @{}
foreach ($f in (Get-ChildItem $inst -Recurse -File -Filter '*.jar')) { $i[$f.Name] = $f.FullName }
Write-Output ('BUILT=' + $b.Count + ' INSTALLED=' + $i.Count)
Write-Output '--- in both (will be replaced) ---'
foreach ($k in ($b.Keys | Sort-Object)) { if ($i.ContainsKey($k)) { Write-Output ('  ' + $k) } }
Write-Output '--- built only (will be added) ---'
foreach ($k in ($b.Keys | Sort-Object)) { if (-not $i.ContainsKey($k)) { Write-Output ('  ' + $k) } }
Write-Output '--- installed only (kept as-is, still English) ---'
foreach ($k in ($i.Keys | Sort-Object)) { if (-not $b.ContainsKey($k)) { Write-Output ('  ' + $k) } }
