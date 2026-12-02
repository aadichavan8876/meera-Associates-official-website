$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$marker = '/* === SITE-WIDE SLATE CANVAS & SIGNATURE BLOCK PARITY === */'
$scripCssFiles = Get-ChildItem -Path 'scripts' -Filter '*.css' -Recurse
$updatedCount = 0

foreach ($f in $scripCssFiles) {
    $css = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    if ($css.Contains($marker)) {
        continue
    }

    $wrapMatch = [regex]::Match($css, '\.([a-z0-9-]+-page-wrap)\s*\{')
    $mainCardMatch = [regex]::Match($css, '\.([a-z0-9-]+-card)\s*\{[^}]*margin-bottom:\s*2\dpx')
    if (-not $mainCardMatch.Success) {
        $prefix = $wrapMatch.Groups[1].Value -replace '-page-wrap$', ''
        $cardClass = "$prefix-card"
    } else {
        $cardClass = $mainCardMatch.Groups[1].Value
    }

    $wrapClass = $wrapMatch.Groups[1].Value
    if (-not $wrapClass -or -not $cardClass) {
        Write-Host "SKIPPED (missing class): $($f.FullName)"
        continue
    }

    $block = @"

$marker
.$wrapClass {
    background: linear-gradient(180deg, #cbd5e1 0%, #b4c2d4 100%) !important;
}

.$cardClass,
.sidebar-brand-card,
.sidebar-credentials-card,
.sidebar-peers-card,
.sidebar-disclaimer-card {
    background: #ffffff;
    border: 1px solid #94a3b8;
    border-top: 3px solid #0284c7;
    box-shadow: 0 10px 24px -4px rgba(15, 23, 42, 0.16), 0 4px 10px -2px rgba(15, 23, 42, 0.08);
    transition: border-color 0.25s ease, box-shadow 0.25s ease;
}

.${cardClass}:hover,
.sidebar-brand-card:hover,
.sidebar-credentials-card:hover,
.sidebar-peers-card:hover {
    border-color: #38bdf8;
    border-top-color: #00f0ff;
    box-shadow: 0 14px 28px -6px rgba(2, 132, 199, 0.22), 0 4px 10px rgba(15, 23, 42, 0.08);
}
"@

    $css = $css.TrimEnd() + "`n" + $block.Replace("`r`n", "`n") + "`n"
    [System.IO.File]::WriteAllText($f.FullName, $css, $utf8NoBom)
    $updatedCount++
}

Write-Host "Updated $updatedCount of $($scripCssFiles.Count) scrip CSS files."
