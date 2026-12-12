$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$paths = @(
   'C:\Users\PC\Desktop\2\micro-manager-main',
   'C:\Users\PC\Desktop\2\micro-manager-main\build',
   'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices',
   'C:\Users\PC\Desktop\2\micro-manager-main\3rdpartypublic',
   'C:\Users\PC\Desktop\2\tools',
   'C:\Users\PC\Desktop\2\mm_patch',
   'C:\Users\PC\Desktop\2\stage',
   'C:\Users\PC\Desktop\2\dist'
)
foreach ($p in $paths) {
   if (-not (Test-Path $p)) { Write-Output ('MISSING ' + $p); continue }
   $m = Get-ChildItem $p -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum
   Write-Output (([math]::Round($m.Sum / 1MB, 1)).ToString() + ' MB  ' + $m.Count + ' files  ' + $p)
}
