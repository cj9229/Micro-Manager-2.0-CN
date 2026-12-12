$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$vsPath = 'C:\Program Files\Microsoft Visual Studio\18\Community'
Push-Location "$vsPath\Common7\Tools"
. .\Launch-VsDevShell.ps1 -VsInstallationPath $vsPath -Arch amd64 -HostArch amd64 | Out-Null
Pop-Location

Write-Output ('VCTargetsPath = ' + $env:VCTargetsPath)
Write-Output ('CurrentVCTargetsVersion = ' + $env:CurrentVCTargetsVersion)
Write-Output ('VCToolsVersion = ' + $env:VCToolsVersion)

# Try a minimal project with different toolset names to see which is recognized
$vcDir = "$vsPath\MSBuild\Microsoft\VC"
Write-Output 'Available VCTargets versions:'
Get-ChildItem $vcDir -Directory | ForEach-Object { Write-Output $_.Name }
