$files = @(
    "scripts\anugrahavalve\anugrahavalve.html",
    "scripts\cial\cial.html",
    "scripts\cosmicpv\cosmicpv.html",
    "scripts\ncdex\ncdex.html",
    "scripts\vivritinext\vivritinext.html"
)

foreach ($f in $files) {
    Write-Host "=== $f ==="
    $lines = Get-Content $f
    $footerLineIdx = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match "<footer\b") {
            $footerLineIdx = $i
            break
        }
    }
    if ($footerLineIdx -ge 0) {
        $start = [Math]::Max(0, $footerLineIdx - 5)
        $end = [Math]::Min($lines.Count - 1, $footerLineIdx + 15)
        for ($j = $start; $j -le $end; $j++) {
            Write-Host "$($j+1): $($lines[$j])"
        }
    }
}
