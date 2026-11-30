$cssPath = "styles.css"
$content = [System.IO.File]::ReadAllText($cssPath, [System.Text.Encoding]::UTF8)

# 1. Update company-grid and company-card styles
$pattern1 = '(?s)\.company-grid\s*\{\s*display:\s*grid;\s*grid-template-columns:\s*repeat\(6,\s*1fr\);\s*gap:\s*16px;\s*\}\s*/\*\s*Company Card Styling\s*\*/\s*\.company-card\s*\{.*?min-height:\s*220px;\s*\}'

$replacement1 = @'
.company-grid {
    display: grid;
    grid-template-columns: repeat(7, 1fr);
    gap: 12px;
}

/* Company Card Styling - Compact Size */
.company-card {
    background: #ffffff;
    border: 1px solid var(--border-color);
    border-radius: 10px;
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.04);
    padding: 11px 9px 9px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
    cursor: pointer;
    position: relative;
    overflow: hidden;
    height: 100%;
    min-height: 175px;
}
'@

# 2. Update card-logo-container, logo img, and card body
$pattern2 = '(?s)\.card-logo-container\s*\{\s*height:\s*80px;.*?overflow:\s*hidden;\s*\}\s*\.company-logo-img\s*\{.*?object-fit:\s*contain;\s*transition:\s*transform\s*0\.25s\s*ease;\s*\}'

$replacement2 = @'
.card-logo-container {
    height: 56px;
    background: #ffffff;
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 4px;
    margin-bottom: 5px;
    overflow: hidden;
}

.company-logo-img {
    max-width: 88%;
    max-height: 46px;
    width: auto;
    height: auto;
    object-fit: contain;
    transition: transform 0.25s ease;
}
'@

# 3. Update company-card-name, card-meta-row, card-isin-pill, meta-label, card-actions, btn-card-details
$pattern3 = '(?s)\.company-card-name\s*\{\s*font-size:\s*0\.82rem;.*?min-height:\s*2\.2em;\s*\}\s*\.card-meta-row\s*\{.*?margin-top:\s*8px;\s*\}\s*\.card-isin-pill\s*\{.*?font-family:\s*''JetBrains Mono''.*?\}\s*\.meta-label\s*\{.*?letter-spacing:\s*0\.04em;\s*\}\s*\.card-actions\s*\{.*?padding-top:\s*8px;\s*border-top:\s*1px\s*solid\s*#f1f5f9;\s*\}\s*\.btn-card-details\s*\{.*?letter-spacing:\s*0\.02em;\s*\}'

$replacement3 = @'
.company-card-name {
    font-size: 0.74rem;
    font-weight: 700;
    color: #0f172a;
    line-height: 1.25;
    margin: 0;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
    text-overflow: ellipsis;
    min-height: 2em;
}

.card-meta-row {
    display: flex;
    justify-content: center;
    width: 100%;
    margin-top: 5px;
}

.card-isin-pill {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 4px;
    font-size: 0.63rem;
    padding: 2px 5px;
    border-radius: 4px;
    background: #f8fafc;
    border: 1px solid #e2e8f0;
    color: #334155;
    font-weight: 600;
    width: 100%;
    letter-spacing: 0.02em;
    font-family: 'JetBrains Mono', 'Fira Code', monospace, sans-serif;
}

.meta-label {
    font-size: 0.58rem;
    font-weight: 700;
    color: #64748b;
    text-transform: uppercase;
    letter-spacing: 0.04em;
}

.card-actions {
    display: grid;
    grid-template-columns: 1fr;
    gap: 4px;
    margin-top: auto;
    padding-top: 6px;
    border-top: 1px solid #f1f5f9;
}

.btn-card-details {
    background: #f8fafc;
    border: 1px solid #cbd5e1;
    color: #0f172a;
    padding: 5px 8px;
    border-radius: 5px;
    font-size: 0.68rem;
    font-weight: 700;
    cursor: pointer;
    transition: all 0.2s ease;
    font-family: inherit;
    text-align: center;
    white-space: nowrap;
    width: 100%;
    letter-spacing: 0.02em;
}
'@

# 4. Update responsive breakpoints
$pattern4 = '(?s)@media\s*\(max-width:\s*1100px\)\s*\{\s*\.company-grid\s*\{\s*grid-template-columns:\s*repeat\(4,\s*1fr\);\s*gap:\s*14px;\s*\}'
$replacement4 = @'
@media (max-width: 1100px) {
    .company-grid {
        grid-template-columns: repeat(5, 1fr);
        gap: 10px;
    }
'@

$pattern5 = '(?s)@media\s*\(max-width:\s*820px\)\s*\{\s*\.company-grid\s*\{\s*grid-template-columns:\s*repeat\(3,\s*1fr\);\s*gap:\s*12px;\s*\}'
$replacement5 = @'
@media (max-width: 820px) {
    .company-grid {
        grid-template-columns: repeat(4, 1fr);
        gap: 10px;
    }
'@

$m1 = [regex]::IsMatch($content, $pattern1)
$m2 = [regex]::IsMatch($content, $pattern2)
$m3 = [regex]::IsMatch($content, $pattern3)
$m4 = [regex]::IsMatch($content, $pattern4)
$m5 = [regex]::IsMatch($content, $pattern5)

Write-Host "Matches: p1=$m1, p2=$m2, p3=$m3, p4=$m4, p5=$m5"

if ($m1 -and $m2 -and $m3) {
    $content = [regex]::Replace($content, $pattern1, $replacement1, 1)
    $content = [regex]::Replace($content, $pattern2, $replacement2, 1)
    $content = [regex]::Replace($content, $pattern3, $replacement3, 1)
    if ($m4) { $content = [regex]::Replace($content, $pattern4, $replacement4, 1) }
    if ($m5) { $content = [regex]::Replace($content, $pattern5, $replacement5, 1) }
    [System.IO.File]::WriteAllText($cssPath, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Successfully updated styles.css with more compact card dimensions!"
} else {
    Write-Host "Failed to match one or more patterns"
}
