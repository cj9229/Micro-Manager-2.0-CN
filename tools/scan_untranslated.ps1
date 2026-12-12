param(
   [switch]$Summary,   # print per-file counts only
   [switch]$Apply,     # actually wrap literals in I18n.tr() and write files
   [string]$Only,      # filter report: RISK | MANUAL | CONCAT | SCAN
   [string]$OutFile,   # write report to this file (utf8)
   [string]$Root = 'C:\Users\PC\Desktop\2\micro-manager-main\mmstudio\src\main\java'
)
# NOTE: keep this file ASCII-only. PowerShell 5.1 reads BOM-less scripts as ANSI,
# so non-ASCII comments break the parser when the script is dot-sourced or piped.
$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$root = $Root
$importStmt = 'import org.micromanager.internal.utils.I18n;'

# Java string literal, escapes aware: group 1 = contents.
$LIT = '"((?:[^"\\]|\\.)*)"'
$litRegex = [regex]$LIT

# Every place where UI text appears. Groups 1..N must be literal contents.
$rawContexts = @(
   # component constructors
   'new\s+JLabel\s*\(\s*__LIT__',
   'new\s+JButton\s*\(\s*__LIT__',
   'new\s+JToggleButton\s*\(\s*__LIT__',
   'new\s+JCheckBox\s*\(\s*__LIT__',
   'new\s+JRadioButton\s*\(\s*__LIT__',
   'new\s+JRadioButtonMenuItem\s*\(\s*__LIT__',
   'new\s+JMenuItem\s*\(\s*__LIT__',
   'new\s+JCheckBoxMenuItem\s*\(\s*__LIT__',
   'new\s+JMenu\s*\(\s*__LIT__',
   'new\s+JPopupMenu\s*\(\s*__LIT__',
   'new\s+JFrame\s*\(\s*__LIT__',
   'new\s+JInternalFrame\s*\(\s*__LIT__',
   'new\s+JDialog\s*\(\s*[^,;]*?,\s*__LIT__',
   'new\s+TitledBorder\s*\(\s*__LIT__',
   # border titles
   'createTitledBorder\s*\(\s*__LIT__',
   'createTitledBorder\s*\(\s*[^,;]+,\s*__LIT__',
   # runtime assignments
   '\.setText\s*\(\s*__LIT__',
   '\.setTitle\s*\(\s*__LIT__',
   '\.setToolTipText\s*\(\s*__LIT__',
   '\.addItem\s*\(\s*__LIT__',
   '\.addTab\s*\(\s*__LIT__',
   'title_\s*=\s*__LIT__',
   'instructionsText_\s*=\s*__LIT__',
   'nameFieldLabelText_\s*=\s*__LIT__',
   # dialog messages (title + body of the 3/4 arg variants)
   'show(?:Message|Confirm|Input)Dialog\s*\(\s*[A-Za-z0-9_\.]+\s*,\s*__LIT__\s*,\s*__LIT__',
   'show(?:Message|Confirm|Input)Dialog\s*\(\s*[A-Za-z0-9_\.]+\s*,\s*__LIT__',
   # project helpers that render text
   'createHelpText\s*\(\s*__LIT__',
   'ReportingUtils\.show\w+\s*\(\s*__LIT__\s*,\s*__LIT__',
   'ReportingUtils\.show\w+\s*\(\s*[A-Za-z0-9_\.]+\s*,\s*__LIT__\s*,\s*__LIT__',
   'ReportingUtils\.show\w+\s*\(\s*[A-Za-z0-9_\.]+\s*,\s*__LIT__',
   'ReportingUtils\.show\w+\s*\(\s*__LIT__',
   # window decoration / action names
   'setTitle\s*\(\s*__LIT__',
   'putValue\s*\(\s*(?:Action|AbstractAction)\.(?:NAME|SHORT_DESCRIPTION|LONG_DESCRIPTION)\s*,\s*__LIT__'
)
$contexts = $rawContexts | ForEach-Object { $_.Replace('__LIT__', $LIT) }

# Layout keywords and other obviously non-UI literals.
$layoutWords = '^(fill|fillx|filly|grow|growx|growy|wrap|span|spanx|spany|split|push|pushx|pushy|flowx|flowy|insets|gap|gaptop|gapleft|gapright|gapbottom|alignx|aligny|hidemode|width|height|w|h|x|y|cell|skip|growprio|none|both|left|right|center|top|bottom|north|south|east|west)$'

