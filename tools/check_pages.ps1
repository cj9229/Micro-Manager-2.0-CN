$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\hcwizard'
Write-Output '=== DevicesPage: table/combo/label ==='
Select-String -Path "$dir\DevicesPage.java" -Pattern 'List by Module|setHeaderValue|columnNames|JComboBox|Installed Devices|Available Devices|new JLabel' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== RolesPage: labels/combo ==='
Select-String -Path "$dir\RolesPage.java" -Pattern 'Default Camera|Default Shutter|Default Focus|Autoshutter|new JLabel|new JCheckBox' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== LabelsPage: table ==='
Select-String -Path "$dir\LabelsPage.java" -Pattern 'setHeaderValue|columnNames|State devices|new JLabel|"Read"|"Reset"|"Label"' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== FinishPage ==='
Select-String -Path "$dir\FinishPage.java" -Pattern 'Filename|new JLabel|new JButton' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
