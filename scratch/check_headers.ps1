$files = Get-ChildItem -Path '.' -Filter '*.html' -Recurse
$missingLinkedIn = @()
$missingHamburger = @()
$missingDropdown = @()

foreach ($f in $files) {
    $text = Get-Content $f.FullName -Raw
    if ($text -match '<header' -or $text -match 'class="navbar"') {
        if ($text -notmatch 'nav-social-linkedin') {
            $missingLinkedIn += $f.FullName
        }
        if ($text -notmatch 'hamburger') {
            $missingHamburger += $f.FullName
        }
        if ($text -notmatch 'dropdown-menu') {
            $missingDropdown += $f.FullName
        }
    }
}

Write-Host "Total checked files:" $files.Count
Write-Host "Missing LinkedIn:" $missingLinkedIn.Count
if ($missingLinkedIn.Count -gt 0) {
    $missingLinkedIn | ForEach-Object { Write-Host " - $_" }
}
Write-Host "Missing Hamburger:" $missingHamburger.Count
if ($missingHamburger.Count -gt 0) {
    $missingHamburger | ForEach-Object { Write-Host " - $_" }
}
Write-Host "Missing Dropdown:" $missingDropdown.Count
if ($missingDropdown.Count -gt 0) {
    $missingDropdown | ForEach-Object { Write-Host " - $_" }
}
