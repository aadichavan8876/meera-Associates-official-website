$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
$afterFooter = @()

foreach ($f in $files) {
    $content = Get-Content $f.FullName -Raw
    if ($content -match '(?s)</footer>(.*)') {
        $tail = $matches[1].Trim()
        # grab first 3 non-empty lines
        $lines = ($tail -split "`r?`n" | Where-Object { $_.Trim() -ne "" }) | Select-Object -First 2
        $summary = "$($f.Name): " + ($lines -join " | ")
        $afterFooter += $summary
    } else {
        $afterFooter += "$($f.Name): NO FOOTER FOUND"
    }
}

$afterFooter | Select-Object -First 20 | ForEach-Object { Write-Host $_ }
