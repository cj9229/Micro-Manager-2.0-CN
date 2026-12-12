$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.IO.Compression.FileSystem

$dir = 'C:\Program Files\Micro-Manager-2.0\plugins\Micro-Manager'
$needle = 'org/micromanager/internal/MMStudio.class'
foreach ($jar in (Get-ChildItem $dir -Filter '*.jar')) {
   try {
      $zip = [System.IO.Compression.ZipFile]::OpenRead($jar.FullName)
      $hit = $zip.Entries | Where-Object { $_.FullName -eq $needle }
      if ($hit) {
         Write-Output ('MMSTUDIO IN ' + $jar.Name + '  (' + $jar.Length + ' bytes)')
      }
      $zip.Dispose()
   } catch {
      Write-Output ('ERR ' + $jar.Name + ' ' + $_.Exception.Message)
   }
}
Write-Output '--- done ---'
