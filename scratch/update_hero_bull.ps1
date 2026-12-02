$indexPath = "index.html"
$html = [System.IO.File]::ReadAllText($indexPath, [System.Text.Encoding]::UTF8)

# 1. Replace hero-title using regex to avoid apostrophe/CRLF mismatch
$titlePattern = '<h1 class="hero-title">\s*Own India.s Next Giants\s*<br>\s*<span class="gradient-text">Before the Opening Bell</span>\s*</h1>'
$titleReplacement = @"
<h1 class="hero-title hero-title-with-bull">
                        <span class="hero-title-top">Own India’s Next Giants</span>
                        <span class="hero-bull-divider" aria-hidden="true">
                            <span class="hero-bull-line"></span>
                            <span class="hero-bull-emblem">
                                <img src="assets/bull_transparent.png" alt="Meera Associates Market Bull" class="hero-bull-img">
                            </span>
                            <span class="hero-bull-line hero-bull-line-right"></span>
                        </span>
                        <span class="gradient-text">Before the Opening Bell</span>
                    </h1>
"@

if ($html -match $titlePattern) {
    $html = [regex]::Replace($html, $titlePattern, $titleReplacement, 1)
    Write-Host "Updated hero-title in index.html"
} else {
    Write-Host "ERROR: hero-title pattern not found"
}

# 2. Remove screen-bull-overlay block
$bullOverlayPattern = '(?s)\s*<!-- 7-Second Bull Intro Screen Overlay -->\s*<div class="screen-bull-overlay" id="screen-bull-overlay".*?</div>\s*</div>\s*</div>\s*(?=\s*<div class="screen-header">)'
if ($html -match $bullOverlayPattern) {
    $html = [regex]::Replace($html, $bullOverlayPattern, "`r`n", 1)
    Write-Host "Removed screen-bull-overlay from index.html"
} else {
    Write-Host "ERROR: screen-bull-overlay pattern not found"
}

[System.IO.File]::WriteAllText($indexPath, $html, [System.Text.Encoding]::UTF8)
