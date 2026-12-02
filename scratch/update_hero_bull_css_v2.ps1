$cssPath = "styles.css"
$css = [System.IO.File]::ReadAllText($cssPath, [System.Text.Encoding]::UTF8)

$oldCss1Pattern = '(?s)\.hero-title-with-bull \{.*?\.hero-bull-img \{.*?\}'
$newCss1 = @"
.hero-title-row {
    position: relative;
}

.hero-title-bull-wrap {
    position: absolute;
    right: 6px;
    top: 62%;
    transform: translateY(-50%);
    pointer-events: none;
    z-index: 2;
    display: flex;
    align-items: center;
    justify-content: center;
}

.hero-bull-img {
    width: 175px;
    height: auto;
    display: block;
    object-fit: contain;
    transform: scaleX(-1);
    filter: invert(1) brightness(1.18) drop-shadow(0 0 18px rgba(0, 240, 255, 0.45));
    opacity: 0.95;
}
"@

$oldCss2Pattern = '(?s)    \.hero-title-with-bull \{.*?    \.hero-bull-img \{.*?\}'
$newCss2 = @"
    .hero-title-bull-wrap {
        position: static;
        transform: none;
        margin: 12px auto 16px;
    }
    .hero-bull-img {
        width: 120px;
    }
"@

$cssNorm = $css.Replace("`r`n", "`n")
if ($cssNorm -match $oldCss1Pattern -and $cssNorm -match $oldCss2Pattern) {
    $cssNorm = [regex]::Replace($cssNorm, $oldCss1Pattern, $newCss1.Replace("`r`n", "`n"), 1)
    $cssNorm = [regex]::Replace($cssNorm, $oldCss2Pattern, $newCss2.Replace("`r`n", "`n"), 1)
    [System.IO.File]::WriteAllText($cssPath, $cssNorm.Replace("`n", "`r`n"), [System.Text.Encoding]::UTF8)
    Write-Host "Updated styles.css successfully"
} else {
    Write-Host "ERROR: CSS patterns not found"
}
