Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName Microsoft.VisualBasic
$wshell = New-Object -ComObject WScript.Shell

for ($i = 0; $i -lt 6; $i++) {
   $ok = $false
   try { $ok = [Microsoft.VisualBasic.Interaction]::AppActivate('Micro-Manager') } catch { $ok = $false }
   Start-Sleep -Milliseconds 800
   [System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
   Start-Sleep -Seconds 3
   $proc = Get-Process java -ErrorAction SilentlyContinue
   if ($proc -and $proc.MainWindowTitle -like '*2.0*') { Write-Output ('MAIN_OK after ' + $i); break }
   Write-Output ('attempt ' + $i + ' title=' + ($proc.MainWindowTitle))
}
Get-Process java -ErrorAction SilentlyContinue | Select-Object Id,MainWindowTitle | Format-Table -AutoSize
