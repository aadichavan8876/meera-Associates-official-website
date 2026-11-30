$canonicalFooter = Get-Content "scratch/canonical_scrip_footer.html" -Raw -Encoding UTF8
$pattern = '(?s)(?:[ \t]*<!--[^\r\n]*footer[^\r\n]*-->\r?\n\s*)?<footer\b[^>]*>.*?</footer>'
$regex = New-Object System.Text.RegularExpressions.Regex($pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)

$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
$updatedCount = 0

foreach ($f in $files) {
    $c = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    if ($regex.IsMatch($c)) {
        $newContent = $regex.Replace($c, $canonicalFooter, 1)
        [System.IO.File]::WriteAllText($f.FullName, $newContent, [System.Text.Encoding]::UTF8)
        $updatedCount++
    } else {
        Write-Host "WARNING: Pattern not matched in $($f.FullName)"
    }
}

Write-Host "Successfully updated $updatedCount / $($files.Count) scrip files."
