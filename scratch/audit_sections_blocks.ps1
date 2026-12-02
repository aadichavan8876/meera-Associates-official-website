Write-Host "=== ROOT HTML SECTIONS ==="
Get-ChildItem -Path '.' -Filter '*.html' | ForEach-Object {
    $name = $_.Name
    $matches = [regex]::Matches((Get-Content $_.FullName -Raw), '<section[^>]*class="([^"]+)"')
    $classes = ($matches | ForEach-Object { $_.Groups[1].Value }) -join ', '
    Write-Host "${name}: $classes"
}

Write-Host "`n=== SCRIP CSS CARD & WRAPPER PATTERNS ==="
$scripCss = Get-ChildItem -Path 'scripts' -Filter '*.css' -Recurse
Write-Host "Total scrip CSS files:" $scripCss.Count
$samplePatterns = @{}
foreach ($f in $scripCss) {
    $txt = Get-Content $f.FullName -Raw
    $wrap = ([regex]::Match($txt, '\.([a-z0-9-]+-page-wrap)\s*\{')).Groups[1].Value
    $card = ([regex]::Match($txt, '\.([a-z0-9-]+-card)\s*\{')).Groups[1].Value
    $bgMatch = ([regex]::Match($txt, '\.[a-z0-9-]+-page-wrap\s*\{[^}]*background:\s*([^;]+);')).Groups[1].Value
    Write-Host ("{0,-28} wrap={1,-28} card={2,-22} bg={3}" -f $f.Name, $wrap, $card, $bgMatch)
}
