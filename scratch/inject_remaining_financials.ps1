$companies = @(
    @{
        id = 'anugrahavalve'
        cardClass = 'anugraha-card'
        target = '<!-- Card 6: Annual Report & Statutory Disclosure -->'
        containerId = 'anugraha-fin-graph-container'
        canvasId = 'anugraha-fin-canvas'
        title = 'Anugraha Valve Castings Multi-Year Financial Performance'
        kpiRev = '₹332.69 Cr'; kpiRevSub = 'FY 2025-26'
        kpiEb = '10.00%'; kpiEbSub = 'EBITDA Margin'
        kpiPat = '₹26.05 Cr'; kpiPatSub = '+34.48% YoY'
        kpiEps = '₹73.87'; kpiEpsSub = 'Per Equity Share'
        ebLabel = 'Operating EBITDA Margin (%)'
        years = @('FY 2023-24', 'FY 2024-25', 'FY 2025-26')
        rev = @('₹375.44', '₹385.75', '₹332.69')
        eb = @('13.00%', '10.00%', '10.00%')
        pat = @('₹20.54', '₹19.37', '₹26.05')
        eps = @('₹58.24', '₹54.93', '₹73.87')
    },
    @{
        id = 'carehealth'
        cardClass = 'care-card'
        target = '<!-- Card 6: Annual Report & Statutory Disclosure -->'
        containerId = 'care-fin-graph-container'
        canvasId = 'care-fin-canvas'
        title = 'Care Health Insurance Multi-Year Financial Performance'
        kpiRev = '₹7,255.94 Cr'; kpiRevSub = '+14.31% YoY'
        kpiEb = '₹17.81 Cr'; kpiEbSub = 'FY 2025-26'
        kpiPat = '₹12.16 Cr'; kpiPatSub = 'After Tax'
        kpiEps = '₹0.12'; kpiEpsSub = 'Per Equity Share'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2023-24', 'FY 2024-25', 'FY 2025-26')
        rev = @('₹5,328.67', '₹6,347.22', '₹7,255.94')
        eb = @('₹410.07', '₹208.20', '₹17.81')
        pat = @('₹304.90', '₹155.18', '₹12.16')
        eps = @('₹3.18', '₹1.60', '₹0.12')
    },
    @{
        id = 'goashipyard'
        cardClass = 'goashipyard-card'
        target = '<!-- Card 7: Annual Report & Statutory Disclosure (Same as Anugraha) -->'
        containerId = 'gsl-fin-graph-container'
        canvasId = 'gsl-fin-canvas'
        title = 'Goa Shipyard Limited Multi-Year Financial Performance'
        kpiRev = '₹3,764.30 Cr'; kpiRevSub = '+32.05% YoY'
        kpiEb = '₹522.40 Cr'; kpiEbSub = '13.88% Gross Margin'
        kpiPat = '₹331.45 Cr'; kpiPatSub = '+14.91% YoY'
        kpiEps = '₹28.47'; kpiEpsSub = 'Per Share'
        ebLabel = 'Gross Margin EBITDA (₹ Cr)'
        years = @('FY 2023-24', 'FY 2024-25', 'FY 2025-26')
        rev = @('₹1,752.56', '₹2,850.60', '₹3,764.30')
        eb = @('₹439.92', '₹460.02', '₹522.40')
        pat = @('₹271.32', '₹288.44', '₹331.45')
        eps = @('₹23.31', '₹24.78', '₹28.47')
    },
    @{
        id = 'greenzoenergy'
        cardClass = 'greenzo-card'
        target = '<!-- Card 6: Annual Report & Statutory Disclosure -->'
        containerId = 'greenzo-fin-graph-container'
        canvasId = 'greenzo-fin-canvas'
        title = 'Greenzo Energy India Multi-Year Financial Performance'
        kpiRev = '₹36.81 Cr'; kpiRevSub = '+130.49% YoY'
        kpiEb = '₹1.36 Cr'; kpiEbSub = 'Operating Scale'
        kpiPat = '₹3.43 Cr'; kpiPatSub = '+148.55% YoY'
        kpiEps = '₹2.79'; kpiEpsSub = 'Per Equity Share'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2023-24', 'FY 2024-25', 'FY 2025-26')
        rev = @('₹14.89', '₹15.97', '₹36.81')
        eb = @('₹1.36', 'Not Disclosed', 'Not Disclosed')
        pat = @('₹2.00', '₹1.38', '₹3.43')
        eps = @('₹1.81', '₹1.18', '₹2.79')
    },
    @{
        id = 'msei'
        cardClass = 'msei-card'
        target = '<!-- Card 6: Annual Report & Financial Results -->'
        containerId = 'msei-fin-graph-container'
        canvasId = 'msei-fin-canvas'
        title = 'Metropolitan Stock Exchange of India (MSEI) Financial Performance'
        kpiRev = '₹3.38 Cr'; kpiRevSub = 'FY 2025-26'
        kpiEb = '-₹25.83 Cr'; kpiEbSub = 'Operating EBITDA'
        kpiPat = '-₹25.83 Cr'; kpiPatSub = 'Loss After Tax'
        kpiEps = '-₹0.02'; kpiEpsSub = 'Per Equity Share'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2023-24', 'FY 2024-25', 'FY 2025-26')
        rev = @('₹7.36', '₹4.31', '₹3.38')
        eb = @('₹47.59', '₹34.85', '-₹25.83')
        pat = @('₹48.75', '₹34.22', '-₹25.83')
        eps = @('₹0.10', '₹0.06', '-₹0.02')
    },
    @{
        id = 'nayaraenergy'
        cardClass = 'nayara-card'
        target = '<!-- Card 7: Annual Report & Statutory Disclosure -->'
        containerId = 'nayara-fin-graph-container'
        canvasId = 'nayara-fin-canvas'
        title = 'Nayara Energy Limited Multi-Year Financial Performance'
        kpiRev = '₹14,921.74 Cr'; kpiRevSub = 'Refinery Scale'
        kpiEb = '₹845.82 Cr'; kpiEbSub = 'Operating EBITDA'
        kpiPat = '₹607.95 Cr'; kpiPatSub = 'Net Profit'
        kpiEps = '₹61.13'; kpiEpsSub = 'Diluted EPS'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2023-24', 'FY 2024-25', 'FY 2025-26')
        rev = @('₹15,509.15', '₹14,921.74', '₹1,451.34')
        eb = @('₹1,642.97', '₹845.82', '₹138.88')
        pat = @('₹1,232.10', '₹607.95', '₹91.01')
        eps = @('₹82.66', '₹40.79', '₹61.13')
    },
    @{
        id = 'pharmed'
        cardClass = 'pharmed-card'
        target = '<!-- Card 7: Annual Report & Statutory Disclosure -->'
        containerId = 'pharmed-fin-graph-container'
        canvasId = 'pharmed-fin-canvas'
        title = 'Pharmed Limited Multi-Year Financial Performance'
        kpiRev = '₹59,522.00 Cr'; kpiRevSub = '+17.73% YoY'
        kpiEb = '₹10,675.00 Cr'; kpiEbSub = '17.93% Margin'
        kpiPat = '₹7,635.00 Cr'; kpiPatSub = 'Net Profit'
        kpiEps = '₹177.29'; kpiEpsSub = 'Per Share'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2024-25', 'FY 2025-26')
        rev = @('₹50,560.00', '₹59,522.00')
        eb = @('₹11,127.00', '₹10,675.00')
        pat = @('₹8,075.00', '₹7,635.00')
        eps = @('₹187.51', '₹177.29')
    },
    @{
        id = 'pxil'
        cardClass = 'pxil-card'
        target = '<!-- Card 6: Annual Report & Statutory Disclosure -->'
        containerId = 'pxil-fin-graph-container'
        canvasId = 'pxil-fin-canvas'
        title = 'Power Exchange India Limited (PXIL) Financial Performance'
        kpiRev = '₹63.22 Cr'; kpiRevSub = '+13.91% YoY'
        kpiEb = '₹33.40 Cr'; kpiEbSub = '52.83% Margin'
        kpiPat = '₹22.10 Cr'; kpiPatSub = '+17.55% YoY'
        kpiEps = '₹3.80'; kpiEpsSub = 'Per Share'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2021-22', 'FY 2022-23', 'FY 2023-24')
        rev = @('₹48.12', '₹55.50', '₹63.22')
        eb = @('₹24.10', '₹28.90', '₹33.40')
        pat = @('₹15.60', '₹18.80', '₹22.10')
        eps = @('₹2.65', '₹3.70', '₹3.80')
    },
    @{
        id = 'ritewater'
        cardClass = 'ritewater-card'
        target = '<!-- Card 6: Annual Report & Statutory Disclosure -->'
        containerId = 'ritewater-fin-graph-container'
        canvasId = 'ritewater-fin-canvas'
        title = 'Rite Water Solutions Multi-Year Financial Performance'
        kpiRev = '₹206.84 Cr'; kpiRevSub = '+70.11% YoY'
        kpiEb = '₹70.87 Cr'; kpiEbSub = '34.26% Margin'
        kpiPat = '₹49.28 Cr'; kpiPatSub = '+96.96% YoY'
        kpiEps = '₹7.43'; kpiEpsSub = 'Per Share'
        ebLabel = 'Operating EBITDA (₹ Cr)'
        years = @('FY 2021-22', 'FY 2022-23', 'FY 2023-24')
        rev = @('₹72.40', '₹121.59', '₹206.84')
        eb = @('₹18.60', '₹35.99', '₹70.87')
        pat = @('₹12.40', '₹25.02', '₹49.28')
        eps = @('₹1.48', '₹2.97', '₹7.43')
    }
)

