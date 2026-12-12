$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dest = 'C:\Users\PC\Desktop\2\3rdpartypublic\swig'
if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
Copy-Item 'C:\Users\PC\Desktop\2\tools\swigwin-3.0.12' $dest -Recurse -Force
Write-Output ('SWIG_EXISTS=' + (Test-Path "$dest\swig.exe"))
Write-Output ('SWIG_LIB_EXISTS=' + (Test-Path "$dest\Lib\swig.swg"))
