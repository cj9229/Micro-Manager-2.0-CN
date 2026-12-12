$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$setup = 'C:\Users\PC\Desktop\2\dist\Micro-Manager-2.0.3-CN-Setup.exe'
$dir   = 'C:\Users\PC\Desktop\2\verify-install'

if (Test-Path $dir) { Remove-Item $dir -Recurse -Force }
New-Item -ItemType Directory -Force -Path $dir | Out-Null

Write-Output '--- silent install ---'
$p = Start-Process -FilePath $setup -ArgumentList @(
   '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/NOICONS', '/LANG=cn', ('/DIR=' + $dir)
) -PassThru -Wait
Write-Output ('SETUP_EXIT=' + $p.ExitCode)

$files = Get-ChildItem $dir -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum
Write-Output ('INSTALLED_FILES=' + $files.Count + ' MB=' + [math]::Round($files.Sum / 1MB, 1))
foreach ($rel in @('ImageJ.exe', 'ij.jar', 'plugins\Micro-Manager\MMJ_.jar', 'mmplugins\Magellan.jar', 'jre\bin\java.exe', 'mmgr_dal_DemoCamera.dll')) {
   $full = Join-Path $dir $rel
   Write-Output ('  ' + $rel + ' = ' + (Test-Path $full))
}
