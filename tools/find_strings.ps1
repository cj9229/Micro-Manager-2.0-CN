$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
$pats = @('Multi-D Acq', '"Plugins"', '"Group"', '"Preset"', 'Image info \(from camera\)', '"Auto"', 'Select the configuration file', 'This wizard will walk you through')
foreach ($p in $pats) {
   Write-Output ("### " + $p)
   Get-ChildItem $root -Recurse -File -Filter '*.java' |
      Select-String -Pattern $p |
      ForEach-Object { Write-Output ('   ' + $_.Filename + ':' + $_.LineNumber + ': ' + $_.Line.Trim()) }
}