foreach ($c in $companies) {
    $filePath = "scripts/$($c.id)/$($c.id).html"
    if (-not (Test-Path $filePath)) {
        Write-Warning "File not found: $filePath"
        continue
    }
    $html = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)
    
    if ($html.Contains($c.containerId)) {
        Write-Host "Already has container: $($c.id)"
        continue
    }

    # Build Ths
    $thCols = ($c.years | ForEach-Object { "                                    <th>$_</th>" }) -join "`r`n"
    $tdRev = ($c.rev | ForEach-Object { "                                    <td>$_</td>" }) -join "`r`n"
    $tdEb = ($c.eb | ForEach-Object { "                                    <td>$_</td>" }) -join "`r`n"
    $tdPat = ($c.pat | ForEach-Object { "                                    <td>$_</td>" }) -join "`r`n"
    $tdEps = ($c.eps | ForEach-Object { "                                    <td>$_</td>" }) -join "`r`n"

    $cardHtml = @"

                <!-- Audited Financial Performance & Interactive Trajectory -->
                <div class="$($c.cardClass)" id="$($c.containerId)">
                    <div class="$($c.cardClass)-header">
                        <h2 class="$($c.cardClass)-title">
                            <span class="$($c.cardClass)-title-icon">📊</span>
                            Audited Financial Performance &amp; Trajectory
                        </h2>
                        <span class="$($c.cardClass)-tag">Audited Financials</span>
                    </div>

                    <!-- 4 High-Impact KPI Glance Cards -->
                    <div class="fin-kpi-summary-grid">
                        <div class="fin-kpi-card kpi-revenue">
                            <div class="fin-kpi-header">
                                <span class="fin-kpi-title">Revenue</span>
                                <span class="fin-kpi-badge">Audited</span>
                            </div>
                            <div class="fin-kpi-val">$($c.kpiRev)</div>
                            <div class="fin-kpi-sub">
                                <span class="fin-pill-growth positive">$($c.kpiRevSub)</span>
                            </div>
                        </div>

                        <div class="fin-kpi-card kpi-ebitda">
                            <div class="fin-kpi-header">
                                <span class="fin-kpi-title">EBITDA</span>
                                <span class="fin-kpi-badge">Operating</span>
                            </div>
                            <div class="fin-kpi-val">$($c.kpiEb)</div>
                            <div class="fin-kpi-sub">
                                <span class="fin-pill-growth positive">$($c.kpiEbSub)</span>
                            </div>
                        </div>

                        <div class="fin-kpi-card kpi-pat">
                            <div class="fin-kpi-header">
                                <span class="fin-kpi-title">PAT (Net Profit)</span>
                                <span class="fin-kpi-badge">After Tax</span>
                            </div>
                            <div class="fin-kpi-val">$($c.kpiPat)</div>
                            <div class="fin-kpi-sub">
                                <span class="fin-pill-growth positive">$($c.kpiPatSub)</span>
                            </div>
                        </div>

                        <div class="fin-kpi-card kpi-eps">
                            <div class="fin-kpi-header">
                                <span class="fin-kpi-title">Diluted EPS</span>
                                <span class="fin-kpi-badge">Per Share</span>
                            </div>
                            <div class="fin-kpi-val">$($c.kpiEps)</div>
                            <div class="fin-kpi-sub">
                                <span class="fin-pill-growth positive">$($c.kpiEpsSub)</span>
                            </div>
                        </div>
                    </div>

                    <!-- Audited Financial Statements Table with Alternating Shading -->
                    <div class="financials-table-container">
                        <table class="financials-table" aria-label="$($c.title)">
                            <thead>
                                <tr>
                                    <th>Financial Metric (₹ in Crores)</th>
