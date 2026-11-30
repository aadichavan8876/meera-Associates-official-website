$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
Write-Host "Total scrip html files: $($files.Count)"
$files | ForEach-Object { Write-Host $_.FullName }