$riskyContexts = @('\.addItem\s*\(\s*', 'title_\s*=\s*', 'instructionsText_\s*=\s*', 'nameFieldLabelText_\s*=\s*')

function Get-SkipBack {
   param([string]$Text, [int]$Pos)
   $i = $Pos
   while ($i -gt 0 -and [char]::IsWhiteSpace($Text[$i - 1])) { $i-- }
   return $i
}

function Get-SkipFwd {
   param([string]$Text, [int]$Pos)
   $i = $Pos
   while ($i -lt $Text.Length -and [char]::IsWhiteSpace($Text[$i])) { $i++ }
   return $i
}

$files = Get-ChildItem $root -Recurse -File -Filter '*.java'
$results = New-Object System.Collections.ArrayList
$changedFiles = 0
$wrapped = 0

foreach ($f in $files) {
   $path = $f.FullName
   $bytes = [System.IO.File]::ReadAllBytes($path)
   $hasBom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
   $text = [System.Text.Encoding]::UTF8.GetString($bytes)
   if ($hasBom) { $text = $text.Substring(1) }
   $eol = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }

   $hits = @{}
   foreach ($pat in $contexts) {
      foreach ($m in [regex]::Matches($text, $pat)) {
         for ($gi = 1; $gi -lt $m.Groups.Count; $gi++) {
            $g = $m.Groups[$gi]
            if (-not $g.Success -or $g.Length -eq 0) { continue }
            $quoteIdx = $g.Index - 1
            if ($quoteIdx -lt 0) { continue }
            if ($text[$quoteIdx] -ne [char]'"') { continue }
            $lit = $g.Value
            # already wrapped by I18n.tr(
            $lookBack = [Math]::Min(14, $quoteIdx)
            if ($lookBack -gt 0) {
               $before = $text.Substring($quoteIdx - $lookBack, $lookBack)
               if ($before -match 'I18n\.tr\s*\(\s*$') { continue }
            }
            # drop obvious non-UI text
            if ($lit -match '^[\s\-0-9\.\,:;%/+\*#@!]*$') { continue }
            if ($lit -match $layoutWords) { continue }
            if ($lit -match '\.(png|gif|jpg|jpeg|tif|tiff|jar|cfg|txt|java|class|xml|properties)$') { continue }
            if ($lit -match '^(http|https|www|file:)') { continue }
            # generated script / code snippets are not UI text
            if ($lit -match '^\s*(?:mm|gui|ij|IJ)\.\w+\(') { continue }
            $isRisky = $false
            foreach ($rp in $riskyContexts) {
               if ($pat.StartsWith($rp)) { $isRisky = $true }
            }
            $hits[$quoteIdx] = [PSCustomObject]@{
               File = $f.Name
               Line = ($text.Substring(0, $quoteIdx) -split "`n").Count
               Text = $lit
               Quote = $quoteIdx
               End = $g.Index + $g.Length
               Risky = $isRisky
               Manual = $false
               Fragment = $false
               ChainEnd = -1
            }
         }
      }
   }

   if ($hits.Count -eq 0) { continue }

   # --- plan wrapping ranges on the untouched text ---
   $plan = New-Object System.Collections.ArrayList
   $covered = @{}
   foreach ($c in ($hits.Values | Sort-Object Quote)) {
      if ($covered.ContainsKey($c.Quote)) { continue }

      # left neighbour: var + "..." -> we only see a fragment of the message
      $leftVar = $false
      $leftPos = Get-SkipBack $text $c.Quote
      if ($leftPos -gt 0 -and $text[$leftPos - 1] -eq [char]'+') {
         $prev = Get-SkipBack $text ($leftPos - 1)
         if ($prev -le 0 -or $text[$prev - 1] -ne [char]'"') { $leftVar = $true }
      }

      # follow chain of pure literal concatenation: "a" + "b" + "c"
      $rangeEnd = $c.End
      while ($true) {
         $p = Get-SkipFwd $text ($rangeEnd + 1)
         if ($p -ge $text.Length -or $text[$p] -ne [char]'+') { break }
         $q = Get-SkipFwd $text ($p + 1)
         if ($q -ge $text.Length -or $text[$q] -ne [char]'"') { break }
         $lm = $litRegex.Match($text, $q)
         if (-not $lm.Success -or $lm.Index -ne $q) { break }
         # group 1 spans the contents, so its end is exactly the closing quote
         $memberEnd = $lm.Groups[1].Index + $lm.Groups[1].Length
         $covered[$q] = $true
         $rangeEnd = $memberEnd
      }

      # right neighbour: "..." + var
      $rightVar = $false
      $afterPos = Get-SkipFwd $text ($rangeEnd + 1)
      if ($afterPos -lt $text.Length -and $text[$afterPos] -eq [char]'+') { $rightVar = $true }

      # a fragment with almost no English text (quotes, punctuation, CJK) is not worth wrapping
      $prefix = $text.Substring($c.Quote + 1, $rangeEnd - $c.Quote - 1)
      $letters = ([regex]::Matches($prefix, '[A-Za-z]')).Count
      if (($leftVar -or $rightVar) -and $letters -lt 4) {
         $c.Manual = $true
         [void]$plan.Add($c)
         continue
      }

      $c.ChainEnd = $rangeEnd
      if ($leftVar -or $rightVar) { $c.Fragment = $true }
      [void]$plan.Add($c)
   }

   # --- apply from the end so offsets stay valid ---
   foreach ($p in ($plan | Sort-Object Quote -Descending)) {
      if (-not $Apply -or $p.Manual) { continue }
      $rangeEnd = $p.End
      if ($p.ChainEnd -gt $rangeEnd) { $rangeEnd = $p.ChainEnd }
      $text = $text.Substring(0, $p.Quote) + 'I18n.tr(' + $text.Substring($p.Quote)
      $closing = $rangeEnd + 8
      $text = $text.Substring(0, $closing + 1) + ')' + $text.Substring($closing + 1)
      $wrapped++
   }

   # one report row per plan entry
   foreach ($p in $plan) { [void]$results.Add($p) }

   if ($Apply) {
      $needImport = ($text -notmatch 'import\s+org\.micromanager\.internal\.utils\.I18n\s*;')
      $pkgMatch = [regex]::Match($text, 'package\s+([\w\.]+)\s*;')
      if ($needImport) {
         if ($pkgMatch.Success -and $pkgMatch.Groups[1].Value -ne 'org.micromanager.internal.utils') {
            $insertAt = $pkgMatch.Index + $pkgMatch.Length
            $text = $text.Substring(0, $insertAt) + $eol + $eol + $importStmt + $text.Substring($insertAt)
         } elseif (-not $pkgMatch.Success) {
            # default package (e.g. MMStudioPlugin.java): append after the last import
            $imports = [regex]::Matches($text, 'import\s+[\w\.\*]+\s*;')
            if ($imports.Count -gt 0) {
               $last = $imports[$imports.Count - 1]
               $insertAt = $last.Index + $last.Length
               $text = $text.Substring(0, $insertAt) + $eol + $importStmt + $text.Substring($insertAt)
            }
         }
      }
      $enc = New-Object System.Text.UTF8Encoding($hasBom)
      [System.IO.File]::WriteAllText($path, $text, $enc)
      $changedFiles++
   }
}

