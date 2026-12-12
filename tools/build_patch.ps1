param(
   [string]$Out = 'C:\Users\PC\Desktop\2\mm_patch',
   [string]$List = 'C:\Users\PC\Desktop\2\tools\patch_files.txt',
   [string]$MM = 'C:\Program Files\Micro-Manager-2.0'
)
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$javac = $null
foreach ($d in (Get-ChildItem 'C:\Program Files\Eclipse Adoptium' -Directory -ErrorAction SilentlyContinue)) {
   $p = Join-Path $d.FullName 'bin\javac.exe'
   if (Test-Path $p) { $javac = $p; break }
}
if (-not $javac -and $env:JAVA_HOME) {
   $p = Join-Path $env:JAVA_HOME 'bin\javac.exe'
   if (Test-Path $p) { $javac = $p }
}
if (-not $javac) {
   Write-Output 'NO_JAVAC'
   exit 2
}
Write-Output ('JAVAC=' + $javac)

if (-not (Test-Path $Out)) { New-Item -ItemType Directory -Path $Out | Out-Null }
$cp = (Join-Path $MM 'ij.jar') + ';' + (Join-Path $MM 'plugins\Micro-Manager\*')

$javacArgs = @(
   '-nowarn',
   '-encoding', 'UTF-8',
   '-source', '8',
   '-target', '8',
   '-d', $Out,
   '-cp', $cp,
   ('@' + $List)
)

Write-Output ('OUT=' + $Out)
Write-Output '--- javac output ---'
& $javac @javacArgs 2>&1 | ForEach-Object { Write-Output $_ }
Write-Output ('EXIT=' + $LASTEXITCODE)

$count = 0
if (Test-Path $Out) {
   $count = (Get-ChildItem $Out -Recurse -Filter '*.class').Count
}
Write-Output ('CLASS_FILES=' + $count)
