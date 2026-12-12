$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$f = 'C:\Users\PC\Desktop\2\tools\diag_menu.txt'
if (-not (Test-Path $f)) { Write-Output 'NO_DUMP'; exit 0 }
$rows = @(Get-Content $f)
$uniq = @($rows | Sort-Object -Unique)
Write-Output ('ROWS=' + $rows.Count + ' UNIQUE=' + $uniq.Count)
if ($rows.Count -ne $uniq.Count) {
   Write-Output '--- duplicated entries ---'
   $rows | Group-Object | Where-Object { $_.Count -gt 1 } | ForEach-Object { Write-Output ($_.Count.ToString() + ' x ' + $_.Name) }
}
