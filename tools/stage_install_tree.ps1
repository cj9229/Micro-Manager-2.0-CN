$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$src  = 'C:\Program Files\Micro-Manager-2.0'
$root = 'C:\Users\PC\Desktop\2\stage\Release\x64'
$build = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java'

if (Test-Path $root) { Remove-Item $root -Recurse -Force }
New-Item -ItemType Directory -Force -Path $root | Out-Null

Write-Output '--- copying base tree (excluding CoreLogs) ---'
& robocopy $src $root /E /NFL /NDL /NJH /NJS /XD (Join-Path $src 'CoreLogs') /XF 'run.log' 'run.log.err' | Out-Null
Write-Output ('ROBOCOPY_EXIT=' + $LASTEXITCODE)

Write-Output '--- replacing core jars ---'
$coreMap = @{
   'MMJ_.jar'               = (Join-Path $build 'MMJ_.jar')
   'MMAcqEngine.jar'        = (Join-Path $build 'MMAcqEngine.jar')
   'MM2MacroExtensions_.jar'= (Join-Path $build 'MM2MacroExtensions_.jar')
}
foreach ($k in $coreMap.Keys) {
   $dst = Join-Path (Join-Path $root 'plugins\Micro-Manager') $k
   if (Test-Path $coreMap[$k]) {
      Copy-Item $coreMap[$k] $dst -Force
      Write-Output ('  ' + $k + ' <- ' + $coreMap[$k])
   } else {
      Write-Output ('  MISSING ' + $coreMap[$k])
   }
}

Write-Output '--- replacing plugin jars ---'
$n = 0
foreach ($f in (Get-ChildItem (Join-Path $build 'plugins') -File -Filter '*.jar')) {
   $dst = Join-Path (Join-Path $root 'mmplugins') $f.Name
   $dstDir = Split-Path $dst -Parent
   if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Force -Path $dstDir | Out-Null }
   Copy-Item $f.FullName $dst -Force
   $n++
}
Write-Output ('  replaced=' + $n)

$m = Get-ChildItem $root -Recurse -File | Measure-Object -Property Length -Sum
Write-Output ('STAGE_FILES=' + $m.Count + ' STAGE_MB=' + [math]::Round($m.Sum / 1MB, 1))
