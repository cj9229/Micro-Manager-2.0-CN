param(
   [string]$Src = 'C:\Users\PC\Desktop\2\tools\shot.png',
   [int]$X = 0, [int]$Y = 0, [int]$W = 200, [int]$H = 200,
   [int]$Scale = 3,
   [string]$Dst = 'C:\Users\PC\Desktop\2\tools\crop.png'
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.Drawing

$img = [System.Drawing.Image]::FromFile($Src)
$rect = New-Object System.Drawing.Rectangle $X, $Y, $W, $H
$crop = New-Object System.Drawing.Bitmap $W, $H
$g1 = [System.Drawing.Graphics]::FromImage($crop)
$g1.DrawImage($img, (New-Object System.Drawing.Rectangle 0, 0, $W, $H), $rect, [System.Drawing.GraphicsUnit]::Pixel)
$g1.Dispose()

$big = New-Object System.Drawing.Bitmap ($W * $Scale), ($H * $Scale)
$g2 = [System.Drawing.Graphics]::FromImage($big)
$g2.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
$g2.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
$g2.DrawImage($crop, 0, 0, $big.Width, $big.Height)
$g2.Dispose()
$big.Save($Dst, [System.Drawing.Imaging.ImageFormat]::Png)
$big.Dispose()
$crop.Dispose()
$img.Dispose()
Write-Output ('WROTE ' + $Dst)
