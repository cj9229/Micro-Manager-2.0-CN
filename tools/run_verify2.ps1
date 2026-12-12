$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVAC = 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin\javac.exe'
$JAVA = 'C:\Users\PC\Desktop\2\tools\jdk-21.0.2\bin\java.exe'
$JAR = 'C:\Users\PC\Desktop\2\micro-manager-main\build\Java\MMJ_.jar'
$OUT = 'C:\Users\PC\Desktop\2\tools\verify-out'
New-Item -ItemType Directory -Force -Path $OUT | Out-Null
& $JAVAC -encoding UTF-8 -cp $JAR -d $OUT 'C:\Users\PC\Desktop\2\tools\VerifyI18n2.java' 2>&1
Write-Output ('COMPILE_EXIT=' + $LASTEXITCODE)
$cp = $OUT + ';' + $JAR
& $JAVA '-Djava.awt.headless=true' -cp $cp VerifyI18n2
