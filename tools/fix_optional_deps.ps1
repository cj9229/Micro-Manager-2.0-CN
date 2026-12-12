$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$opt = 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts\optional'
$src = 'C:\Program Files\Micro-Manager-2.0\plugins\Micro-Manager'
if (-not (Test-Path $opt)) { New-Item -ItemType Directory -Force -Path $opt | Out-Null }
$pairs = @(
   @{ From = (Join-Path $src 'DT1.2-.jar'); To = (Join-Path $opt 'DT1.2-.jar') },
   @{ From = (Join-Path $src 'jxinput-0.8.jar'); To = (Join-Path $opt 'jxinput-0.8.jar') }
)
foreach ($p in $pairs) {
   if (Test-Path $p.From) {
      Copy-Item $p.From $p.To -Force
      Write-Output ('COPIED ' + (Split-Path $p.To -Leaf))
   } else {
      Write-Output ('MISSING_SRC ' + $p.From)
   }
}
Get-ChildItem $opt -File | ForEach-Object { Write-Output ('  have ' + $_.Name) }
