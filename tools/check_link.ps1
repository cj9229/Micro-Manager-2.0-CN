$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Write-Output '=== MMCoreJ_wrap AdditionalDependencies / Link ==='
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCoreJ_wrap\MMCoreJ_wrap.vcxproj' -Pattern 'AdditionalDependencies|AdditionalLibraryDirectories|AdditionalIncludeDirectories' | ForEach-Object { Write-Output ('  ' + $_.Line.Trim()) }
Write-Output '=== MMCore AdditionalDependencies ==='
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\MMCore\MMCore.vcxproj' -Pattern 'AdditionalDependencies|AdditionalLibraryDirectories' | ForEach-Object { Write-Output ('  ' + $_.Line.Trim()) }
Write-Output '=== MMCommon.props lib refs ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\micro-manager-main\mmCoreAndDevices\buildscripts\VisualStudio' -File | ForEach-Object { Write-Output ('-- ' + $_.Name); Select-String -Path $_.FullName -Pattern 'protobuf|boost|AdditionalDependencies' | Select-Object -First 8 | ForEach-Object { Write-Output ('   ' + $_.Line.Trim()) } }
