$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$jdk = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$jar = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\MMJ_.jar'
$src = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\MMVersion.java'
Write-Output ('JAR_TIME=' + (Get-Item $jar).LastWriteTime)
Write-Output ('SRC_TIME=' + (Get-Item $src).LastWriteTime)

$tmp = 'C:\Users\PC\Desktop\2\tools\vercheck'
if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
$js = Join-Path $tmp 'v.jsh'
Set-Content -Path $js -Encoding ASCII -Value 'System.out.println(org.micromanager.internal.MMVersion.VERSION_STRING);' -NoNewline
& (Join-Path $jdk 'bin\jshell.exe') '--class-path' $jar '--execution' 'local' $js 2>&1 | Out-String | Write-Output
