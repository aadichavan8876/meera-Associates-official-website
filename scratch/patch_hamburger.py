with open('styles.css', 'r', encoding='utf-8') as f:
    content = f.read()

target = """.hamburger span {
    width: 24px;
    height: 2px;
    background-color: var(--text-main);
    transition: var(--transition-fast);
}"""

replacement = """.hamburger span {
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
}"""

if target in content:
    content = content.replace(target, replacement, 1)
    with open('styles.css', 'w', encoding='utf-8') as f:
        f.write(content)
    print("styles.css updated successfully")
else:
    print("Target not found in styles.css")

# Also update script.js
with open('script.js', 'r', encoding='utf-8') as f:
    js_content = f.read()

js_target = """    if (hamburgerBtn && navMenu) {
        hamburgerBtn.addEventListener('click', () => {
            navMenu.classList.toggle('active');
        });
    }"""

js_rep = """    if (hamburgerBtn && navMenu) {
        hamburgerBtn.addEventListener('click', () => {
            hamburgerBtn.classList.toggle('active');
            navMenu.classList.toggle('active');
        });
    }"""

# and navLinks click to also remove 'active' from hamburgerBtn
js_link_target = """    navLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            if (!link.classList.contains('dropdown-toggle') || window.innerWidth > 992) {
                if (navMenu) navMenu.classList.remove('active');
                navLinks.forEach(l => l.classList.remove('active'));
                link.classList.add('active');
            }
        });
    });"""

js_link_rep = """    navLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            if (!link.classList.contains('dropdown-toggle') || window.innerWidth > 992) {
                if (navMenu) navMenu.classList.remove('active');
                if (hamburgerBtn) hamburgerBtn.classList.remove('active');
                navLinks.forEach(l => l.classList.remove('active'));
                link.classList.add('active');
            }
        });
    });"""

if js_target in js_content and js_link_target in js_content:
    js_content = js_content.replace(js_target, js_rep, 1).replace(js_link_target, js_link_rep, 1)
    with open('script.js', 'w', encoding='utf-8') as f:
        f.write(js_content)
    print("script.js updated successfully")
else:
    print("JS Target not found")
