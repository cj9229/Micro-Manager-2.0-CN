$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVA = 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin\java.exe'
$MM = 'C:\Users\PC\Desktop\2\micro-manager-main'
$PATCH = 'C:\Users\PC\Desktop\2\mm_patch'

Get-Process java -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

$cp = @()
# patched classes (I18n dictionary + plugin sources) must win over the jars
$cp += $PATCH
$cp += "$MM\build\Java\MMJ_.jar"
$cp += "$MM\build\Java\MMCoreJ.jar"
$cp += "$MM\build\Java\MMAcqEngine.jar"
$cp += "$MM\build\Java\AntExtensions.jar"
$cp += "$MM\build\Java\MM2MacroExtensions_.jar"
Get-ChildItem "$MM\build\Java\plugins" -File -Filter '*.jar' | ForEach-Object { $cp += $_.FullName }
Get-ChildItem "$MM\dependencies\artifacts" -Recurse -File -Filter '*.jar' | ForEach-Object { $cp += $_.FullName }
$cpStr = $cp -join ';'

$log = 'C:\Users\PC\Desktop\2\tools\mm_patch_run.log'
if (Test-Path $log) { Remove-Item $log -Force }

$args = @(
   "--add-opens=java.desktop/java.awt=ALL-UNNAMED",
   "--add-opens=java.desktop/java.awt.color=ALL-UNNAMED",
   "--add-opens=java.desktop/java.awt.font=ALL-UNNAMED",
   "--add-opens=java.desktop/java.awt.geom=ALL-UNNAMED",
   "--add-opens=java.desktop/sun.awt=ALL-UNNAMED",
   "--add-opens=java.base/java.lang=ALL-UNNAMED",
   "--add-opens=java.base/java.util=ALL-UNNAMED",
   "-Djava.library.path=$MM\build\Java",
   '-Dmm.i18n=true',
   '-cp', $cpStr,
   'org.micromanager.internal.MMStudio'
)

$proc = Start-Process -FilePath $JAVA -ArgumentList $args -PassThru -RedirectStandardOutput $log -RedirectStandardError "$log.err" -WindowStyle Hidden
Write-Output ('PID=' + $proc.Id)
