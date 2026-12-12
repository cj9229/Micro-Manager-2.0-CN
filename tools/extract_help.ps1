$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\hcwizard'
$files = @('DevicesPage.java','RolesPage.java','DelayPage.java','LabelsPage.java','FinishPage.java')
foreach ($f in $files) {
   $p = Join-Path $dir $f
   if (-not (Test-Path $p)) { continue }
   $text = [System.IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
   $ms = [regex]::Matches($text, 'createHelpText\(\s*((?:"[^"\r\n]*"\s*\+?\s*)+)\)')
   foreach ($m in $ms) {
      $body = $m.Groups[1].Value
      $parts = [regex]::Matches($body, '"([^"\r\n]*)"')
      $joined = ''
      foreach ($pt in $parts) { $joined += $pt.Groups[1].Value }
      Write-Output ('### ' + $f)
      Write-Output ('[' + $joined + ']')
   }
}
Write-Output '=== setTitle calls ==='
foreach ($f in $files) {
   $p = Join-Path $dir $f
   if (-not (Test-Path $p)) { continue }
   $text = [System.IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
   $ms = [regex]::Matches($text, 'setTitle\(\s*"([^"]*)"\s*\)')
   foreach ($m in $ms) { Write-Output ('TITLE: ' + $m.Groups[1].Value) }
}
