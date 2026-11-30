$files = Get-ChildItem -Path "scripts" -Recurse -Filter *.html
$missingStyles = @()

foreach ($f in $files) {
    $content = Get-Content $f.FullName -Raw
    if ($content -notmatch 'styles\.css') {
        $missingStyles += $f.FullName
    }
}

if ($missingStyles.Count -eq 0) {
    Write-Host "All 50 scrips load styles.css"
} else {
    Write-Host "Missing in: $($missingStyles -join ', ')"
}
