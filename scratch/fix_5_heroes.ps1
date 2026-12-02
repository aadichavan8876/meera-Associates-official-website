$configs = @(
    @{
        Html = 'scripts/nayaraenergy/nayaraenergy.html'
        Css  = 'scripts/nayaraenergy/nayaraenergy.css'
        Prefix = 'nayara'
        Breadcrumb = 'Nayara Energy Limited'
        Badge = 'Scrip #10 &bull; Downstream Refining &amp; Fuel Retail'
        Title = 'Nayara Energy Limited (Nayara Energy)'
        Subtitle = 'India&#8217;s second-largest single-site downstream petroleum refining and retail powerhouse (formerly Essar Oil Limited). Operates a world-class 20 MTPA refinery with an exceptional Nelson Complexity Index of 11.8 in Vadinar, Gujarat, supported by a pan-India network of over 6,000 retail fuel stations.'
        EstVal = '1989'
        EstSub = '35+ Yrs Downstream Leadership'
        FvVal = '&#8377;10.00'
        FvSub = 'Per Equity Share (RS.10/-)'
        Isin = 'INE011A01019'
    },
    @{
        Html = 'scripts/oyo/oyo.html'
        Css  = 'scripts/oyo/oyo.css'
        Prefix = 'oyo'
        Breadcrumb = 'Oravel Stays Limited (OYO Rooms)'
        Badge = 'Scrip #11 &bull; Global Travel Tech &amp; Hospitality Platform'
        Title = 'Oravel Stays Limited (OYO Rooms)'
        Subtitle = 'India&#8217;s largest and the world&#8217;s leading travel technology and hospitality franchise platform founded by Ritesh Agarwal. Empowers hundreds of thousands of independent hotel and vacation home entrepreneurs with full-stack proprietary operating software across 35+ global markets.'
        EstVal = '2012'
        EstSub = '12+ Yrs Hospitality Tech'
        FvVal = '&#8377;1.00'
        FvSub = 'Per Equity Share (RS.1/-)'
        Isin = 'INE561T01021'
    },
    @{
        Html = 'scripts/hdfcsecurities/hdfcsecurities.html'
        Css  = 'scripts/hdfcsecurities/hdfcsecurities.css'
        Prefix = 'hdfcsec'
        Breadcrumb = 'HDFC Securities Pvt. Ltd.'
        Badge = 'Scrip #12 &bull; Stock Broking &amp; Wealth Distribution'
        Title = 'HDFC Securities Pvt. Ltd.'
        Subtitle = 'The trusted retail and institutional stock broking subsidiary of India&#8217;s largest private-sector lender, HDFC Bank. Operating since April 2000, serving over 27 lakh discerning investors across 216+ branch networks and cutting-edge digital capital market platforms.'
        EstVal = '2000'
        EstSub = '24+ Yrs Broking Heritage'
        FvVal = '&#8377;10.00'
        FvSub = 'Per Equity Share (RS.10/-)'
        Isin = 'INE700G01014'
    },
    @{
        Html = 'scripts/nerl/nerl.html'
        Css  = 'scripts/nerl/nerl.css'
        Prefix = 'nerl'
        Breadcrumb = 'National E-Repository Limited (NeRL)'
        Badge = 'Scrip #13 &bull; Commodity Repository &amp; Agritech FinTech'
        Title = 'National E-Repository Limited (NeRL)'
        Subtitle = 'India&#8217;s premier electronic negotiable warehouse receipt (eNWR) repository promoted by National Commodity &amp; Derivatives Exchange Limited (NCDEX) and National Bank for Agriculture and Rural Development (NABARD). Regulated by WDRA to digitalize India&#8217;s agricultural commodity pledge financing and electronic warehousing architecture.'
        EstVal = '2017'
        EstSub = 'eNWR Depository Pioneer'
        FvVal = '&#8377;10.00'
        FvSub = 'Per Equity Share (RS.10/-)'
        Isin = 'INE878X01013'
    },
    @{
        Html = 'scripts/motilaloswalhf/motilaloswalhf.html'
        Css  = 'scripts/motilaloswalhf/motilaloswalhf.css'
        Prefix = 'mohf'
        Breadcrumb = 'Motilal Oswal Home Finance Limited'
        Badge = 'Scrip #14 &bull; Housing Finance &amp; Mortgage Lending'
        Title = 'Motilal Oswal Home Finance Ltd. (MOHFL)'
        Subtitle = 'A premier retail housing finance institution registered with the National Housing Bank (NHB) and operating as a core subsidiary of Motilal Oswal Financial Services Limited (MOFSL). Delivering accessible, customer-centric home loans and mortgage credit solutions across 12 states in India.'
        EstVal = '2013'
        EstSub = '11+ Yrs Housing Finance'
        FvVal = '&#8377;10.00'
        FvSub = 'Per Equity Share (RS.10/-)'
        Isin = 'INE658R01011'
    }
)

