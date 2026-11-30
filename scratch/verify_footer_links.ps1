$scripFile = "scripts\ncdex\ncdex.html"
$c = Get-Content $scripFile -Raw
if ($c -match '(?s)<footer\b[^>]*>(.*?)</footer>') {
    $footer = $matches[1]
    $hrefMatches = [regex]::Matches($footer, 'href=["'']([^"'']+)["'']')
    $srcMatches = [regex]::Matches($footer, 'src=["'']([^"'']+)["'']')
    
    Write-Host "Verifying paths in footer of $scripFile :"
    $baseDir = "scripts\ncdex"
    
    foreach ($m in $hrefMatches) {
        $link = $m.Groups[1].Value
        if ($link -match '^https?://|^tel:|^mailto:|^#') {
            Write-Host "External/Special: $link"
        } else {
            $cleanLink = ($link -split '#')[0]
            if ($cleanLink -eq '') {
                Write-Host "Anchor only: $link"
            } else {
                $targetPath = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($baseDir, $cleanLink))
                $exists = Test-Path $targetPath
                Write-Host "Local Link: $link -> Exists: $exists ($targetPath)"
            }
        }
    }

    foreach ($m in $srcMatches) {
        $src = $m.Groups[1].Value
        $targetPath = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($baseDir, $src))
        $exists = Test-Path $targetPath
        Write-Host "Local Asset: $src -> Exists: $exists ($targetPath)"
    }
}
