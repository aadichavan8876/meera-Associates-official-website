$files = Get-ChildItem -Path '.' -Filter '*.html'
foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw
    $hasServicesDropdown = $c -match 'Services\s*<span class="dropdown-caret">'
    $hasMediaDropdown = $c -match 'Media\s*<span class="dropdown-caret">'
    Write-Host ("{0,-25} ServicesDropdown={1,-5} MediaDropdown={2,-5}" -f $f.Name, $hasServicesDropdown, $hasMediaDropdown)
}
