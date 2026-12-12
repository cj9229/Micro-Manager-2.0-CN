$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$base = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
Write-Output '=== AcquisitionSelector ==='
Select-String -Path "$base\org\micromanager\acquisition\internal\AcquisitionSelector.java" -Pattern 'getTitle|setText|new JButton' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== ConfigPadButtonPanel ==='
Select-String -Path "$base\org\micromanager\internal\ConfigPadButtonPanel.java" -Pattern 'Group|Preset|Edit|setText|new JButton|new JLabel' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
