$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
$comments = @()

foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw
    if ($c -match '((?:<!--[^\n]*-->\s*)?<footer\b[^>]*>[\s\S]*?</footer>)') {
        # check what line precedes footer
        $before = $c.Substring(0, $c.IndexOf($matches[1]))
        $lastLine = ($before -split "`r?`n" | Where-Object { $_.Trim() -ne "" }) | Select-Object -Last 1
        $comments += "$($f.Name): $lastLine"
    }
}

$comments | Select-Object -First 15 | ForEach-Object { Write-Host $_ }
