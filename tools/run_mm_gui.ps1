$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVA = 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin\java.exe'
$MM = 'C:\Users\PC\Desktop\2\micro-manager-main'

Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force

$cp = @()
$cp += "$MM\build\Java\MMJ_.jar"
$cp += "$MM\build\Java\MMCoreJ.jar"
$cp += "$MM\build\Java\MMAcqEngine.jar"
$cp += "$MM\build\Java\AntExtensions.jar"
$cp += "$MM\build\Java\MM2MacroExtensions_.jar"
Get-ChildItem "$MM\dependencies\artifacts" -Recurse -File -Filter '*.jar' | ForEach-Object { $cp += $_.FullName }
$cpStr = $cp -join ';'

Set-Location "$MM\build\Java"

$argStr = '-Djava.library.path=' + $MM + '\build\Java -cp "' + $cpStr + '" org.micromanager.internal.MMStudio'
Start-Process -FilePath $JAVA -ArgumentList $argStr -WorkingDirectory "$MM\build\Java"
Write-Output 'GUI_STARTED'
