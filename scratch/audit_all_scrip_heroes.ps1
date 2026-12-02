$htmlFiles = Get-ChildItem -Path 'scripts' -Filter '*.html' -Recurse
Write-Host "Checking $($htmlFiles.Count) scrip HTML files for hero class patterns..."
foreach ($f in $htmlFiles) {
    $c = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    $hasCompanyTitle = $c -match '-company-title"'
    $hasBadgeStrip = $c -match '-hero-badge-strip"'
    $hasHeroTitle = $c -match '-hero-title"'
    $hasHeroSub = $c -match '-hero-subtitle"'
    $hasDarkHero = $c -match '-hero">'
    if ($hasCompanyTitle -or $hasBadgeStrip -or -not ($hasHeroTitle -and $hasHeroSub)) {
        Write-Host ("MISMATCH: {0,-30} companyTitle={1,-5} badgeStrip={2,-5} heroTitle={3,-5} heroSub={4,-5}" -f $f.Name, $hasCompanyTitle, $hasBadgeStrip, $hasHeroTitle, $hasHeroSub)
    }
}
Write-Host "Hero audit complete."
