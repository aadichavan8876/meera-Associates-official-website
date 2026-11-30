$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html

foreach ($f in $files) {
    $content = Get-Content $f.FullName -Raw
    if ($content -match '(?s)<footer\b[^>]*>(.*?)</footer>') {
        $footerBody = $matches[1]
        if ($footerBody -match 'modal') {
            Write-Host "Modal found inside footer of $($f.Name)"
        }
    }
}
Write-Host "Check complete."
