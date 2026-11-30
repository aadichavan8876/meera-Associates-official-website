$stylesPath = "styles.css"
$content = [System.IO.File]::ReadAllText($stylesPath, [System.Text.Encoding]::UTF8)

$target = @'
.hamburger span {
    width: 24px;
    height: 2px;
    background-color: var(--text-main);
    transition: var(--transition-fast);
}
'@

$replacement = @'
.hamburger span {
    width: 24px;
    height: 2px;
    background-color: var(--text-main);
    transition: var(--transition-fast);
}

.hamburger.active span:nth-child(1) {
    transform: translateY(7px) rotate(45deg);
}

.hamburger.active span:nth-child(2) {
    opacity: 0;
}

.hamburger.active span:nth-child(3) {
    transform: translateY(-7px) rotate(-45deg);
}
'@

# Normalize line endings for replacement
$contentNorm = $content.Replace("`r`n", "`n")
$targetNorm = $target.Replace("`r`n", "`n")
$repNorm = $replacement.Replace("`r`n", "`n")

if ($contentNorm.Contains($targetNorm)) {
    $contentNorm = $contentNorm.Replace($targetNorm, $repNorm)
    [System.IO.File]::WriteAllText($stylesPath, $contentNorm.Replace("`n", "`r`n"), [System.Text.Encoding]::UTF8)
    Write-Host "styles.css updated successfully"
} else {
    Write-Host "Target not found in styles.css"
}

# Update script.js
$jsPath = "script.js"
$jsContent = [System.IO.File]::ReadAllText($jsPath, [System.Text.Encoding]::UTF8)

$jsTarget = @'
    if (hamburgerBtn && navMenu) {
        hamburgerBtn.addEventListener('click', () => {
            navMenu.classList.toggle('active');
        });
    }
'@

$jsRep = @'
    if (hamburgerBtn && navMenu) {
        hamburgerBtn.addEventListener('click', () => {
            hamburgerBtn.classList.toggle('active');
            navMenu.classList.toggle('active');
        });
    }
'@

$jsLinkTarget = @'
    navLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            if (!link.classList.contains('dropdown-toggle') || window.innerWidth > 992) {
                if (navMenu) navMenu.classList.remove('active');
                navLinks.forEach(l => l.classList.remove('active'));
                link.classList.add('active');
            }
        });
    });
'@

$jsLinkRep = @'
    navLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            if (!link.classList.contains('dropdown-toggle') || window.innerWidth > 992) {
                if (navMenu) navMenu.classList.remove('active');
                if (hamburgerBtn) hamburgerBtn.classList.remove('active');
                navLinks.forEach(l => l.classList.remove('active'));
                link.classList.add('active');
            }
        });
    });
'@

$jsNorm = $jsContent.Replace("`r`n", "`n")
$jsTargetNorm = $jsTarget.Replace("`r`n", "`n")
$jsRepNorm = $jsRep.Replace("`r`n", "`n")
$jsLinkTargetNorm = $jsLinkTarget.Replace("`r`n", "`n")
$jsLinkRepNorm = $jsLinkRep.Replace("`r`n", "`n")

if ($jsNorm.Contains($jsTargetNorm) -and $jsNorm.Contains($jsLinkTargetNorm)) {
    $jsNorm = $jsNorm.Replace($jsTargetNorm, $jsRepNorm).Replace($jsLinkTargetNorm, $jsLinkRepNorm)
    [System.IO.File]::WriteAllText($jsPath, $jsNorm.Replace("`n", "`r`n"), [System.Text.Encoding]::UTF8)
    Write-Host "script.js updated successfully"
} else {
    Write-Host "JS target not found"
}
