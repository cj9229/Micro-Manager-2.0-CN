$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVA = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\java.exe'
$JAVAC = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\javac.exe'
$CLASSDIR = 'C:\Users\PC\Desktop\2\tools\verify-classes'
Set-Location 'C:\Users\PC\Desktop\2\tools'

Write-Output '=== Locate I18n.class ==='
Get-ChildItem 'C:\Users\PC\Desktop\2\tools' -Recurse -File -Filter 'I18n.class' | Select-Object -ExpandProperty FullName

Write-Output '=== Compile demo ==='
& $JAVAC -encoding UTF-8 -cp $CLASSDIR -d $CLASSDIR 'C:\Users\PC\Desktop\2\tools\I18nDemo.java' 2>&1
Write-Output ('DEMO_COMPILE_EXIT=' + $LASTEXITCODE)

Write-Output '=== Run demo ==='
& $JAVA '-Djava.awt.headless=true' -cp $CLASSDIR I18nDemo
Write-Output ('DEMO_RUN_EXIT=' + $LASTEXITCODE)
