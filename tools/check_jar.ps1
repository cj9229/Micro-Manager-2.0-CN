$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Add-Type -AssemblyName System.IO.Compression.FileSystem

$jar = 'C:\Program Files\Micro-Manager-2.0\plugins\Micro-Manager\MMJ_.jar'
$zip = [System.IO.Compression.ZipFile]::OpenRead($jar)
foreach ($n in @('org/micromanager/internal/utils/I18n.class', 'org/micromanager/internal/MMStudio.class', 'plugins.config')) {
   $hit = $zip.Entries | Where-Object { $_.FullName -eq $n }
   if ($hit) { Write-Output ('YES ' + $n) } else { Write-Output ('NO  ' + $n) }
}
Write-Output ('ENTRIES=' + $zip.Entries.Count)
$zip.Dispose()
