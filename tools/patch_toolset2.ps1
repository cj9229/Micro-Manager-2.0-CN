$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$ErrorActionPreference = 'Continue'
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices'

# Find where PlatformToolset appears with surrounding context in one project
$p = "$root\MMCoreJ_wrap\MMCoreJ_wrap.vcxproj"
$lines = Get-Content $p -Encoding UTF8
for ($i = 0; $i -lt $lines.Count; $i++) {
   if ($lines[$i] -match 'PlatformToolset') {
      Write-Output ("LINE " + ($i+1) + ": " + $lines[$i].Trim())
   }
}
Write-Output '--- VCTargetsPath defaults in Microsoft.Cpp.Default.props ---'
$def = 'C:\Program Files\Microsoft Visual Studio\18\Community\MSBuild\Microsoft\VC\v180\Microsoft.Cpp.Default.props'
Select-String -Path $def -Pattern 'PlatformToolset|CurrentVCTargetsVersion|VCTargetsPath' | Select-Object -First 15 | ForEach-Object { $_.Line.Trim() }
