$files = Get-ChildItem -Path 'scripts' -Filter '*.css' -Recurse
Write-Host "Checking $($files.Count) scrip CSS files..."
foreach ($f in $files) {
    $c = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    $hasPageWrap = $c -match '\.[a-z0-9-]+-page-wrap\s*\{'
    $cardMatches = [regex]::Matches($c, '\.([a-z0-9-]+-card)\s*\{') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique
    $dirMatches = [regex]::Matches($c, '\.(director-card|group-card|subsidiary-card|kpi-card)\s*\{') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique
    $cardsStr = ($cardMatches | Where-Object { $_ -notmatch '-metric-card$' }) -join ','
    if (-not $hasPageWrap -or -not $cardsStr) {
        Write-Host "CHECK: $($f.Name) | pageWrap=$hasPageWrap | cards=$cardsStr | sub=$($dirMatches -join ',')"
    }
}
Write-Host "Done checking scrip CSS patterns."
