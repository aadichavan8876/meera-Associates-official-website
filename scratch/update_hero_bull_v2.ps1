$indexPath = "index.html"
$html = [System.IO.File]::ReadAllText($indexPath, [System.Text.Encoding]::UTF8)

$oldTitlePattern = '(?s)<h1 class="hero-title hero-title-with-bull">.*?</h1>'
$newTitle = @"
<div class="hero-title-row">
                        <h1 class="hero-title">
                            Own India’s Next Giants <br>
                            <span class="gradient-text">Before the Opening Bell</span>
                        </h1>
                        <div class="hero-title-bull-wrap" aria-hidden="true">
                            <img src="assets/bull_transparent.png" alt="Meera Associates Market Bull" class="hero-bull-img">
                        </div>
                    </div>
"@

if ($html -match $oldTitlePattern) {
    $html = [regex]::Replace($html, $oldTitlePattern, $newTitle, 1)
    [System.IO.File]::WriteAllText($indexPath, $html, [System.Text.Encoding]::UTF8)
    Write-Host "Updated index.html successfully"
} else {
    Write-Host "ERROR: old hero-title-with-bull pattern not found"
}
