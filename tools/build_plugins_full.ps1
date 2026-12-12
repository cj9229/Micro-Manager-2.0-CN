param(
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\plugins',
   [string]$Out = 'C:\Users\PC\Desktop\2\mm_patch',
   [string]$MM = 'C:\Program Files\Micro-Manager-2.0',
   [string]$ListFile = 'C:\Users\PC\Desktop\2\tools\plugin_patch_files.txt'
)
# Compile WHOLE plugin source trees (for the plugins that already have patched
# classes) into mm_patch, so the patched classes can link against their siblings
# even though the plugin jars are loaded by a child class loader.
# NOTE: keep this file ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI).
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$javac = $null
foreach ($d in (Get-ChildItem 'C:\Program Files\Eclipse Adoptium' -Directory -ErrorAction SilentlyContinue)) {
   $p = Join-Path $d.FullName 'bin\javac.exe'
   if (Test-Path $p) { $javac = $p; break }
}
if (-not $javac) { Write-Output 'NO_JAVAC'; exit 2 }
Write-Output ('JAVAC=' + $javac)

# which plugins already needed patching?
$names = New-Object System.Collections.Generic.HashSet[string]
foreach ($line in [System.IO.File]::ReadAllLines($ListFile, [Text.Encoding]::UTF8)) {
   if ($line.Trim() -eq '') { continue }
   $rel = $line.Substring($Root.Length).TrimStart('\')
   $name = $rel.Split('\')[0]
   [void]$names.Add($name)
}
Write-Output ('PLUGINS=' + $names.Count)

$cp = (Join-Path $MM 'ij.jar') + ';' +
      (Join-Path $MM 'plugins\Micro-Manager\*') + ';' +
      (Join-Path $MM 'mmplugins\*') + ';' +
      $Out

$tmp = 'C:\Users\PC\Desktop\2\tools\plugin_full_files.txt'
$okList = New-Object System.Collections.ArrayList
$failList = New-Object System.Collections.ArrayList

foreach ($name in $names) {
   $dir = Join-Path $Root $name
   if (-not (Test-Path $dir)) { [void]$failList.Add($name + ':NODIR'); continue }
   $files = Get-ChildItem $dir -Recurse -File -Filter '*.java'
   $list = New-Object System.Collections.ArrayList
   # javac argfiles treat backslashes inside quotes as escapes, keep paths unquoted
   foreach ($f in $files) { [void]$list.Add($f.FullName) }
   if ($list.Count -eq 0) { continue }
   [System.IO.File]::WriteAllLines($tmp, [string[]]$list.ToArray(), (New-Object System.Text.UTF8Encoding($false)))
   $javacArgs = @('-nowarn', '-encoding', 'UTF-8', '-source', '8', '-target', '8', '-d', $Out, '-cp', $cp, ('@' + $tmp))
   $res = & $javac @javacArgs 2>&1
   if ($LASTEXITCODE -eq 0) {
      [void]$okList.Add($name + '(' + $files.Count + ')')
   } else {
      [void]$failList.Add($name)
      $res | ForEach-Object { Write-Output ('   ' + $_) }
   }
}
Write-Output ('OK=' + ($okList -join ', '))
Write-Output ('FAILED=' + ($failList -join ', '))
