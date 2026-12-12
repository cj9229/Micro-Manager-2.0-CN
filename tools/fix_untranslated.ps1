$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$base = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'

function Ensure-Import($path, $text) {
   if ($text -match 'import\s+org\.micromanager\.internal\.utils\.I18n;') { return $text }
   return [regex]::Replace($text, '(package\s+[\w\.]+;\s*\r?\n)', "`$1`r`nimport org.micromanager.internal.utils.I18n;`r`n", 1)
}

function Patch-File($path, $pairs) {
   $text = [System.IO.File]::ReadAllText($path, [Text.Encoding]::UTF8)
   $orig = $text
   foreach ($p in $pairs) {
      $text = $text.Replace($p[0], $p[1])
   }
   if ($text -ne $orig) {
      $text = Ensure-Import $path $text
      [System.IO.File]::WriteAllText($path, $text, [Text.UTF8Encoding]::new($false))
      Write-Output ('PATCHED: ' + (Split-Path $path -Leaf))
   } else {
      Write-Output ('NOCHANGE: ' + (Split-Path $path -Leaf))
   }
}

Patch-File "$base\org\micromanager\internal\ConfigGroupPad.java" @(
   ,@('            "Group",', '            I18n.tr("Group"),')
   ,@('            "Preset"', '            I18n.tr("Preset")')
)

Patch-File "$base\org\micromanager\quickaccess\internal\controls\ShutterControl.java" @(
   ,@('new JCheckBox("Auto")', 'new JCheckBox(I18n.tr("Auto"))')
)

Patch-File "$base\org\micromanager\acquisition\internal\acqengjcompat\multimda\MultiMDAFrame.java" @(
   ,@('new JLabel("Preset")', 'new JLabel(I18n.tr("Preset"))')
)

Patch-File "$base\org\micromanager\internal\pluginmanagement\DefaultPluginManager.java" @(
   ,@('new SortedMenu("Plugins")', 'new SortedMenu(I18n.tr("Plugins"))')
)
