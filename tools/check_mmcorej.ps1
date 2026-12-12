$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVAC = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\javac.exe'
$SRC = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\src\main\java'
$SWIG = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\build\intermediates\Swig'
$OUT = 'C:\Users\PC\Desktop\2\tools\mmcorej-classes'
New-Item -ItemType Directory -Force -Path $OUT | Out-Null

$files = @()
Get-ChildItem $SRC -Recurse -File -Filter '*.java' | ForEach-Object { $files += $_.FullName }
Get-ChildItem $SWIG -Recurse -File -Filter '*.java' | ForEach-Object { $files += $_.FullName }

& $JAVAC -encoding UTF-8 -source 8 -target 8 -nowarn -d $OUT $files > C:\Users\PC\Desktop\2\tools\mmcorej_compile.log 2>&1
Write-Output ('MMCOREJ_COMPILE_EXIT=' + $LASTEXITCODE)
