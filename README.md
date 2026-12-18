Shams Bank & Co.

Trust • Heritage • Digital

A luxury digital banking portal prototype combining quiet-luxury private banking aesthetics, multilingual voice-and-text AI assistance, 3D tactile card physics, and frontend zero-trust hardening.

Live Demo • Key Features • Design System • Tech Stack • Security & Performance • Deployment

Overview

Shams Bank & Co. is an interactive, end-to-end digital banking frontend prototype inspired by global private banking experiences. Built around a Deep Navy, Champagne Gold, and Warm Ivory visual system, it delivers both a compiled Vite 8 + React 19 + TypeScript production setup and a zero-setup standalone index.html option for instant Cloudflare Pages deployment.

Disclaimer: This is an interactive frontend demo prototype built strictly for portfolio, design, and engineering showcase purposes. Shams Bank & Co. is not a licensed bank. All account balances, identifiers, compliance emblems, and authentication credentials are simulated client-side for demonstration only. Do not enter real banking or personal credentials.

Live Demo & Quick Try

Replace # below with your deployed .pages.dev URL after publishing.
Live Preview: https://shamsbank.shamssre2118.workers.dev

Flow

Demo Credentials

Portal Sign In

Enter any name (e.g., Rahul Sharma) + Password 1234

Passkey Quick Entry

Click Sign in with a Passkey (demo entry)

Security Vault Unlock

Demo MPIN 1234 (5-attempt / 30s lockout simulation)

Whatever name you enter dynamically personalizes the continuous welcome marquee, AI concierge greetings, account summary strip, metallic cards, and logout drawer — and automatically transliterates into the native script when you switch languages.

Key Features

Authentication & Session Security

Animated Liquid-Morph Auth Gate: Canvas-driven navy-and-gold liquid wave transition between Sign in and Create account, fully responsive across desktop and mobile.

Dual Logout Controls: One-click logout from both the sticky frosted Header and the 15-module Hamburger Drawer (plus the mobile floating dock).

Unmounted Vault Lock: Locking the Security Vault completely unmounts sensitive banking views from the DOM until unlocked with the Demo MPIN (1234).

Global Multilingual Engine (24 Languages)

Header Language Switcher (🌐): Instantly switch the portal across 24 world languages including English (Global/India), Hindi, French, Spanish, Arabic, Bengali, German, Italian, Portuguese, Japanese, Korean, Chinese, Russian, Turkish, Urdu, Tamil, Telugu, Marathi, Dutch, Polish, Thai, Vietnamese, and Indonesian.

Automatic Phonetic Name Transliteration: Dynamically converts the logged-in user's name into the selected language's native script (Devanagari, Bengali, Arabic, Urdu, Cyrillic, Katakana, Hangul, Han, Tamil, Telugu, Thai, etc.).

Strict LTR Layout Lock: Preserves the exact dir="ltr" layout geometry and alignment even when right-to-left languages (Arabic, Urdu) are selected.

Shams AI Concierge (Voice + Text)

Timezone & Region Intelligence: Automatically detects the user's browser language and local timezone to deliver a polite, time-aware greeting (Good morning / Good afternoon / Good evening) without region-locked phrases.

Bidirectional Voice & Text: Speak problems using Speech-to-Text microphone input, type queries, or tap quick resolution chips — with Text-to-Speech audio replies (auto-speak toggle + per-message listen/stop control).

Actionable Banking Assistance: Syncs with the website language selector and provides 1-click actions to check balances, open transfers, book a 444-Day FD, compare metallic cards, explore shopping offers, or instantly freeze a card.

15 Unified Banking Modules

Core Banking: Home & Offers, Accounts & Cards, Fund Transfers (IMPS / NEFT / RTGS with ₹2,00,000 minimum validation / UPI), Bills & Recharges (BBPS).

Wealth & Credit: Fixed Deposits (444-Day Special FD — 7.85% p.a. / 8.35% Senior), Loans & EMI Calculator, Direct SIP Investments, 24K Digital Gold Vault, Insurance & Demat.

