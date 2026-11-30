$css = Get-Content "styles.css" -Raw
$classes = @(
    "footer-disclaimer-card",
    "footer-disclaimer-note",
    "f-disc-badge",
    "footer-contact-list",
    "footer-social-wrap",
    "footer-link-wa"
)

foreach ($c in $classes) {
    if ($css -match [regex]::Escape($c)) {
        Write-Host "Found .$c in styles.css"
    } else {
        Write-Host "MISSING .$c in styles.css"
    }
}
