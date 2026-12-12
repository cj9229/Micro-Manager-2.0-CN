$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$dir = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java\org\micromanager\internal\hcwizard'

function Ensure-Import($text) {
   if ($text -match 'import\s+org\.micromanager\.internal\.utils\.I18n;') { return $text }
   return [regex]::Replace($text, '(package\s+[\w\.]+;\s*\r?\n)', "`$1`r`nimport org.micromanager.internal.utils.I18n;`r`n", 1)
}

function Patch($name, $pairs) {
   $p = Join-Path $dir $name
   $text = [System.IO.File]::ReadAllText($p, [Text.Encoding]::UTF8)
   $orig = $text
   foreach ($pair in $pairs) { $text = $text.Replace($pair[0], $pair[1]) }
   if ($text -ne $orig) {
      $text = Ensure-Import $text
      [System.IO.File]::WriteAllText($p, $text, [Text.UTF8Encoding]::new($false))
      Write-Output ('PATCHED ' + $name)
   } else { Write-Output ('NOCHANGE ' + $name) }
}

Patch 'DevicesPage.java' @(
   ,@("""            ""Name"",""", """            I18n.tr(""Name""),""")
   ,@("""            ""Adapter/Module"",""", """            I18n.tr(""Adapter/Module""),""")
   ,@("""            ""Description"",""", """            I18n.tr(""Description""),""")
   ,@("""            ""Status""`r`n      };""", """            I18n.tr(""Status"")`r`n      };""")
   ,@("""List by Module"", ""List by Type"""", """I18n.tr(""List by Module""), I18n.tr(""List by Type"")""")
)

Patch 'LabelsPage.java' @(
   ,@("""            ""State"",""", """            I18n.tr(""State""),""")
   ,@("""            ""Label""`r`n      };""", """            I18n.tr(""Label"")`r`n      };""")
   ,@("""            ""State devices""`r`n      };""", """            I18n.tr(""State devices"")`r`n      };""")
)
