$files = Get-ChildItem -Path 'scripts' -Filter '*.css' -Recurse
foreach ($f in $files) {
    $c = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    $wrap = ([regex]::Match($c, '\.([a-z0-9-]+-page-wrap)\s*\{')).Groups[1].Value
    $cards = [regex]::Matches($c, '^\.([a-z0-9-]+-card)\s*\{', [System.Text.RegularExpressions.RegexOptions]::Multiline) |
             ForEach-Object { $_.Groups[1].Value } |
             Where-Object { $_ -notmatch 'metric-card$|director-card$|subsidiary-card$|group-card$|kpi-card$|trade-card$|factsheet-card$|cta-card$|filing-badge-card$' } |
             Select-Object -Unique
    if (-not $wrap -or $cards.Count -ne 1) {
        Write-Host ("REVIEW: {0,-26} wrap={1,-26} cards={2}" -f $f.Name, $wrap, ($cards -join ','))
    }
}
Write-Host "Checked all $($files.Count) scrip CSS files."
