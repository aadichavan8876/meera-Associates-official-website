/**
 * MOHAN MEAKIN LIMITED (mohanmeakin) - INTERACTIVE SCRIPT
 * Handles Chart.js financial visualization, FAQ accordion & clipboard ISIN copying.
 */

document.addEventListener('DOMContentLoaded', () => {
    initIsinCopyFeature();
    initMohanMeakinFinancialChart();
    initFaqAccordion();
});

function initIsinCopyFeature() {
    const isinBadges = document.querySelectorAll('.isin-copy-badge');
    if (!isinBadges.length) return;

    isinBadges.forEach(badge => {
        badge.addEventListener('click', (e) => {
            e.preventDefault();
            const isin = badge.getAttribute('data-isin');
            if (isin) copyIsinCode(isin, badge);
        });
    });
}

function copyIsinCode(text, element) {
    if (navigator.clipboard && window.isSecureContext) {
        navigator.clipboard.writeText(text).then(() => {
            showCopiedState(element);
        }).catch(() => {
            fallbackCopyIsin(text, element);
        });
    } else {
        fallbackCopyIsin(text, element);
    }
}

function fallbackCopyIsin(text, element) {
    const textArea = document.createElement('textarea');
    textArea.value = text;
    textArea.style.position = 'fixed';
    textArea.style.left = '-9999px';
    document.body.appendChild(textArea);
    textArea.focus();
    textArea.select();
    try {
        document.execCommand('copy');
        showCopiedState(element);
    } catch (err) {
        console.error('Failed to copy ISIN:', err);
    }
    document.body.removeChild(textArea);
}

function showCopiedState(element) {
    const iconSpan = element.querySelector('.copy-icon');
    const origText = iconSpan ? iconSpan.textContent : '';
    element.classList.add('copied');
    if (iconSpan) iconSpan.textContent = '✓ Copied';

    setTimeout(() => {
        element.classList.remove('copied');
        if (iconSpan) iconSpan.textContent = origText || '📋';
    }, 2000);
}

function initMohanMeakinFinancialChart() {
    if (typeof window.initFinancialChart !== 'function') return;

    window.initFinancialChart({
        containerId: 'mohanmeakin-financial-chart-container',
        canvasId: 'mohanmeakinFinancialChart',
        years: ['2024-25', '2025-26'],
        revenue: [2151.34, 2302.38],
        ebitda: [4.93, 7.08],
        pat: [102.63, 156.75],
        eps: [120.62, 184.23],
        revenueLabel: 'Earnings / Revenue',
        secondMetricLabel: 'EBITDA Margin',
        secondMetricUnit: '%',
        revenueRawLakhs: ['2,15,134.39', '2,30,238.03'],
        ebitdaRaw: ['4.93%', '7.08%'],
        patRawLakhs: ['10,263.06', '15,675.28'],
        title: 'Mohan Meakin Limited Performance Trajectory (FY 2024-25 vs FY 2025-26)'
    });
}

function initFaqAccordion() {
    const faqItems = document.querySelectorAll('.faq-card');
    faqItems.forEach(item => {
        const questionBtn = item.querySelector('.faq-card-question');
        if (!questionBtn) return;

        questionBtn.addEventListener('click', () => {
            const isActive = item.classList.contains('active');
            faqItems.forEach(other => {
                if (other !== item) {
                    other.classList.remove('active');
                    const otherBtn = other.querySelector('.faq-card-question');
                    if (otherBtn) otherBtn.setAttribute('aria-expanded', 'false');
                }
            });

            if (isActive) {
                item.classList.remove('active');
                questionBtn.setAttribute('aria-expanded', 'false');
            } else {
                item.classList.add('active');
                questionBtn.setAttribute('aria-expanded', 'true');
            }
        });
    });
}
