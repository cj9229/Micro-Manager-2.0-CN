$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAR = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\jar.exe'
$CLASSES = 'C:\Users\PC\Desktop\2\tools\mmcorej-classes'
$OUTJAR = 'C:\Users\PC\Desktop\2\micro-manager-main\build\artifacts\MMCoreJ.jar'
New-Item -ItemType Directory -Force -Path (Split-Path $OUTJAR) | Out-Null
if (Test-Path $OUTJAR) { Remove-Item $OUTJAR -Force }
Push-Location $CLASSES
& $JAR cf $OUTJAR .
Pop-Location
Write-Output ('JAR_CREATED=' + (Test-Path $OUTJAR))
Write-Output ('JAR_SIZE=' + (Get-Item $OUTJAR).Length)
