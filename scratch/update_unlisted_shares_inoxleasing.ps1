$jsPath = "unlisted-shares.js"
$c = [System.IO.File]::ReadAllText($jsPath, [System.Text.Encoding]::UTF8)

# 1. Update company entry
$oldEntry = @'
        {
            id: 'inox-leasing',
            seqNo: 25,
            name: 'Inox Leasing & Finance Ltd',
            shortName: 'Inox Leasing',
            isin: 'INE608E01014',
            category: 'Financial Services',
            industry: 'Investment Holding & Financial Operations',
            logo: 'assets/logos/inox-leasing.svg',
            about: 'Meera Associates is a trusted broker and dealer of Inox Leasing & Finance Ltd Unlisted Shares. Official Scrip #25 in the Official Directory with ISIN INE608E01014. Trades facilitated via compliant off-market depository transfer.',
            highlights: ['ISIN: INE608E01014', 'Official Scrip: #25', 'Sector: Financial Services'],
            overview: 'Institutional allocation and private equity facilitation for Inox Leasing & Finance Ltd, operating in the Investment Holding & Financial Operations sector. All trades subject to confirmation.'
        },
'@

$newEntry = @'
        {
            id: 'inox-leasing',
            seqNo: 25,
            name: 'Inox Leasing and Finance Limited (ILFL)',
            shortName: 'Inox Leasing (ILFL)',
            isin: 'INE608E01014',
            category: 'Financial Services',
            industry: 'Banking, Financial Services & Insurance (NBFC)',
            logo: 'assets/logos/inox-leasing.svg',
            about: 'Meera Associates is a trusted broker and dealer of Inox Leasing and Finance Limited (ILFL) Unlisted Shares. Core promoter holding entity of the INOXGFL Group with ISIN INE608E01014. Off-market Demat transfers facilitated with same-day settlement.',
            highlights: ['ISIN: INE608E01014', 'Sector: Financial Services & NBFC', 'Core Promoter of INOXGFL', 'Face Value: Rs. 10/-', 'AMFI Registered Advisor'],
            overview: 'Core promoter holding company of the multi-billion-dollar INOXGFL Group, holding major stakes across Gujarat Fluorochemicals, Inox Wind, and Inox India, along with prime commercial office leasing and mutual fund distribution.'
        },
'@

# 2. Add to companyScriptPages
$oldMapping = "'inox-neo': 'scripts/inoxneo/inoxneo.html',"
$newMapping = @"
'inox-neo': 'scripts/inoxneo/inoxneo.html',
        'inox-leasing': 'scripts/inoxleasing/inoxleasing.html',
        'inox-leasing-finance': 'scripts/inoxleasing/inoxleasing.html',
        'inoxleasing': 'scripts/inoxleasing/inoxleasing.html',
        'ilfl': 'scripts/inoxleasing/inoxleasing.html',
"@

if ($c.Contains("'inox-leasing'")) {
    $c = $c.Replace($oldEntry, $newEntry)
    $c = $c.Replace($oldMapping, $newMapping)
    [System.IO.File]::WriteAllText($jsPath, $c, [System.Text.Encoding]::UTF8)
    Write-Host "Successfully updated unlisted-shares.js with inoxleasing mapping!"
} else {
    Write-Host "inox-leasing not found in unlisted-shares.js"
}
