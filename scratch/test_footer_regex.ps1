$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
$pattern = '(?s)(?:[ \t]*<!--[^\r\n]*footer[^\r\n]*-->\r?\n\s*)?<footer\b[^>]*>.*?</footer>'
$allMatched = $true

foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw
    $matches = [regex]::Matches($c, $pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    if ($matches.Count -ne 1) {
        Write-Host "File $($f.Name) matched $($matches.Count) times!"
        $allMatched = $false
    }
}

if ($allMatched) {
    Write-Host "Success: All 50 scrip files matched exactly once!"
}
