$scripFile = "scripts\inoxleasing\inoxleasing.html"
$c = Get-Content $scripFile -Raw
$baseDir = "scripts\inoxleasing"

$hrefMatches = [regex]::Matches($c, 'href=["'']([^"'']+)["'']')
$srcMatches = [regex]::Matches($c, 'src=["'']([^"'']+)["'']')

Write-Host "Verifying paths in $scripFile :"

foreach ($m in $hrefMatches) {
    $link = $m.Groups[1].Value
    if ($link -match '^https?://|^tel:|^mailto:|^#') {
        # external
    } else {
        $cleanLink = ($link -split '#')[0]
        if ($cleanLink -ne '') {
            $targetPath = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($baseDir, $cleanLink))
            $exists = Test-Path $targetPath
            if (-not $exists) {
                Write-Host "BROKEN LINK: $link -> $targetPath"
            }
        }
    }
}

foreach ($m in $srcMatches) {
    $src = $m.Groups[1].Value
    $targetPath = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($baseDir, $src))
    $exists = Test-Path $targetPath
    if (-not $exists) {
        Write-Host "BROKEN ASSET: $src -> $targetPath"
    }
}

Write-Host "Link and asset check complete."