$thCols
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Revenue from Operations</td>
$tdRev
                                </tr>
                                <tr>
                                    <td>$($c.ebLabel)</td>
$tdEb
                                </tr>
                                <tr>
                                    <td>Profit After Tax (PAT)</td>
$tdPat
                                </tr>
                                <tr>
                                    <td>Diluted EPS (₹ per Share)</td>
$tdEps
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Chart Controls Bar -->
                    <div class="fin-controls-bar">
                        <div class="fin-metric-tabs">
                            <button type="button" class="fin-metric-tab active" data-metric="all">📊 All Metrics</button>
                            <button type="button" class="fin-metric-tab" data-metric="revenue">📈 Revenue</button>
                            <button type="button" class="fin-metric-tab" data-metric="ebitda">⚡ EBITDA</button>
                            <button type="button" class="fin-metric-tab" data-metric="pat">💰 PAT</button>
                            <button type="button" class="fin-metric-tab" data-metric="eps">🎯 EPS</button>
                        </div>
                        <div class="fin-type-toggle">
                            <button type="button" class="fin-type-btn active" data-type="bar" title="Bar Chart View">📊 Bar</button>
                            <button type="button" class="fin-type-btn" data-type="line" title="Line Chart View">📈 Line</button>
                        </div>
                    </div>

                    <!-- Canvas Visualization Area -->
                    <div class="fin-chart-canvas-wrapper" style="margin-bottom: 0;">
                        <canvas id="$($c.canvasId)"></canvas>
                    </div>
                </div>

"@

    if ($html.Contains($c.target)) {
        $html = $html.Replace($c.target, $cardHtml + "`r`n                " + $c.target)
        [System.IO.File]::WriteAllText($filePath, $html, [System.Text.Encoding]::UTF8)
        Write-Host "Updated $($c.id)"
    } else {
        Write-Warning "Target not found in $($c.id): $($c.target)"
    }
}
