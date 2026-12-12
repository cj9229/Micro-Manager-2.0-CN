$ErrorActionPreference = 'Continue'
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$JAVAC = 'C:\Users\PC\Desktop\2\tools\jdk-11.0.2\bin\javac.exe'
$SRC = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
$ART = 'C:\Users\PC\Desktop\2\micro-manager-main\dependencies\artifacts'
$OUT = 'C:\Users\PC\Desktop\2\tools\i18n-classes'

New-Item -ItemType Directory -Force -Path $OUT | Out-Null

$cpParts = @()
Get-ChildItem $ART -Recurse -File -Filter '*.jar' | ForEach-Object { $cpParts += $_.FullName }
Get-ChildItem 'C:\Users\PC\Desktop\2\tools\apache-ant-1.10.14\lib' -File -Filter '*.jar' | ForEach-Object { $cpParts += $_.FullName }
$cp = ($cpParts -join ';')

$files = @(
   "$SRC\org\micromanager\internal\utils\I18n.java"
   "$SRC\org\micromanager\internal\utils\GUIUtils.java"
   "$SRC\org\micromanager\internal\MainFrame.java"
   "$SRC\org\micromanager\internal\dialogs\OptionsDlg.java"
   "$SRC\org\micromanager\internal\dialogs\IntroDlg.java"
   "$SRC\org\micromanager\internal\hcwizard\ConfigWizard.java"
   "$SRC\org\micromanager\acquisition\internal\AcquisitionSelector.java"
   "$SRC\org\micromanager\quickaccess\internal\QuickAccessFactory.java"
   "$SRC\org\micromanager\quickaccess\internal\controls\SnapButton.java"
   "$SRC\org\micromanager\quickaccess\internal\controls\LiveButton.java"
)

Write-Output '=== Compiling i18n-modified files (with sourcepath for dependencies) ==='
& $JAVAC -encoding UTF-8 -source 8 -target 8 -cp $cp -sourcepath $SRC -d $OUT $files > C:\Users\PC\Desktop\2\tools\compile_i18n.log 2>&1
Write-Output ('COMPILE_EXIT=' + $LASTEXITCODE)
