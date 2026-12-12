$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$mm = 'C:\Users\PC\Desktop\2\micro-manager-main'

# MMVersion.VERSION_STRING is a compile-time constant: it is inlined into every
# class that references it, so a full recompile of build/Java is required for a
# new version string to take effect.
$buildJava = Join-Path $mm 'build\Java'
if (Test-Path $buildJava) {
   Remove-Item $buildJava -Recurse -Force
   Write-Output 'REMOVED build\Java'
}

& 'C:\Users\PC\Desktop\2\tools\build_all_java.ps1'
Write-Output ('MMJ_EXISTS=' + (Test-Path (Join-Path $buildJava 'MMJ_.jar')))
Write-Output ('PLUGIN_JARS=' + (Get-ChildItem (Join-Path $buildJava 'plugins') -File -Filter '*.jar' -ErrorAction SilentlyContinue).Count)
