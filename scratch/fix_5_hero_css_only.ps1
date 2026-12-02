$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$marker = '/* === HERO TYPOGRAPHY & BADGE PARITY === */'

$targets = @(
    @{ Css = 'scripts/nayaraenergy/nayaraenergy.css'; Prefix = 'nayara' },
    @{ Css = 'scripts/oyo/oyo.css'; Prefix = 'oyo' },
    @{ Css = 'scripts/hdfcsecurities/hdfcsecurities.css'; Prefix = 'hdfcsec' },
    @{ Css = 'scripts/nerl/nerl.css'; Prefix = 'nerl' },
    @{ Css = 'scripts/motilaloswalhf/motilaloswalhf.css'; Prefix = 'mohf' }
)

foreach ($t in $targets) {
    $css = [System.IO.File]::ReadAllText($t.Css, [System.Text.Encoding]::UTF8)
    if ($css.Contains($marker)) {
        continue
    }
    $p = $t.Prefix

    $heroBlock = @"

$marker
.${p}-hero {
    padding: calc(var(--nav-height) + 32px) 0 48px !important;
}

@media (max-width: 768px) {
    .${p}-hero {
        padding: calc(var(--nav-height) + 20px) 0 34px !important;
    }
}

.${p}-breadcrumbs .crumb-current {
    color: #ffffff;
    font-weight: 600;
}

.${p}-hero-badge-strip {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
    margin-bottom: 16px;
}

.${p}-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 5px 14px;
    border-radius: 999px;
    font-size: 0.78rem;
    font-weight: 700;
    letter-spacing: 0.5px;
    text-transform: uppercase;
}

.${p}-badge.scrip-number {
    background: rgba(2, 132, 199, 0.28);
    border: 1px solid rgba(56, 189, 248, 0.45);
    color: #7dd3fc;
}

.${p}-badge.sector-pill {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.22);
    color: #e2e8f0;
}

.${p}-hero .isin-copy-badge {
    background: rgba(15, 23, 42, 0.85);
    border: 1px solid rgba(56, 189, 248, 0.4);
    color: #cbd5e1;
    padding: 4px 12px;
    border-radius: 999px;
    font-size: 0.78rem;
}

.${p}-hero .isin-copy-badge .isin-val {
    color: #38bdf8;
    font-weight: 700;
}

.${p}-hero .isin-copy-badge .copy-status {
    font-size: 0.7rem;
    color: #94a3b8;
    margin-left: 2px;
}

.${p}-hero-title-wrap {
    display: flex;
    align-items: center;
    gap: 14px;
    flex-wrap: wrap;
    margin-bottom: 12px;
}

.${p}-company-title {
    font-size: 2.5rem;
    font-weight: 800;
    line-height: 1.2;
    color: #ffffff !important;
    margin: 0;
    letter-spacing: -0.5px;
}

.${p}-scrip-name {
    display: inline-flex;
    align-items: center;
    padding: 5px 14px;
    border-radius: 8px;
    background: rgba(56, 189, 248, 0.16);
    border: 1px solid rgba(56, 189, 248, 0.35);
    color: #38bdf8;
    font-size: 0.92rem;
    font-weight: 800;
}

.${p}-company-desc {
    font-size: 1.08rem;
    color: #cbd5e1 !important;
    max-width: 880px;
    line-height: 1.65;
    margin-bottom: 28px;
}

@media (max-width: 768px) {
    .${p}-company-title {
        font-size: clamp(1.45rem, 5.5vw, 2.1rem);
        line-height: 1.25;
    }
    .${p}-company-desc {
        font-size: 0.92rem;
        line-height: 1.55;
    }
}
"@

    $css = $css.TrimEnd() + "`n" + $heroBlock.Replace("`r`n", "`n") + "`n"
    [System.IO.File]::WriteAllText($t.Css, $css, $utf8NoBom)
    Write-Host "Added CSS-only hero styling to $($t.Css)"
}
