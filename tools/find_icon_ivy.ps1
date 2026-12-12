$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
Select-String -Path 'C:\Users\PC\Desktop\2\micro-manager-main\buildscripts\ivy.xml' -Pattern 'iconloader|bulenkov' -Context 1,1 | ForEach-Object {
   Write-Output $_.Context.PreContext
   Write-Output $_.Line
   Write-Output $_.Context.PostContext
}
