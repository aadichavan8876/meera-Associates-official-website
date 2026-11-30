$css = Get-Content "styles.css" -Raw
$matches = [regex]::Matches($css, '(?m)^\.footer-social-[a-z]+.*')
$matches | ForEach-Object { Write-Host $_.Value }
