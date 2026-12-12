param(
   [int]$Wait = 30,
   [string]$Log = 'C:\Users\PC\Desktop\2\tools\run.log'
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$MM = 'C:\Program Files\Micro-Manager-2.0'
$Out = 'C:\Users\PC\Desktop\2\mm_patch'
$Built = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\plugins'

if (Test-Path $Log) { Remove-Item $Log -Force }

# The plugin JARs must be visible to the *application* class loader, otherwise the
# patched plugin classes (in mm_patch) cannot link against their siblings, which
# live inside the plugin JARs loaded by Micro-Manager's child plugin loader.
$argLine = '-Xmx2000m -Dmm.i18n=true -cp "' +
   $Out + ';' +
   $Built + '\*;' +
   $MM + '\ij.jar;' +
   $MM + '\plugins\Micro-Manager\*" org.micromanager.internal.MMStudio'
$proc = Start-Process -FilePath (Join-Path $MM 'jre\bin\java.exe') -ArgumentList $argLine `
   -WorkingDirectory $MM -PassThru -RedirectStandardOutput $Log -RedirectStandardError ($Log + '.err')
Write-Output ('PID=' + $proc.Id)
Start-Sleep -Seconds $Wait
$proc.Refresh()
Write-Output ('HAS_EXITED=' + $proc.HasExited)
Write-Output '--- stdout ---'
if (Test-Path $Log) { Get-Content $Log -TotalCount 40 }
Write-Output '--- stderr (first 20) ---'
if (Test-Path ($Log + '.err')) { Get-Content ($Log + '.err') -TotalCount 20 }
