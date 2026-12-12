$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
Write-Output '=== All remaining "Arial" occurrences ==='
Get-ChildItem $root -Recurse -File -Filter '*.java' |
   Select-String -Pattern 'Arial' |
   ForEach-Object { Write-Output ($_.Filename + ':' + $_.LineNumber + ': ' + $_.Line.Trim()) }
