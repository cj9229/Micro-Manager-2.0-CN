$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\hcwizard'
Write-Output '=== byLibCombo_ usage ==='
Select-String -Path "$dir\DevicesPage.java" -Pattern 'byLibCombo_' | ForEach-Object { Write-Output ($_.LineNumber.ToString() + ': ' + $_.Line.Trim()) }
Write-Output '=== DevicesPage columnNames ==='
Get-Content "$dir\DevicesPage.java" | Select-Object -Skip 94 -First 8
Write-Output '=== LabelsPage columnNames (1) ==='
Get-Content "$dir\LabelsPage.java" | Select-Object -Skip 90 -First 6
Write-Output '=== LabelsPage columnNames (2) ==='
Get-Content "$dir\LabelsPage.java" | Select-Object -Skip 168 -First 5
