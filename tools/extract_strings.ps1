$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\hcwizard'
$files = @('DevicesPage.java','RolesPage.java','DelayPage.java','LabelsPage.java','FinishPage.java')
$seen = New-Object System.Collections.Generic.HashSet[string]
foreach ($f in $files) {
   $p = Join-Path $dir $f
   if (-not (Test-Path $p)) { continue }
   $text = [System.IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
   $ms = [regex]::Matches($text, '"([^"\r\n\\]{2,200})"')
   foreach ($m in $ms) {
      $val = $m.Groups[1].Value
      if ($val -match '[A-Za-z]' -and $val -match '[a-z]') {
         $null = $seen.Add($val)
      }
   }
}
Write-Output ('UNIQUE=' + $seen.Count)
$seen | Sort-Object | ForEach-Object { Write-Output ('|' + $_ + '|') }
