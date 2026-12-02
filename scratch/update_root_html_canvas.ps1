$rootHtmls = Get-ChildItem -Path '.' -Filter '*.html'
foreach ($f in $rootHtmls) {
    $text = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    $orig = $text

    # 1. Update hero-curve-divider SVG fill to #cbd5e1 so dark hero curves seamlessly into the slate canvas
    $curvePattern = '(?s)(<div class="hero-curve-divider"[^>]*>.*?<path[^>]*\bfill=")(#ffffff|#f8fafc)(")'
    if ($text -match $curvePattern) {
        $text = [regex]::Replace($text, $curvePattern, '$1#cbd5e1$3')
    }

    # 2. Ensure blogs.html, news.html, videos.html listing section uses class="resources-listing-section"
    if ($f.Name -in @('blogs.html', 'news.html', 'videos.html')) {
        $secTarget = '<section style="padding: 60px 0 110px 0; background-color: var(--bg-surface);">'
        $secRep    = '<section class="resources-listing-section" style="padding: 60px 0 110px 0;">'
        if ($text.Contains($secTarget)) {
            $text = $text.Replace($secTarget, $secRep)
        }
    }

    # 3. Ensure services.html contact-banner-box inherits the signature block styling without inline border/background overrides
    if ($f.Name -eq 'services.html') {
        $bannerTarget = 'style="display: flex; justify-content: center; align-items: center; gap: 30px; background: var(--bg-card); border: 1.5px solid var(--border-color); border-radius: 12px; padding: 24px 36px; max-width: 900px; margin: 0 auto 36px auto; flex-wrap: wrap; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);"'
        $bannerRep    = 'style="display: flex; justify-content: center; align-items: center; gap: 30px; border-radius: 14px; padding: 24px 36px; max-width: 900px; margin: 0 auto 36px auto; flex-wrap: wrap;"'
        if ($text.Contains($bannerTarget)) {
            $text = $text.Replace($bannerTarget, $bannerRep)
        }
    }

    if ($text -ne $orig) {
        [System.IO.File]::WriteAllText($f.FullName, $text, [System.Text.Encoding]::UTF8)
        Write-Host "Updated root HTML: $($f.Name)"
    }
}
