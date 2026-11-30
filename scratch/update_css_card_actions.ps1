$filePath = "styles.css"
$content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

$oldPattern = '(?s)\.card-actions\s*\{\s*display:\s*grid;\s*grid-template-columns:\s*1fr\s+1fr;\s*gap:\s*6px;\s*margin-top:\s*auto;\s*padding-top:\s*8px;\s*border-top:\s*1px\s+solid\s+#f1f5f9;\s*\}\s*\.btn-card-details\s*\{[^}]*\}\s*\.btn-card-details:hover\s*\{[^}]*\}'

$newReplacement = @'
.card-actions {
    display: grid;
    grid-template-columns: 1fr;
    gap: 6px;
    margin-top: auto;
    padding-top: 8px;
    border-top: 1px solid #f1f5f9;
}

.btn-card-details {
    background: #f8fafc;
    border: 1px solid #cbd5e1;
    color: #0f172a;
    padding: 7px 10px;
    border-radius: 6px;
    font-size: 0.74rem;
    font-weight: 700;
    cursor: pointer;
    transition: all 0.2s ease;
    font-family: inherit;
    text-align: center;
    white-space: nowrap;
    width: 100%;
    letter-spacing: 0.02em;
}

.btn-card-details:hover {
    background: #0284c7;
    color: #ffffff;
    border-color: #0284c7;
    box-shadow: 0 4px 12px rgba(2, 132, 199, 0.25);
}
'@

if ([System.Text.RegularExpressions.Regex]::IsMatch($content, $oldPattern)) {
    $updated = [System.Text.RegularExpressions.Regex]::Replace($content, $oldPattern, $newReplacement)
    [System.IO.File]::WriteAllText($filePath, $updated, [System.Text.Encoding]::UTF8)
    Write-Host "Successfully replaced .card-actions and .btn-card-details in styles.css"
} else {
    Write-Host "Pattern did not match in styles.css"
}
