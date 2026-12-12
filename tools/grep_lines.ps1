param([string]$Pattern, [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java')
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$hit = 0
foreach ($f in (Get-ChildItem $Root -Recurse -File -Filter '*.java')) {
   $lines = [System.IO.File]::ReadAllLines($f.FullName, [Text.Encoding]::UTF8)
   for ($i = 0; $i -lt $lines.Count; $i++) {
      if ($lines[$i] -match $Pattern) {
         Write-Output ($f.Name + ':' + ($i + 1) + ' | ' + $lines[$i].Trim())
         $hit++
      }
   }
}
Write-Output ('HITS=' + $hit)
