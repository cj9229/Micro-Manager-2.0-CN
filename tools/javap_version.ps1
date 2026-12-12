$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$jdk = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$jars = @(
   'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\MMJ_.jar',
   'C:\Users\PC\Desktop\2\stage\Release\x64\plugins\Micro-Manager\MMJ_.jar'
)
foreach ($j in $jars) {
   Write-Output ('=== ' + $j + ' ===')
   if (-not (Test-Path $j)) { Write-Output '  MISSING'; continue }
   & (Join-Path $jdk 'bin\javap.exe') '-p' '-c' '-cp' $j 'org.micromanager.internal.MMVersion' 2>&1 |
      Select-String -Pattern 'String |VERSION' | ForEach-Object { Write-Output ('  ' + $_.Line.Trim()) }
}
