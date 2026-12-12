param(
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\plugins',
   [string]$Out = 'C:\Users\PC\Desktop\2\mm_patch',
   [string]$MM = 'C:\Program Files\Micro-Manager-2.0',
   [string]$ListFile = 'C:\Users\PC\Desktop\2\tools\plugin_patch_files.txt',
   [switch]$MakeList
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$javac = $null
foreach ($d in (Get-ChildItem 'C:\Program Files\Eclipse Adoptium' -Directory -ErrorAction SilentlyContinue)) {
   $p = Join-Path $d.FullName 'bin\javac.exe'
   if (Test-Path $p) { $javac = $p; break }
}
if (-not $javac) { Write-Output 'NO_JAVAC'; exit 2 }

if ($MakeList) {
   $files = New-Object System.Collections.ArrayList
   foreach ($f in (Get-ChildItem $Root -Recurse -File -Filter '*.java')) {
      $t = [System.IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
      if ($t -match 'I18n\.') { [void]$files.Add($f.FullName) }
   }
   [System.IO.File]::WriteAllLines($ListFile, [string[]]$files.ToArray(), (New-Object System.Text.UTF8Encoding($false)))
   Write-Output ('PLUGIN_PATCH_FILES=' + $files.Count)
   exit 0
}

if (-not (Test-Path $Out)) { New-Item -ItemType Directory -Path $Out | Out-Null }
$cp = (Join-Path $MM 'ij.jar') + ';' +
      (Join-Path $MM 'plugins\Micro-Manager\*') + ';' +
      (Join-Path $MM 'mmplugins\*') + ';' +
      $Out

$javacArgs = @(
   '-nowarn', '-encoding', 'UTF-8',
   '-source', '8', '-target', '8',
   '-d', $Out,
   '-cp', $cp,
   ('@' + $ListFile)
)

Write-Output ('JAVAC=' + $javac)
& $javac @javacArgs 2>&1 | ForEach-Object { Write-Output $_ }
Write-Output ('EXIT=' + $LASTEXITCODE)
