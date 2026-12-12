$ErrorActionPreference = 'Continue'
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVAC = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\javac.exe'
$SRC = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
$OUT = 'C:\Users\PC\Desktop\2\tools\i18n-only'
New-Item -ItemType Directory -Force -Path $OUT | Out-Null
if (-not (Test-Path $JAVAC)) { Write-Output 'NO_JAVAC'; exit 2 }
& $JAVAC -encoding UTF-8 -d $OUT "$SRC\org\micromanager\internal\utils\I18n.java" > C:\Users\PC\Desktop\2\tools\compile_i18n_only.log 2>&1
Write-Output ('COMPILE_EXIT=' + $LASTEXITCODE)
