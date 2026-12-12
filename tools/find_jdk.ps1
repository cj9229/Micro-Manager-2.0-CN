$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

Write-Output '--- where.exe ---'
foreach ($exe in @('java.exe', 'javac.exe', 'mvn.cmd', 'gradle.bat')) {
   $r = & where.exe $exe 2>$null
   if ($r) { Write-Output ($exe + ' -> ' + ($r -join '; ')) } else { Write-Output ($exe + ' -> not found') }
}

Write-Output '--- env ---'
Write-Output ('JAVA_HOME=' + $env:JAVA_HOME)
Write-Output ('M2_HOME=' + $env:M2_HOME)
Write-Output ('MAVEN_HOME=' + $env:MAVEN_HOME)

Write-Output '--- common install dirs ---'
$dirs = @(
   'C:\Program Files\Java',
   'C:\Program Files\Eclipse Adoptium',
   'C:\Program Files\Microsoft\jdk',
   'C:\Program Files\Zulu',
   'C:\Program Files\BellSoft',
   'C:\Program Files\Amazon Corretto',
   'C:\Program Files\JetBrains',
   'C:\Program Files\Android\Android Studio',
   'C:\Program Files\Micro-Manager*',
   'C:\Users\PC\.jdks',
   'C:\Users\PC\.sdkman',
   'C:\Users\PC\scoop\apps',
   'C:\ProgramData\chocolatey\lib',
   'C:\Users\PC\AppData\Local\Programs'
)
foreach ($d in $dirs) {
   foreach ($p in (Resolve-Path $d -ErrorAction SilentlyContinue)) {
      Write-Output ('EXISTS ' + $p)
   }
}

Write-Output '--- registry ---'
$keys = @(
   'HKLM:\SOFTWARE\JavaSoft\JDK',
   'HKLM:\SOFTWARE\JavaSoft\Java Development Kit',
   'HKLM:\SOFTWARE\Eclipse Adoptium\JDK'
)
foreach ($k in $keys) {
   if (Test-Path $k) {
      Get-ChildItem $k -ErrorAction SilentlyContinue | ForEach-Object { Write-Output ('REG ' + $_.Name) }
   }
}

Write-Output '--- maven repo ---'
foreach ($p in @('C:\Users\PC\.m2\repository', 'C:\Users\PC\.m2\settings.xml')) {
   if (Test-Path $p) { Write-Output ('EXISTS ' + $p) }
}
