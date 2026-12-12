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

$log = 'C:\Users\PC\Desktop\2\tools\mm_run21.log'
if (Test-Path $log) { Remove-Item $log -Force }
Get-ChildItem 'C:\Users\PC\Desktop' -Filter 'hs_err_pid*.log' -ErrorAction SilentlyContinue | Remove-Item -Force

$args = @(
   "-Djava.library.path=$MM\build\Java",
   '-cp', $cpStr,
   'org.micromanager.internal.MMStudio'
)

Start-Process -FilePath $JAVA -ArgumentList $args -RedirectStandardOutput $log -RedirectStandardError "$log.err" -WindowStyle Normal
Write-Output 'MM21_STARTED'
