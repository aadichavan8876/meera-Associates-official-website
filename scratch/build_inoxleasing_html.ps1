$canonicalFooter = Get-Content "scratch/canonical_scrip_footer.html" -Raw -Encoding UTF8

$htmlContent = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inox Leasing and Finance Limited (ILFL) - Unlisted Shares &amp; Details | Meera Associates</title>
    <meta name="description" content="Explore Inox Leasing and Finance Limited unlisted shares, master corporate specifications, board of directors, group companies, financial statements, and unclaimed dividend IR records under ISIN INE608E01014 at Meera Associates.">
    <!-- Google Fonts: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../../styles.css">
    <link rel="stylesheet" href="../../chatbot.css">
    <link rel="icon" type="image/png" href="../../assets/meera_associates_logo.png">

    <!-- Dedicated Scoped Styling for Inox Leasing and Finance -->
    <link rel="stylesheet" href="inoxleasing.css">
</head>
<body>
    <!-- Mouse Light Follower -->
    <div id="mouse-light-follower"></div>

    <!-- 1. NAVIGATION HEADER -->
    <header class="navbar" id="main-header">
        <div class="nav-container">
            <a href="../../index.html" class="logo" aria-label="Meera Associates">
                <img src="../../assets/meera_associates_logo.png" alt="Meera Associates" class="site-logo-img">
            </a>
            
            <nav class="nav-menu" id="nav-menu">
                <a href="../../index.html" class="nav-link">Home</a>
                <a href="../../about.html" class="nav-link">About Us</a>
                
                <div class="nav-dropdown">
                    <a href="../../services.html" class="nav-link dropdown-toggle">
                        Services <span class="dropdown-caret">▾</span>
                    </a>
                    <div class="dropdown-menu">
                        <a href="../../services.html#overview" class="dropdown-item">
                            <span class="dropdown-icon">📈</span>
                            <span class="dropdown-title">Buy &amp; Sell Pre-IPO &amp; Unlisted Shares</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="demat-shares">
                            <span class="dropdown-icon">📜</span>
                            <span class="dropdown-title">Dematerialization of Physical Shares</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="iepf-recovery">
                            <span class="dropdown-icon">⚖️</span>
                            <span class="dropdown-title">IEPF Recovery</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="ipo-capital">
                            <span class="dropdown-icon">🔔</span>
                            <span class="dropdown-title">IPO Facilitation &amp; Capital Raising</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="mutual-funds">
                            <span class="dropdown-icon">💼</span>
                            <span class="dropdown-title">Mutual Funds &amp; Wealth Allocation</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="bonds-fixed">
                            <span class="dropdown-icon">🏦</span>
                            <span class="dropdown-title">Bonds &amp; Fixed-Income Securities</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="insurance-solutions">
                            <span class="dropdown-icon">🛡️</span>
                            <span class="dropdown-title">Insurance Solutions</span>
                        </a>
                        <a href="../../services.html#all-services" class="dropdown-item" data-service-key="brokerage-las">
                            <span class="dropdown-icon">💳</span>
                            <span class="dropdown-title">Equity Brokerage &amp; Loan Against Securities</span>
                        </a>
                    </div>
                </div>
                
                <a href="../../unlisted-shares.html" class="nav-link active">Unlisted Shares</a>
                <a href="../../upcoming-ipos.html" class="nav-link">Upcoming IPOs</a>
                
                <div class="nav-dropdown">
                    <a href="../../resources.html" class="nav-link dropdown-toggle">
                        Media <span class="dropdown-caret">▾</span>
                    </a>
                    <div class="dropdown-menu">
                        <a href="../../blogs.html" class="dropdown-item">
                            <span class="dropdown-icon">📰</span>
                            <span class="dropdown-title">Market Insights &amp; Blogs</span>
                        </a>
                        <a href="../../news.html" class="dropdown-item">
                            <span class="dropdown-icon">📢</span>
                            <span class="dropdown-title">Press Releases &amp; News</span>
                        </a>
                        <a href="../../videos.html" class="dropdown-item">
                            <span class="dropdown-icon">🎥</span>
                            <span class="dropdown-title">Videos</span>
                        </a>
                    </div>
                </div>

                <a href="../../contact.html" class="nav-link">Contact Us</a>

                <!-- Social Media Channels in Header -->
                <div class="nav-social-links" aria-label="Social Media Links">
                    <a href="https://www.instagram.com/meeraassociates_mpspl/" target="_blank" rel="noopener noreferrer" class="nav-social-link nav-social-instagram" aria-label="Instagram" title="Follow us on Instagram">
                        <svg width="19" height="19" viewBox="0 0 24 24" fill="currentColor" class="nav-social-svg">
                            <path d="M12 2.163c3.204 0 3.584.012 4.85.07 3.252.148 4.771 1.691 4.919 4.919.058 1.265.069 1.645.069 4.849 0 3.205-.012 3.584-.069 4.849-.149 3.225-1.664 4.771-4.919 4.919-1.266.058-1.644.07-4.85.07-3.204 0-3.584-.012-4.849-.07-3.26-.149-4.771-1.699-4.919-4.92-.058-1.265-.07-1.644-.07-4.849 0-3.204.013-3.583.07-4.849.149-3.227 1.664-4.771 4.919-4.919 1.266-.057 1.645-.069 4.849-.069zm0-2.163c-3.259 0-3.667.014-4.947.072-4.358.2-6.78 2.618-6.98 6.98-.059 1.281-.073 1.689-.073 4.948 0 3.259.014 3.668.072 4.948.2 4.358 2.618 6.78 6.98 6.98 1.281.058 1.689.072 4.948.072 3.259 0 3.668-.014 4.948-.072 4.354-.2 6.782-2.618 6.979-6.98.059-1.28.073-1.689.073-4.948 0-3.259-.014-3.667-.072-4.947-.196-4.354-2.617-6.78-6.979-6.98-1.281-.059-1.69-.073-4.949-.073zm0 5.838c-3.403 0-6.162 2.759-6.162 6.162s2.759 6.163 6.162 6.163 6.162-2.759 6.162-6.163c0-3.403-2.759-6.162-6.162-6.162zm0 10.162c-2.209 0-4-1.79-4-4 0-2.209 1.791-4 4-4s4 1.791 4 4c0 2.21-1.791 4-4 4zm6.406-11.845c-.796 0-1.441.645-1.441 1.44s.645 1.44 1.441 1.44c.795 0 1.439-.645 1.439-1.44s-.644-1.44-1.439-1.44z"/>
                        </svg>
                    </a>
                    <a href="https://www.youtube.com/@MeeraAssociates-j2z" target="_blank" rel="noopener noreferrer" class="nav-social-link nav-social-youtube" aria-label="YouTube" title="Watch our YouTube Channel">
                        <svg width="19" height="19" viewBox="0 0 24 24" fill="currentColor" class="nav-social-svg">
                            <path d="M23.498 6.186a3.016 3.016 0 0 0-2.122-2.136C19.505 3.545 12 3.545 12 3.545s-7.505 0-9.377.505A3.017 3.017 0 0 0 .502 6.186C0 8.07 0 12 0 12s0 3.93.502 5.814a3.016 3.016 0 0 0 2.122 2.136c1.871.505 9.376.505 9.376.505s7.505 0 9.377-.505a3.015 3.015 0 0 0 2.122-2.136C24 15.93 24 12 24 12s0-3.93-.502-5.814zM9.545 15.568V8.432L15.818 12l-6.273 3.568z"/>
                        </svg>
                    </a>
                    <a href="https://www.facebook.com/meeraassociates/" target="_blank" rel="noopener noreferrer" class="nav-social-link nav-social-facebook" aria-label="Facebook" title="Follow us on Facebook">
                        <svg width="19" height="19" viewBox="0 0 24 24" fill="currentColor" class="nav-social-svg">
                            <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
                        </svg>
                    </a>
                </div>
            </nav>

            <div class="nav-actions">
                <button class="hamburger" id="hamburger-btn" aria-label="Toggle Menu">
                    <span></span>
                    <span></span>
                    <span></span>
                </button>
            </div>
        </div>
    </header>

    <!-- Main Content Area -->
    <main class="inoxleasing-page-wrap">
        
        <!-- 2. HIGH-IMPACT COMMAND BAR HERO -->
        <section class="inoxleasing-hero">
            <div class="inoxleasing-hero-container">
                <!-- Breadcrumbs -->
                <nav class="inoxleasing-breadcrumbs" aria-label="Breadcrumb">
                    <a href="../../index.html">Home</a>
                    <span class="crumb-sep">/</span>
                    <a href="../../unlisted-shares.html">Unlisted Shares</a>
                    <span class="crumb-sep">/</span>
                    <span style="color: #ffffff; font-weight: 600;">Inox Leasing and Finance Limited</span>
                </nav>

                <!-- Sector Pill Badge -->
                <div class="inoxleasing-hero-badge">
                    <span class="pulse-dot"></span>
                    💼 Banking, Financial Services &amp; Promoter NBFC
                </div>

                <!-- Main Hero Headline -->
                <h1 class="inoxleasing-hero-title">Inox Leasing and Finance Limited (ILFL)</h1>
                <p class="inoxleasing-hero-subtitle">
                    Core promoter holding company of the multi-billion-dollar INOXGFL Group, engaged in strategic equity investments, corporate financing, commercial asset leasing, and AMFI-registered mutual fund advisory since 1995.
                </p>

                <!-- 4-KPI Metric Strip in Hero -->
                <div class="inoxleasing-metrics-strip">
                    <div class="inoxleasing-metric-card">
                        <span class="inoxleasing-metric-label">&#128197; Established</span>
                        <span class="inoxleasing-metric-value">1995</span>
                        <span class="inoxleasing-metric-sub">25+ Years Financial Legacy</span>
                    </div>

                    <div class="inoxleasing-metric-card">
                        <span class="inoxleasing-metric-label">&#128176; Face Value</span>
                        <span class="inoxleasing-metric-value">₹10.00</span>
                        <span class="inoxleasing-metric-sub">Per Equity Share (Rs. 10/-)</span>
                    </div>

                    <div class="inoxleasing-metric-card">
                        <span class="inoxleasing-metric-label">&#128203; ISIN Depository Code</span>
                        <span class="inoxleasing-metric-value" style="font-size: 1.15rem; font-family: monospace; color: #38bdf8;">INE608E01014</span>
                        <span class="inoxleasing-metric-sub">Demat Off-Market Eligible</span>
                    </div>

                    <div class="inoxleasing-metric-card">
                        <span class="inoxleasing-metric-label">&#127974; Authorised Capital</span>
                        <span class="inoxleasing-metric-value">₹26.00 Cr</span>
                        <span class="inoxleasing-metric-sub">MCA Registered Capital</span>
                    </div>
                </div>
            </div>
        </section>

        <!-- 3. ASYMMETRIC SPLIT-GRID LAYOUT (MAIN 68% + SIDEBAR 32%) -->
        <div class="inoxleasing-main-grid">
            
            <!-- LEFT COLUMN: Main In-Depth Profile & Specifications (68%) -->
            <div class="inoxleasing-content-col">

                <!-- Card 1: Corporate Master Specifications -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">🏛️</span>
                            Corporate Master Specifications
                        </h2>
                        <span class="inoxleasing-card-tag">Official Registration Data</span>
                    </div>

                    <table class="inoxleasing-table" aria-label="Inox Leasing and Finance Limited Corporate Details">
                        <tbody>
                            <tr>
                                <td class="td-label">&#127970; Company Name</td>
                                <td class="td-val">INOX LEASING AND FINANCE LIMITED</td>
                            </tr>
                            <tr>
                                <td class="td-label">&#128188; Nature of Business</td>
                                <td class="td-val">BANKING FINANCIAL SERVICE AND INSURANCE</td>
                            </tr>
                            <tr>
                                <td class="td-label">&#128203; ISIN No</td>
                                <td class="td-val">
                                    <button type="button" class="isin-copy-badge" id="copy-isin-btn" title="Click to copy ISIN">
                                        <span>INE608E01014</span>
                                        <span class="copy-hint" id="copy-status-text">Copy</span>
                                    </button>
                                </td>
                            </tr>
                            <tr>
                                <td class="td-label">&#128176; Face Value</td>
                                <td class="td-val">RS. 10/-</td>
                            </tr>
                            <tr>
                                <td class="td-label">&#128101; Promoters</td>
                                <td class="td-val">MR. DEVENDRA KUMAR JAIN</td>
                            </tr>
                            <tr>
                                <td class="td-label">&#127760; Company Website</td>
                                <td class="td-val">
                                    <a href="https://ilfl.co.in" target="_blank" rel="noopener noreferrer" class="inoxleasing-link-btn">
                                        WWW.ILFL.CO.IN ↗
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td class="td-label">&#128197; Year of Establishment</td>
                                <td class="td-val">1995</td>
                            </tr>
                            <tr>
                                <td class="td-label">&#128205; Registered Address</td>
                                <td class="td-val">INOXGFL GROUP, 612-618, NARAIN MANZIL, 6TH FLOOR, 23, BARAKHAMBA ROAD, NEW DELHI - 110001.</td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <!-- Card 2: Board of Directors & Leadership Roster -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">👥</span>
                            Board of Directors
                        </h2>
                        <span class="inoxleasing-card-tag">Corporate Governance</span>
                    </div>

                    <div class="directors-grid">
                        <!-- Director 1 -->
                        <div class="director-card">
                            <div class="director-check">✓</div>
                            <div class="director-info">
                                <span class="director-name">Mr. Devendra Kumar Jain</span>
                                <span class="director-role">Chairman</span>
                            </div>
                        </div>

                        <!-- Director 2 -->
                        <div class="director-card">
                            <div class="director-check">✓</div>
                            <div class="director-info">
                                <span class="director-name">Mr. Vivek Kumar Jain</span>
                                <span class="director-role">Director</span>
                            </div>
                        </div>

                        <!-- Director 3 -->
                        <div class="director-card">
                            <div class="director-check">✓</div>
                            <div class="director-info">
                                <span class="director-name">Mr. Devansh Jain</span>
                                <span class="director-role">Director</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Card 3: Business Profile & Core Operations -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">📈</span>
                            Business Profile &amp; Operational Overview
                        </h2>
                        <span class="inoxleasing-card-tag">Strategic Holding</span>
                    </div>

                    <div class="inoxleasing-prose">
                        <p>
                            <strong>Inox Leasing and Finance Limited (ILFL)</strong> has been in the finance industry for over 25 years and has established itself as an esteemed, highly respected institutional name within the Indian corporate landscape.
                        </p>
                        <p>
                            The main business of ILFL is to operate as a systemically important core investment and finance company. Currently, the company, being in the specialized investment business, is engaged in deploying capital, financing, and holding pivotal equity stakes across the flagship industrial and clean energy operating entities of the multi-billion-dollar INOXGFL Group.
                        </p>
                        <p>
                            In addition to its investment portfolio, ILFL earns steady commercial rent income through premium office premises given on lease in prime business centers. It commenced distributing mutual fund units in 2004-05 and earns recurring brokerage and advisory income.
                        </p>
                        <p>
                            Moreover, the company is registered with the <strong>Association of Mutual Funds in India (AMFI)</strong> as a certified mutual fund advisor and maintains an authorised capital of <strong>₹26.00 crore</strong> as per Ministry of Corporate Affairs (MCA) records.
                        </p>
                    </div>
                </div>

                <!-- Card 4: Major Group Companies, Other than ILFL -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">🏢</span>
                            Major Group Companies (INOXGFL Conglomerate)
                        </h2>
                        <span class="inoxleasing-card-tag">Consolidated Ecosystem</span>
                    </div>

                    <p style="font-size: 0.92rem; color: #475569; margin-top: -6px; margin-bottom: 16px;">
                        As the supreme holding entity of the INOXGFL Group, ILFL holds strategic direct and indirect interests across premier national and international industrial leaders:
                    </p>

                    <div class="group-companies-grid">
                        <!-- Group Co 1 -->
                        <div class="group-co-card">
                            <span class="group-co-title">Inox Air Products Pvt. Ltd.</span>
                            <span class="group-co-desc">Amongst India's largest industrial gas companies — A 50:50 joint venture with Air Products of the United States, one of the world's largest industrial gas players.</span>
                        </div>

                        <!-- Group Co 2 -->
                        <div class="group-co-card">
                            <span class="group-co-title">Gujarat Fluorochemicals Limited (GFL)</span>
                            <span class="group-co-desc">India's largest fluorochemicals manufacturer and market leader in advanced fluoropolymers, refrigerants, and EV battery chemical technologies.</span>
                        </div>

                        <!-- Group Co 3 -->
                        <div class="group-co-card">
                            <span class="group-co-title">Inox India Limited (INOXCVA)</span>
                            <span class="group-co-desc">India's foremost cryogenic equipment engineering giant, catering to LNG distribution, aerospace, and medical cryogenic storage across 100+ countries.</span>
                        </div>

                        <!-- Group Co 4 -->
                        <div class="group-co-card">
                            <span class="group-co-title">Inox Leisure Limited</span>
                            <span class="group-co-desc">Amongst India's largest, fastest-growing, and most profitable multiplex cinema chains (merged with PVR INOX to form India's entertainment powerhouse).</span>
                        </div>

                        <!-- Group Co 5 -->
                        <div class="group-co-card" style="grid-column: span 2;">
                            <span class="group-co-title">Inox Wind Limited</span>
                            <span class="group-co-desc">Pioneering wind energy solutions provider, delivering turnkey wind power project development, turbine manufacturing, and wind farm management across India.</span>
                        </div>
                    </div>
                </div>

                <!-- Card 5: Financial Performance & Multi-Year Trajectory -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">📊</span>
                            Financial Performance &amp; Track Record
                        </h2>
                        <span class="inoxleasing-card-tag">Audited Financials (₹ Crores)</span>
                    </div>

                    <div class="financials-table-wrap">
                        <table class="financials-table" aria-label="ILFL Financial Trajectory">
                            <thead>
                                <tr>
                                    <th>Financial Metric (₹ Cr)</th>
                                    <th>FY 2021-22</th>
                                    <th>FY 2022-23</th>
                                    <th>FY 2023-24</th>
                                    <th>FY 2024-25</th>
                                    <th>FY 2025-26</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Revenue / Total Income</td>
                                    <td>₹4,606.00</td>
                                    <td>₹6,335.00</td>
                                    <td>₹5,579.00</td>
                                    <td>₹8,031.00</td>
                                    <td>₹9,137.80</td>
                                </tr>
                                <tr>
                                    <td>EBITDA</td>
                                    <td>₹726.00</td>
                                    <td>₹1,588.00</td>
                                    <td>₹1,016.00</td>
                                    <td>₹1,699.00</td>
                                    <td>₹1,841.00</td>
                                </tr>
                                <tr>
                                    <td>Profit Before Tax (PBT)</td>
                                    <td>₹940.00</td>
                                    <td>₹1,087.00</td>
                                    <td>₹559.00</td>
                                    <td>₹1,228.00</td>
                                    <td>₹1,474.00</td>
                                </tr>
                                <tr>
                                    <td>Profit After Tax (PAT)</td>
                                    <td>₹901.00</td>
                                    <td>₹606.00</td>
                                    <td>₹395.00</td>
                                    <td>₹952.00</td>
                                    <td>₹1,029.00</td>
                                </tr>
                                <tr>
                                    <td>Earnings Per Share (EPS)</td>
                                    <td>₹910.10</td>
                                    <td>₹612.12</td>
                                    <td>₹398.99</td>
                                    <td>₹961.62</td>
                                    <td>₹1,039.39</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Interactive Chart Container -->
                    <div class="financial-chart-container" id="inoxleasing-fin-graph-container">
                        <div class="chart-header">
                            <span class="chart-title">Revenue &amp; PAT Trajectory (FY22 – FY26)</span>
                            <span style="font-size: 0.78rem; color: #64748b; font-weight: 600;">Interactive Chart</span>
                        </div>
                        <canvas id="inoxleasing-fin-canvas" height="120"></canvas>
                    </div>
                </div>

                <!-- Card 6: Annual Reports & Investor Relations / Unclaimed Dividend -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">📑</span>
                            Annual Reports &amp; Investor Relations
                        </h2>
                        <span class="inoxleasing-card-tag">Official Disclosures</span>
                    </div>

                    <div class="investor-relations-banner">
                        <div class="ir-banner-header">
                            <span class="ir-badge">🏛️ Regulatory Portal</span>
                            <span style="font-size: 0.8rem; color: #15803d; font-weight: 700;">ilfl.co.in/Investors-Relations</span>
                        </div>
                        <h3 class="ir-banner-title">Inox Leasing and Finance Limited Investor Desk</h3>
                        <p class="ir-banner-desc">
                            Access statutory annual reports, financial balance sheets, share transfer disclosures, and <strong>Unclaimed Dividend</strong> statements directly through the official Inox Leasing and Finance Limited Investor Relations portal.
                        </p>
                        <div class="ir-banner-actions">
                            <a href="https://ilfl.co.in/Investors-Relations" target="_blank" rel="noopener noreferrer" class="ir-btn-primary">
                                View Investor Relations &amp; Unclaimed Dividend ↗
                            </a>
                            <a href="../../services.html#all-services" class="ir-btn-secondary">
                                IEPF &amp; Dividend Claim Assistance
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Card 7: Frequently Asked Questions (FAQ) -->
                <div class="inoxleasing-card">
                    <div class="inoxleasing-card-header">
                        <h2 class="inoxleasing-card-title">
                            <span class="inoxleasing-card-title-icon">❓</span>
                            Frequently Asked Questions
                        </h2>
                        <span class="inoxleasing-card-tag">Investor Insights</span>
                    </div>

                    <div class="faq-list">
                        <div class="faq-item active">
                            <div class="faq-question">
                                <span>What is Inox Leasing and Finance Limited (ILFL) and what role does it play?</span>
                                <span class="faq-arrow">&#9662;</span>
                            </div>
                            <div class="faq-answer">
                                <p>Inox Leasing and Finance Limited (ILFL) is the core promoter holding and investment vehicle of the INOXGFL Group. It holds controlling promoter stakes across Gujarat Fluorochemicals Limited (GFL), Inox Wind Limited, Inox India Limited, and other prominent group operations. Established in 1995, ILFL also derives steady revenues from commercial property leasing and mutual fund distribution.</p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">
                                <span>How can I buy or sell unlisted shares of Inox Leasing and Finance Ltd?</span>
                                <span class="faq-arrow">&#9662;</span>
                            </div>
                            <div class="faq-answer">
                                <p>Meera Associates facilitates seamless two-way transactions in Inox Leasing &amp; Finance Ltd unlisted shares under ISIN <strong>INE608E01014</strong>. Transfers are completed strictly through compliant off-market depository mechanisms (NSDL / CDSL) via Delivery Versus Payment (DVP) with guaranteed same-day settlement.</p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">
                                <span>How do I claim Unclaimed Dividends or recover ILFL shares from IEPF?</span>
                                <span class="faq-arrow">&#9662;</span>
                            </div>
                            <div class="faq-answer">
                                <p>Shareholders holding physical certificates or unclaimed dividends in Inox Leasing and Finance Limited can check their records on the official <a href="https://ilfl.co.in/Investors-Relations" target="_blank" rel="noopener" style="color: #0284c7; font-weight: 700;">ILFL Investor Relations portal</a>. Meera Associates provides end-to-end legal and procedural support for physical share dematerialization, transmission of shares, and filing IEPF-5 recovery claims.</p>
                            </div>
                        </div>

                        <div class="faq-item">
                            <div class="faq-question">
                                <span>What is the Face Value and ISIN for Inox Leasing and Finance Limited?</span>
                                <span class="faq-arrow">&#9662;</span>
                            </div>
                            <div class="faq-answer">
                                <p>The equity shares of Inox Leasing and Finance Limited carry a face value of <strong>₹10.00</strong> per share. The official International Securities Identification Number (ISIN) assigned by depositories is <strong>INE608E01014</strong>.</p>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

            <!-- RIGHT COLUMN: Sticky Executive Sidebar & Trading Desk (32%) -->
            <aside class="inoxleasing-sidebar">
                
                <!-- 1. Brand Identity & Logo Card -->
                <div class="sidebar-brand-card">
                    <div class="sidebar-logo-box">
                        <img src="../../assets/logos/inox-leasing.svg" alt="Inox Leasing and Finance Limited Logo" class="sidebar-logo-img">
                    </div>
                    <h3 class="sidebar-brand-title">Inox Leasing &amp; Finance Ltd</h3>
                    <p class="sidebar-brand-sub">Core Promoter Holding Company</p>
                    <a href="https://ilfl.co.in" target="_blank" rel="noopener noreferrer" class="sidebar-btn-web">
                        Visit Official Website ↗
                    </a>
                </div>

                <!-- 2. Direct Investor Execution Desk -->
                <div class="sidebar-trade-card">
                    <span class="sidebar-trade-tag">● Off-Market Demat Active</span>
                    <h3 class="sidebar-trade-title">Trade Inox Leasing Unlisted Shares</h3>
                    <p class="sidebar-trade-desc">
                        Direct transactions via compliant off-market NSDL / CDSL depository transfer mechanisms. Fast execution backed by 40 years of market integrity.
                    </p>

                    <!-- Direct WhatsApp Button -->
                    <a href="https://wa.me/918983388881?text=Hello%20Meera%20Associates,%20I%20am%20interested%20in%20Inox%20Leasing%20and%20Finance%20Limited%20(ILFL)%20Unlisted%20Shares" target="_blank" rel="noopener noreferrer" class="sidebar-btn-wa">
                        <svg viewBox="0 0 448 512" width="18" height="18" fill="currentColor"><path d="M380.9 97.1C339 55.1 283.2 32 223.9 32c-122.4 0-222 99.6-222 222 0 39.1 10.2 77.3 29.6 111L0 480l117.7-30.9c32.4 17.7 68.9 27 106.1 27h.1c122.3 0 224.1-99.6 224.1-222 0-59.3-25.2-115-67.1-157zm-157 341.6c-33.2 0-65.7-8.9-94-25.7l-6.7-4-69.8 18.3L72 359.2l-4.4-7c-18.5-29.4-28.2-63.3-28.2-98.2 0-101.7 82.8-184.5 184.6-184.5 49.3 0 95.6 19.2 130.4 54.1 34.8 34.9 56.2 81.2 56.1 130.5 0 101.8-84.9 184.6-186.6 184.6zm101.2-138.2c-5.5-2.8-32.8-16.2-37.9-18-5.1-1.9-8.8-2.8-12.5 2.8-3.7 5.6-14.3 18-17.6 21.8-3.2 3.7-6.5 4.2-12 1.4-32.6-16.3-54-29.1-75.5-66-5.7-9.8 5.7-9.1 16.3-30.3 1.8-3.7.9-6.9-.5-9.7-1.4-2.8-12.5-30.1-17.1-41.2-4.5-10.8-9.1-9.3-12.5-9.5-3.2-.2-6.9-.2-10.6-.2-3.7 0-9.7 1.4-14.8 6.9-5.1 5.6-19.4 19-19.4 46.3 0 27.3 19.9 53.7 22.6 57.4 2.8 3.7 39.1 59.7 94.8 83.8 35.2 15.2 49 16.5 66.6 13.9 10.7-1.6 32.8-13.4 37.4-26.4 4.6-13 4.6-24.1 3.2-26.4-1.3-2.5-5-3.9-10.5-6.6z"/></svg>
                        Inquire via WhatsApp
                    </a>

                    <!-- Direct Phone Call Button -->
                    <a href="tel:+918983388881" class="sidebar-btn-call">
                        📞 Call +91 89833 88881
                    </a>

                    <div class="sidebar-trade-footer">
                        <span>🛡️ Verified broker &amp; dealer since 1985</span>
                    </div>
                </div>

                <!-- 3. Governance & Regulatory Highlights Card -->
                <div class="sidebar-credentials-card">
                    <h4 class="sidebar-cred-title">
                        <span>🏛️</span> Governance &amp; Standards
                    </h4>
                    <ul class="sidebar-cred-list">
                        <li>
                            <span class="sidebar-cred-bullet">✓</span>
                            <span>Core Promoter NBFC of INOXGFL Group</span>
                        </li>
                        <li>
                            <span class="sidebar-cred-bullet">✓</span>
                            <span>Direct Demat Transfer (NSDL / CDSL DIS)</span>
                        </li>
                        <li>
                            <span class="sidebar-cred-bullet">✓</span>
                            <span>Audited Financial Filings per MCA</span>
                        </li>
                        <li>
                            <span class="sidebar-cred-bullet">✓</span>
                            <span>Guaranteed Same-Day Payout Settlement</span>
                        </li>
                        <li>
                            <span class="sidebar-cred-bullet">✓</span>
                            <span>IEPF &amp; Unclaimed Dividend Recovery Desk</span>
                        </li>
                    </ul>
                </div>

            </aside>

        </div>
    </main>

$canonicalFooter

    <!-- Financial Charts Dependencies -->
    <script src="../../assets/chart.min.js"></script>
    <script src="../../assets/financial-charts.js"></script>

    <!-- Dedicated Script for Inox Leasing -->
    <script src="inoxleasing.js"></script>

    <!-- Global Interactive Scripts -->
    <script src="../../script.js"></script>
    <script src="../../chatbot-kb.js"></script>
</body>
</html>
"@

$targetDir = "scripts\inoxleasing"
if (-not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir | Out-Null
}

$targetFile = Join-Path $targetDir "inoxleasing.html"
[System.IO.File]::WriteAllText($targetFile, $htmlContent, [System.Text.Encoding]::UTF8)
Write-Host "Created $targetFile successfully!"
