$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVA = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\java.exe'
$MM = 'C:\Users\PC\Desktop\2\micro-manager-main'

$cp = @()
$cp += "$MM\build\Java\MMJ_.jar"
$cp += "$MM\build\Java\MMCoreJ.jar"
$cp += "$MM\build\Java\MMAcqEngine.jar"
$cp += "$MM\build\Java\AntExtensions.jar"
$cp += "$MM\build\Java\MM2MacroExtensions_.jar"
Get-ChildItem "$MM\dependencies\artifacts" -Recurse -File -Filter '*.jar' | ForEach-Object { $cp += $_.FullName }
$cpStr = $cp -join ';'

$log = 'C:\Users\PC\Desktop\2\tools\mm_run.log'
if (Test-Path $log) { Remove-Item $log -Force }

$args = @(
   "-Djava.library.path=$MM\build\Java",
   "-Djava.awt.headless=false",
   '-cp', $cpStr,
   'org.micromanager.internal.MMStudio'
)

Start-Process -FilePath $JAVA -ArgumentList $args -RedirectStandardOutput $log -RedirectStandardError "$log.err" -WindowStyle Normal
Write-Output 'MM_STARTED'
