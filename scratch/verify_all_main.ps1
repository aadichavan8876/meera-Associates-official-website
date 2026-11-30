$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
$notMain = @()

foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw
    if ($c -match '((?:<!--[^\n]*-->\s*)?<footer\b[^>]*>[\s\S]*?</footer>)') {
        $before = $c.Substring(0, $c.IndexOf($matches[1]))
        $lastLine = ($before -split "`r?`n" | Where-Object { $_.Trim() -ne "" }) | Select-Object -Last 1
        if ($lastLine -notmatch '</main>') {
            $notMain += "$($f.Name): $lastLine"
        }
    }
}

if ($notMain.Count -eq 0) {
    Write-Host "All 50 scrips have </main> right before footer!"
} else {
    Write-Host "Exceptions:"
    $notMain | ForEach-Object { Write-Host $_ }
}
