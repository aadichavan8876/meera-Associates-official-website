Write-Host "=== LIGHT SECTIONS & BACKGROUNDS IN styles.css ==="
$lines = Get-Content "styles.css"
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '^\.[a-z0-9-]+-(section|card|box|table)\s*\{') {
        $block = ($lines[$i..([Math]::Min($i+12, $lines.Count-1))] -join "`n")
        if ($block -match 'background|border') {
            $selector = $lines[$i].Trim()
            Write-Host ("Line {0}: {1}" -f ($i+1), $selector)
        }
    }
}

Write-Host "`n=== ROOT HTML INLINE STYLES ==="
Get-ChildItem -Path '.' -Filter '*.html' | ForEach-Object {
    $c = Get-Content $_.FullName -Raw
    if ($c -match '<style>') {
        Write-Host "$($_.Name) has inline <style>"
    }
}
