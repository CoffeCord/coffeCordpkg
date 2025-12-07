$link = "https://github.com/CoffeCord/coffeCordpkg/releases/latest/download/CoffeCordCli.exe"

$outfile = "$env:TEMP\CoffeCordCli.exe"

Write-Output "Downloading installer to $outfile"

Invoke-WebRequest -Uri "$link" -OutFile "$outfile"

Write-Output ""

Start-Process -Wait -NoNewWindow -FilePath "$outfile"

# Cleanup
Remove-Item -Force "$outfile"
