param(
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = $Root

$openPat = 'I18n\.tr\s*\(\s*"'
$goodPat = 'I18n\.tr\s*\(\s*"(?:[^"\\]|\\.)*"(?:\s*\+\s*"(?:[^"\\]|\\.)*")*\)'

$bad = 0
$noImport = 0
$totalCalls = 0

foreach ($f in (Get-ChildItem $root -Recurse -File -Filter '*.java')) {
   $text = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)

   $nOpen = ([regex]::Matches($text, $openPat)).Count
   $nGood = ([regex]::Matches($text, $goodPat)).Count
   $totalCalls += $nOpen

   if ($nOpen -ne $nGood) {
      $bad++
      Write-Output ('MALFORMED ' + $f.Name + ' open=' + $nOpen + ' ok=' + $nGood)
   }

   $nAny = ([regex]::Matches($text, 'I18n\.(tr|uiFont|translateContainer)')).Count
   if ($nAny -gt 0) {
      $hasImport = $text -match 'import\s+org\.micromanager\.internal\.utils\.I18n\s*;'
      $pkg = [regex]::Match($text, 'package\s+([\w\.]+)\s*;')
      $samePkg = ($pkg.Success -and $pkg.Groups[1].Value -eq 'org.micromanager.internal.utils')
      if ((-not $hasImport) -and (-not $samePkg)) {
         $noImport++
         Write-Output ('NO-IMPORT ' + $f.Name)
      }
   }
}

Write-Output ('TOTAL_TR_CALLS=' + $totalCalls + ' MALFORMED_FILES=' + $bad + ' MISSING_IMPORT=' + $noImport)