Global & Insights: Tax & Form 26AS, Forex & Travel, Standing Instructions, Beneficiaries, Statements & Transaction Ledger (with safe CSV export), and Zero-Trust Security Controls.

Offers, Partner Mall & 6-Tier Metallic Card Suite

5-Slide Editorial Hero Carousel: High-priority LCP hero banner (loading="eager" + fetchPriority="high"), swipe/arrow controls, and visibility-aware auto-rotation.

10 Banking Offers & 8-Brand Shopping Lounge: Instant promo code copy and allowlisted HTTPS partner redirects to official stores (Zomato, Emirates, Mahindra XUV700, SafeGold, Apple India, Nykaa, Amazon India, Myntra, AJIO, Flipkart, Tata CLiQ Luxury, Zara India, Fabindia).

Desktop & Mobile Touch 3D Card Tilt: Explore 6 metallic card tiers (RuPay Jan-Sanchay Classic to Sovereign Infinite Metal with 0% Forex) featuring requestAnimationFrame-powered 3D hand-held left-right tilt and light sheen on both mouse hover and mobile touch.

Spotlight Search (⌘K) & Corporate Footer: Instant keyboard command palette, 24×7 Customer Care modal (1800-108-7426 / 1930), and a 4-column corporate footer displaying 8 multi-color regulatory SVG emblems (RBI, DICGC, NPCI • UPI, PCI DSS v4.0, ISO/IEC 27001, SEBI, IRDAI, FIU-IND).

Design System

Token

Value

Usage

Deep Navy

#061326 / #0B1F3A / #122E54

Brand chrome, hero canvas, footer, primary buttons

Champagne Gold

#C59B27 / #E5C86F

Foil accents, active highlights, focus rings, metallic trim

Warm Ivory

#F4F0E6 / #FAF7F0

Background canvas & soft input wells

Display Serif

Playfair Display

Editorial headings & brand wordmark

UI Sans

Plus Jakarta Sans

Interface copy, navigation & controls

Financial Mono

JetBrains Mono (tabular-nums)

Balances, UTRs, masked cards, promo codes

Tech Stack

Core: React 19, TypeScript (Strict Mode), Vite 8 (Rolldown bundler)

Styling: Tailwind CSS v4 (@tailwindcss/vite, Lightning CSS minification)

Icons & Fonts: lucide-react, self-hosted @fontsource webfonts (.woff2)

Browser APIs: Web Speech API (STT/TTS), Web Crypto API (crypto.getRandomValues), Canvas 2D, requestAnimationFrame, sessionStorage, Intl

Hosting: Cloudflare Pages (Edge security headers via public/_headers)

Security & Performance Engineering

Exact Integer-Paise Currency Engine: Branded TypeScript Paise type paired with a decimal string parser (rupeesToPaise) prevents IEEE-754 floating-point rounding drift.

Allowlists & Injection Guards: Strict HTTPS hostname allowlists for images and partner redirects (noopener,noreferrer), hex-color validation, constant-time string comparison, and CSV formula-injection neutralization (CWE-1236).

Zero-Rerender Hot Paths: DOM-ref requestAnimationFrame scroll progress hairline, isolated rotating search hints, React.memo(TiltBankCard) with ref-driven touch/mouse tilt, and visibilitychange-aware background timers.

Compiled Production CSP: The Vite 8 build ships zero runtime Tailwind/font CDNs, disables public source maps (sourcemap: false), caches hashed /assets/* immutably (max-age=31536000, immutable), and enforces strict edge headers (HSTS, X-Frame-Options: DENY, frame-ancestors 'none', COOP, CORP, no-store on HTML).

Accessibility (WCAG 2.2 AA Minded): Modal/drawer scroll locking, role="dialog" / aria-modal, aria-live status updates, explicit input labels, gold :focus-visible rings, and prefers-reduced-motion support.

Production Readiness Note: For live banking with real funds, authentication, WebAuthn challenge verification, rate limiting, ACID double-entry ledger storage, and server-side idempotency must live behind a dedicated Backend / Edge BFF with __Host- HttpOnly; Secure; SameSite=Strict cookies.


