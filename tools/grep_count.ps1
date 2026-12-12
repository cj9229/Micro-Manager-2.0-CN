param([string]$Pattern, [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java')
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$total = 0
foreach ($f in (Get-ChildItem $Root -Recurse -File -Filter '*.java')) {
   $n = ([regex]::Matches([System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8), $Pattern)).Count
   if ($n -gt 0) {
      Write-Output ('{0,4}  {1}' -f $n, $f.Name)
      $total += $n
   }
}
Write-Output ('TOTAL=' + $total)
