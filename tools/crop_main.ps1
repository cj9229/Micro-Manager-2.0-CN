Add-Type -AssemblyName System.Drawing
$src = [System.Drawing.Image]::FromFile('C:\Users\PC\Desktop\2\tools\main2.png')
$x = 900; $y = 730; $w = 760; $h = 360
$rect = New-Object System.Drawing.Rectangle($x, $y, $w, $h)
$bmp = New-Object System.Drawing.Bitmap(($w*2), ($h*2))
$g = [System.Drawing.Graphics]::FromImage($bmp)
$destRect = New-Object System.Drawing.Rectangle(0, 0, ($w*2), ($h*2))
$g.DrawImage($src, $destRect, $rect, [System.Drawing.GraphicsUnit]::Pixel)
$bmp.Save('C:\Users\PC\Desktop\2\tools\main_crop.png', [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose(); $src.Dispose()
Write-Output 'cropped ok'
