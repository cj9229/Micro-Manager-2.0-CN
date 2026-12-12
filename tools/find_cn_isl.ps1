$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$api = 'https://api.github.com/repos/jrsoftware/issrc/contents/Files/Languages/Unofficial'
try {
   $r = Invoke-WebRequest -Uri $api -UseBasicParsing -TimeoutSec 20 -Headers @{ 'User-Agent' = 'ps' }
   $items = $r.Content | ConvertFrom-Json
   foreach ($it in $items) { Write-Output ('GH ' + $it.name) }
} catch {
   Write-Output ('GH_ERR ' + $_.Exception.Message)
}
$page = 'https://jrsoftware.org/files/istrans/'
try {
   $p = Invoke-WebRequest -Uri $page -UseBasicParsing -TimeoutSec 20
   $m = [regex]::Matches($p.Content, 'href="([^"]*Chinese[^"]*)"')
   foreach ($x in $m) { Write-Output ('ISL ' + $x.Groups[1].Value) }
} catch {
   Write-Output ('PAGE_ERR ' + $_.Exception.Message)
}
