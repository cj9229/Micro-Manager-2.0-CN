$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$killed = 0
foreach ($p in (Get-CimInstance Win32_Process -Filter "Name = 'java.exe'" -ErrorAction SilentlyContinue)) {
   if ($p.CommandLine -and $p.CommandLine -like '*mm_patch*') {
      try {
         Stop-Process -Id $p.ProcessId -Force -ErrorAction Stop
         Write-Output ('KILLED ' + $p.ProcessId)
         $killed++
      } catch {
         Write-Output ('FAILED ' + $p.ProcessId)
      }
   }
}
Write-Output ('KILLED_TOTAL=' + $killed)