foreach ($c in $configs) {
    $html = [System.IO.File]::ReadAllText($c.Html, [System.Text.Encoding]::UTF8)
    $p = $c.Prefix

    $pattern = "(?s)<!-- 2\. HIGH-IMPACT HERO COMMAND BAR -->\s*<main class=""$p-page-wrap"">\s*<section class=""$p-hero"">.*?</section>"
    $replacement = @"
<!-- 2. HIGH-IMPACT HERO COMMAND BAR -->
    <section class="$p-hero">
        <div class="$p-hero-container">
            <!-- Breadcrumbs Navigation -->
            <nav class="$p-breadcrumbs" aria-label="Breadcrumb">
                <a href="../../index.html">Home</a>
                <span class="crumb-sep">/</span>
                <a href="../../unlisted-shares.html">Unlisted Shares</a>
                <span class="crumb-sep">/</span>
                <span>$($c.Breadcrumb)</span>
            </nav>

            <!-- Hero Badge -->
            <div class="$p-hero-badge">
                <span class="pulse-dot"></span>
                $($c.Badge)
            </div>

            <!-- Hero Title & Subtitle -->
            <h1 class="$p-hero-title">$($c.Title)</h1>
            <p class="$p-hero-subtitle">
                $($c.Subtitle)
            </p>

            <!-- 3-KPI Metric Strip in Hero -->
            <div class="$p-metrics-strip">
                <div class="$p-metric-card">
                    <span class="$p-metric-label">&#128197; Established</span>
                    <span class="$p-metric-value">$($c.EstVal)</span>
                    <span class="$p-metric-sub">$($c.EstSub)</span>
                </div>

                <div class="$p-metric-card">
                    <span class="$p-metric-label">&#128176; Face Value</span>
                    <span class="$p-metric-value">$($c.FvVal)</span>
                    <span class="$p-metric-sub">$($c.FvSub)</span>
                </div>

                <div class="$p-metric-card" id="copy-isin-btn" title="Click to Copy ISIN" role="button" tabindex="0" style="cursor: pointer;">
                    <span class="$p-metric-label">&#128203; ISIN Depository Code</span>
                    <span class="$p-metric-value" style="font-size: 1.15rem; font-family: monospace; color: #38bdf8;">$($c.Isin)</span>
                    <span class="$p-metric-sub" id="copy-status-text">Demat Off-Market Eligible &bull; Click to Copy</span>
                </div>
            </div>
        </div>
    </section>

    <main class="$p-page-wrap">
"@

    if ($html -match $pattern) {
        $html = [regex]::Replace($html, $pattern, $replacement, 1)
        # Also remove duplicate "<!-- 1. NAVIGATION HEADER -->" comment if present
        $html = $html -replace '(<!-- 1\. NAVIGATION HEADER -->\s*){2}', "<!-- 1. NAVIGATION HEADER -->`r`n    "
        [System.IO.File]::WriteAllText($c.Html, $html, [System.Text.Encoding]::UTF8)
        Write-Host "Updated HTML hero: $($c.Html)"
    } else {
        Write-Host "ERROR: HTML pattern not matched for $($c.Html)"
    }

    # Update CSS padding for fixed navbar clearance & clean page-wrap top padding
    $css = [System.IO.File]::ReadAllText($c.Css, [System.Text.Encoding]::UTF8)
    $css = $css -replace "(?m)(^\.$p-hero\s*\{[^}]*padding:\s*)60px 0 45px;", "`$1calc(var(--nav-height) + 32px) 0 48px;"
    $css = $css -replace "(?m)(^\s*\.$p-hero\s*\{[^}]*padding:\s*)45px 0 30px;", "`$1calc(var(--nav-height) + 20px) 0 34px;"
    $css = $css -replace "(?m)(^\.$p-page-wrap\s*\{[^}]*padding-bottom:\s*70px;)", "`$1`r`n    padding-top: 36px;"
    $css = $css -replace "(?m)(^\.$p-main-grid\s*\{[^}]*margin:\s*)36px auto 0;", "`$10 auto 0;"
    [System.IO.File]::WriteAllText($c.Css, $css, [System.Text.Encoding]::UTF8)
    Write-Host "Updated CSS hero spacing: $($c.Css)"
}
