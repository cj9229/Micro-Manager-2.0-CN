$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$jdk  = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$src  = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\MMVersion.java'
$jar  = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\MMJ_.jar'
$out  = 'C:\Users\PC\Desktop\2\tools\vercheck'

if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force -Path $out | Out-Null

& (Join-Path $jdk 'bin\javac.exe') '-encoding' 'UTF-8' '-d' $out $src 2>&1 | Write-Output
Write-Output ('JAVAC_EXIT=' + $LASTEXITCODE)

& (Join-Path $jdk 'bin\jar.exe') 'uf' $jar '-C' $out 'org/micromanager/internal/MMVersion.class' 2>&1 | Write-Output
Write-Output ('JAR_EXIT=' + $LASTEXITCODE)

& (Join-Path $jdk 'bin\jar.exe') 'tf' $jar 2>&1 | Select-String -Pattern 'MMVersion' | ForEach-Object { Write-Output ('  ' + $_.Line) }
Write-Output ('JAR_TIME=' + (Get-Item $jar).LastWriteTime)
