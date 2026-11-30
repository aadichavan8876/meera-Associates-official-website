/**
 * Inox Leasing and Finance Limited (ILFL) - Dedicated Page Script
 * Meera Associates Official Website
 * ISIN: INE608E01014
 */

document.addEventListener('DOMContentLoaded', () => {
    initIsinCopyFeature();
    initInoxLeasingFinancialChart();
    initFaqAccordion();
});

/**
 * Initializes the Interactive Financial Performance Graph
 * Data source: Audited consolidated financial statements and filings for 2024-25 and 2025-26
 */
function initInoxLeasingFinancialChart() {
    if (window.initFinancialChart) {
        window.initFinancialChart({
            containerId: 'inoxleasing-fin-graph-container',
            canvasId: 'inoxleasing-fin-canvas',
            years: ['2024-25', '2025-26'],
            revenue: [3376.93, 3085.23],
            revenueRawLakhs: ['3,376.93', '3,085.23'],
            ebitda: [1238.98, 1493.96],
            ebitdaRaw: ['1,23,898.45', '1,49,396.11'],
            secondMetricLabel: 'EBITDA',
            secondMetricUnit: '₹ Cr',
            pat: [951.82, 1029.41],
            patRawLakhs: ['95,182.42', '1,02,940.99'],
            eps: [379.5, 413.89],
            revenueLabel: 'Earnings',
            theme: 'standard',
            title: 'Inox Leasing & Finance Limited (ILFL) Financial Trajectory'
        });
    }
}

/**
 * Copies the ISIN code to user clipboard and provides visual feedback
 */
function copyIsinCode(isin = 'INE608E01014') {
    if (navigator.clipboard && window.isSecureContext) {
        navigator.clipboard.writeText(isin)
            .then(showCopiedState)
            .catch(err => {
                console.warn('Clipboard write failed, using fallback:', err);
                fallbackCopyText(isin);
            });
    } else {
        fallbackCopyText(isin);
    }
}

function fallbackCopyText(text) {
    const textArea = document.createElement("textarea");
    textArea.value = text;
    textArea.style.position = "fixed";
    textArea.style.top = "0";
    textArea.style.left = "-999999px";
    textArea.setAttribute('readonly', '');
    document.body.appendChild(textArea);
    textArea.focus();
    textArea.select();
    
    try {
        const successful = document.execCommand('copy');
        if (successful) {
            showCopiedState();
        }
    } catch (err) {
        console.error('Fallback copy error:', err);
    } finally {
        document.body.removeChild(textArea);
    }
}

function showCopiedState() {
    const statusEl = document.getElementById('copy-status-text');
    const badgeBtn = document.getElementById('copy-isin-btn');
    
    if (statusEl) {
        const originalText = statusEl.innerHTML;
        statusEl.innerHTML = '✓ Copied!';
        statusEl.style.color = '#0284c7';
        
        if (badgeBtn) {
            badgeBtn.style.borderColor = '#0284c7';
            badgeBtn.style.backgroundColor = '#f0f9ff';
        }

        setTimeout(() => {
            statusEl.innerHTML = originalText;
            statusEl.style.color = '';
            if (badgeBtn) {
                badgeBtn.style.borderColor = '';
                badgeBtn.style.backgroundColor = '';
            }
        }, 2200);
    }
}

function initIsinCopyFeature() {
    const badgeBtn = document.getElementById('copy-isin-btn');
    if (badgeBtn) {
        badgeBtn.addEventListener('click', () => {
            copyIsinCode('INE608E01014');
        });
    }
}

function initFaqAccordion() {
    const faqQuestions = document.querySelectorAll('.faq-question');
    faqQuestions.forEach(q => {
        q.addEventListener('click', () => {
            const item = q.parentElement;
            const isActive = item.classList.contains('active');
            
            document.querySelectorAll('.faq-item').forEach(el => {
                el.classList.remove('active');
            });
            
            if (!isActive) {
                item.classList.add('active');
            }
        });
    });
}
