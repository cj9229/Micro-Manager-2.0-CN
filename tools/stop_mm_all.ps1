$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$killed = 0
$procs = Get-CimInstance Win32_Process -Filter "Name = 'java.exe' or Name = 'javaw.exe'" -ErrorAction SilentlyContinue
foreach ($p in $procs) {
   $cl = $p.CommandLine
   if ($cl -and $cl.Contains('MMStudio')) {
      try {
         Stop-Process -Id $p.ProcessId -Force -ErrorAction Stop
         Write-Output ('KILLED ' + $p.ProcessId)
         $killed++
      } catch {
         Write-Output ('FAILED ' + $p.ProcessId + ' :: ' + $_.Exception.Message)
      }
   }
}
Write-Output ('KILLED_TOTAL=' + $killed)
