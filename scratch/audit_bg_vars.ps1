Write-Host "=== --bg-dark / --bg-surface USAGE IN styles.css ==="
Select-String -Path "styles.css" -Pattern '--bg-dark|--bg-surface' | ForEach-Object { Write-Host "Line $($_.LineNumber): $($_.Line.Trim())" }

Write-Host "`n=== ROOT HTML INLINE BACKGROUND STYLES ==="
Get-ChildItem -Path '.' -Filter '*.html' | ForEach-Object {
    $hits = Select-String -Path $_.FullName -Pattern 'background'
    if ($hits) {
        Write-Host "--- $($_.Name) ---"
        $hits | ForEach-Object { Write-Host "  Line $($_.LineNumber): $($_.Line.Trim())" }
    }
}
