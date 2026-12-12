param([int]$Wait = 32)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$MM = 'C:\Program Files\Micro-Manager-2.0'
$Out = 'C:\Users\PC\Desktop\2\mm_patch'
$log = 'C:\Users\PC\Desktop\2\tools\diag.log'
$dump = 'C:\Users\PC\Desktop\2\tools\diag_menu.txt'
foreach ($f in @($log, ($log + '.err'), $dump)) {
   if (Test-Path $f) { Remove-Item $f -Force }
}

$argLine = '-Xmx2000m -Dmm.i18n=true -Dmm.i18n.dump=' + $dump + ' -cp "' + $Out + ';' + $MM + '\ij.jar;' + $MM + '\plugins\Micro-Manager\*" org.micromanager.internal.MMStudio'
$proc = Start-Process -FilePath (Join-Path $MM 'jre\bin\java.exe') -ArgumentList $argLine `
   -WorkingDirectory $MM -PassThru -RedirectStandardOutput $log -RedirectStandardError ($log + '.err')
Write-Output ('PID=' + $proc.Id)
Start-Sleep -Seconds $Wait

$marker = Select-String -Path $log -Pattern 'PATCH_MARKER' -SimpleMatch
if ($marker) { Write-Output 'MARKER=PRESENT' } else { Write-Output 'MARKER=ABSENT' }

if (Test-Path $dump) {
   $rows = Get-Content $dump
   Write-Output ('DUMP_ROWS=' + $rows.Count)
   $proj = Select-String -Path $dump -Pattern 'Projector' -SimpleMatch
   Write-Output ('PROJECTOR_ENTRIES=' + @($proj).Count)
   $rows | Select-Object -Last 8 | ForEach-Object { Write-Output ('  ' + $_) }
} else {
   Write-Output 'NO_DUMP'
}
Write-Output ('HAS_EXITED=' + $proc.HasExited)
