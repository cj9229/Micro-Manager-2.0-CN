$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\plugins'

Write-Output '--- submodules ---'
foreach ($d in (Get-ChildItem $root -Directory)) {
   $n = (Get-ChildItem $d.FullName -Recurse -File -Filter '*.java' -ErrorAction SilentlyContinue).Count
   Write-Output ('{0,5}  {1}' -f $n, $d.Name)
}
$all = (Get-ChildItem $root -Recurse -File -Filter '*.java' -ErrorAction SilentlyContinue)
Write-Output ('TOTAL_JAVA=' + $all.Count)
Write-Output '--- build files ---'
Get-ChildItem $root -File | ForEach-Object { Write-Output ($_.Name) }
