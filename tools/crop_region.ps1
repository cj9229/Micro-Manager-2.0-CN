param(
   [Parameter(Mandatory=$true)][string]$InFile,
   [Parameter(Mandatory=$true)][string]$OutFile,
   [int]$X = 0,
   [int]$Y = 0,
   [int]$W = 400,
   [int]$H = 120,
   [double]$Scale = 2.0
)
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Drawing
$img = [System.Drawing.Image]::FromFile($InFile)
$rect = New-Object System.Drawing.Rectangle($X, $Y, $W, $H)
$ow = [int]($W * $Scale)
$oh = [int]($H * $Scale)
$bmp = New-Object System.Drawing.Bitmap($ow, $oh)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$dest = New-Object System.Drawing.Rectangle(0, 0, $ow, $oh)
$g.DrawImage($img, $dest, $rect, [System.Drawing.GraphicsUnit]::Pixel)
$bmp.Save($OutFile, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose(); $img.Dispose()
Write-Output ('CROPPED=' + $OutFile)
