$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$jdk = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2'
$tmp = 'C:\Users\PC\Desktop\2\tools\vercheck'

$targets = @(
   @{ Name = 'build'; Jar = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\MMJ_.jar' },
   @{ Name = 'stage'; Jar = 'C:\Users\PC\Desktop\2\stage\Release\x64\plugins\Micro-Manager\MMJ_.jar' },
   @{ Name = 'installed'; Jar = 'C:\Program Files\Micro-Manager-2.0\plugins\Micro-Manager\MMJ_.jar' }
)

$srcDir = Join-Path $tmp 'src'
if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
New-Item -ItemType Directory -Force -Path $srcDir | Out-Null
$javaSrc = Join-Path $srcDir 'PrintVer.java'
$code = @'
public class PrintVer {
   public static void main(String[] args) {
      System.out.println("VERSION=" + org.micromanager.internal.MMVersion.VERSION_STRING);
   }
}
'@
[System.IO.File]::WriteAllText($javaSrc, $code, [Text.UTF8Encoding]::new($false))

foreach ($t in $targets) {
   if (-not (Test-Path $t.Jar)) { Write-Output ($t.Name + ': MISSING'); continue }
   & (Join-Path $jdk 'bin\javac.exe') '-d' $tmp '-cp' $t.Jar $javaSrc 2>&1 | Write-Output
   if ($LASTEXITCODE -ne 0) { Write-Output ($t.Name + ': COMPILE_FAIL'); continue }
   $out = & (Join-Path $jdk 'bin\java.exe') '-cp' ($tmp + ';' + $t.Jar) 'PrintVer' 2>&1
   Write-Output ($t.Name + ': ' + ($out -join ' '))
}