if ($Only -eq 'RISK') { $results = @($results | Where-Object { $_.Risky }) }
if ($Only -eq 'MANUAL') { $results = @($results | Where-Object { $_.Manual }) }
if ($Only -eq 'CONCAT') { $results = @($results | Where-Object { $_.Fragment }) }
if ($Only -eq 'SCAN') { $results = @($results | Where-Object { -not $_.Fragment -and -not $_.Manual }) }

$out = New-Object System.Collections.ArrayList
[void]$out.Add('CANDIDATES=' + $results.Count)
if ($Apply) { [void]$out.Add('WRAPPED=' + $wrapped + ' FILES=' + $changedFiles) }
if ($Summary) {
   foreach ($grp in ($results | Group-Object File | Sort-Object Count -Descending)) {
      [void]$out.Add(('{0,4}  {1}' -f $grp.Count, $grp.Name))
   }
} else {
   foreach ($r in ($results | Sort-Object File, Line)) {
      $tag = ''
      if ($r.Manual) { $tag = ' [MANUAL]' }
      elseif ($r.Fragment) { $tag = ' [FRAGMENT]' }
      elseif ($r.Risky) { $tag = ' [RISK]' }
      [void]$out.Add($r.File + ':' + $r.Line + ' | ' + $r.Text + $tag)
   }
}

if ($OutFile) {
   [System.IO.File]::WriteAllLines($OutFile, [string[]]$out, (New-Object System.Text.UTF8Encoding($true)))
   Write-Output ('WROTE ' + $OutFile)
} else {
   $out | ForEach-Object { Write-Output $_ }
}
