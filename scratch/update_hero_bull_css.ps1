$cssPath = "styles.css"
$css = [System.IO.File]::ReadAllText($cssPath, [System.Text.Encoding]::UTF8)

$target1 = ".hero-section .gradient-text {`r`n    background: linear-gradient(135deg, #ffffff 15%, #00f0ff 100%);`r`n    -webkit-background-clip: text;`r`n    -webkit-text-fill-color: transparent;`r`n    display: inline-block;`r`n}"

$rep1 = $target1 + "`r`n`r`n" + @"
.hero-title-with-bull {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
}

.hero-bull-divider {
    display: flex;
    align-items: center;
    gap: 14px;
    width: 100%;
    max-width: 440px;
    margin: 4px 0;
}

.hero-bull-line {
    flex: 1;
    height: 1.5px;
    background: linear-gradient(90deg, rgba(56, 189, 248, 0.08), rgba(56, 189, 248, 0.85));
    border-radius: 2px;
}

.hero-bull-line-right {
    background: linear-gradient(90deg, rgba(56, 189, 248, 0.85), rgba(56, 189, 248, 0.08));
}

.hero-bull-emblem {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 6px 18px;
    border-radius: 999px;
    background: radial-gradient(circle at center, rgba(56, 189, 248, 0.2) 0%, rgba(12, 22, 33, 0.9) 100%);
    border: 1px solid rgba(56, 189, 248, 0.45);
    box-shadow: 0 0 24px rgba(0, 240, 255, 0.25), inset 0 1px 0 rgba(255, 255, 255, 0.15);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.hero-bull-emblem:hover {
    transform: scale(1.06);
    box-shadow: 0 0 32px rgba(0, 240, 255, 0.45), inset 0 1px 0 rgba(255, 255, 255, 0.25);
}

.hero-bull-img {
    height: 46px;
    width: auto;
    display: block;
    object-fit: contain;
    filter: invert(1) brightness(1.18) drop-shadow(0 0 8px rgba(0, 240, 255, 0.55));
}
"@

$target2 = "    .hero-content {`r`n        order: 1;"
$rep2 = @"
    .hero-title-with-bull {
        align-items: center;
    }
    .hero-bull-divider {
        margin: 4px auto;
        max-width: 340px;
    }
    .hero-bull-img {
        height: 38px;
    }
    .hero-content {
        order: 1;
"@

$cssNorm = $css.Replace("`r`n", "`n")
$t1Norm = $target1.Replace("`r`n", "`n")
$r1Norm = $rep1.Replace("`r`n", "`n")
$t2Norm = $target2.Replace("`r`n", "`n")
$r2Norm = $rep2.Replace("`r`n", "`n")

if ($cssNorm.Contains($t1Norm) -and $cssNorm.Contains($t2Norm)) {
    $cssNorm = $cssNorm.Replace($t1Norm, $r1Norm).Replace($t2Norm, $r2Norm)
    [System.IO.File]::WriteAllText($cssPath, $cssNorm.Replace("`n", "`r`n"), [System.Text.Encoding]::UTF8)
    Write-Host "Updated styles.css successfully"
} else {
    Write-Host "ERROR: Target not found. t1=$($cssNorm.Contains($t1Norm)), t2=$($cssNorm.Contains($t2Norm))"
}
