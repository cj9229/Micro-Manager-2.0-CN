$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\tools\inno-lang'
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
$dst = Join-Path $dir 'ChineseSimplified.isl'
$urls = @(
   'https://raw.githubusercontent.com/jrsoftware/issrc/refs/heads/main/Files/Languages/ChineseSimplified.isl',
   'https://raw.githubusercontent.com/jrsoftware/issrc/main/Files/Languages/Unofficial/ChineseSimplified.isl'
)
$ok = $false
foreach ($u in $urls) {
   try {
      Invoke-WebRequest -Uri $u -OutFile $dst -UseBasicParsing -TimeoutSec 30
      Write-Output ('DOWNLOADED ' + $u)
      $ok = $true
      break
   } catch {
      Write-Output ('FAIL ' + $u + ' :: ' + $_.Exception.Message)
   }
}
if ($ok) {
   $len = (Get-Item $dst).Length
   Write-Output ('SIZE=' + $len)
   Get-Content $dst -TotalCount 6
} else {
   Write-Output 'NO_LANGUAGE_FILE'
}
