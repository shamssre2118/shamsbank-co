#!/usr/bin/env bash

==============================================================================

Shams Bank & Co. — One-Click GitHub Repository Generator

Creates the complete Vite 8 + React 19 + TypeScript folder structure (11 files)

HOW TO USE (100% Browser — No Local PC Install Needed):

1. On GitHub.com repo -> "Add file" -> "Create new file"

Name: setup-shams-bank.sh -> Paste this entire file -> "Commit changes"

2. Click green "Code" button -> "Codespaces" -> "Create codespace on main"

3. In the Codespaces terminal at bottom, run:

bash setup-shams-bank.sh

4. To commit & push all 11 generated files cleanly to GitHub, run:

rm -f setup-shams-bank.sh && git add . && git commit -m "Initial commit: Shams Bank & Co. Vite 8 + React 19 portal" && git push

(Also works identically inside Mac/Linux Terminal or Windows Git Bash.)

==============================================================================

set -euo pipefail

echo "Creating Shams Bank & Co. folder structure..."
mkdir -p public src

Helper token so README.md contains genuine triple-backtick code fences

FENCE="$(printf '\140\140\140')"

------------------------------------------------------------------------------

1. .gitignore

------------------------------------------------------------------------------

echo "  [1/11] Writing .gitignore"
cat << 'SHAMS_EOF' > .gitignore
node_modules
dist
dist-ssr
.local
.env
.env.
.DS_Store
Thumbs.db
SHAMS_EOF

------------------------------------------------------------------------------

2. .node-version (Required by Cloudflare Pages v3 for Vite 8)

------------------------------------------------------------------------------

echo "  [2/11] Writing .node-version"
cat << 'SHAMS_EOF' > .node-version
22.12.0
SHAMS_EOF

------------------------------------------------------------------------------

3. package.json

------------------------------------------------------------------------------

echo "  [3/11] Writing package.json"
cat << 'SHAMS_EOF' > package.json
{
"name": "shams-bank-portal",
"private": true,
"version": "1.0.0",
"type": "module",
"engines": {
"node": ">=20.19.0"
},
"scripts": {
"dev": "vite",
"typecheck": "tsc --noEmit",
"build": "tsc --noEmit && vite build",
"preview": "vite preview --port 4173 --strictPort",
"audit": "npm audit --omit=dev",
"deploy:cf": "npm run build && npx wrangler pages deploy dist --project-name=shams-bank-portal"
},
"dependencies": {
"@fontsource/jetbrains-mono": "^5.1.0",
"@fontsource/playfair-display": "^5.1.0",
"@fontsource/plus-jakarta-sans": "^5.1.0",
"lucide-react": "^1.0.0",
"react": "^19.0.0",
"react-dom": "^19.0.0"
},
"devDependencies": {
"@tailwindcss/vite": "^4.2.2",
"@types/react": "^19.0.0",
"@types/react-dom": "^19.0.0",
"@vitejs/plugin-react": "^6.0.0",
"tailwindcss": "^4.2.2",
"typescript": "^5.7.0",
"vite": "^8.0.0"
}
}
SHAMS_EOF

------------------------------------------------------------------------------

4. vite.config.ts

------------------------------------------------------------------------------

echo "  [4/11] Writing vite.config.ts"
cat << 'SHAMS_EOF' > vite.config.ts
/

Shams Bank & Co. — Production Vite 8 Configuration (Cloudflare Pages Target)

Uses @vitejs/plugin-react v6 (Oxc-based React transform, Vite 8 compatible).

Uses @tailwindcss/vite v4.2.2+ (compiles utility CSS at build time; zero Play CDN).

Disables public source maps in production to avoid exposing original TypeScript source.

Uses default Vite 8 (Rolldown) code splitting (no deprecated rollupOptions / object manualChunks).
*/
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
base: '/',
plugins: [react(), tailwindcss()],
build: {
outDir: 'dist',
emptyOutDir: true,
target: 'es2022',
sourcemap: false,
cssMinify: 'lightningcss',
assetsInlineLimit: 4096,
},
preview: {
port: 4173,
strictPort: true,
},
});
SHAMS_EOF

------------------------------------------------------------------------------

5. tsconfig.json

------------------------------------------------------------------------------

echo "  [5/11] Writing tsconfig.json"
cat << 'SHAMS_EOF' > tsconfig.json
{
"compilerOptions": {
"target": "ES2022",
"lib": ["ES2022", "DOM", "DOM.Iterable"],
"module": "ESNext",
"moduleResolution": "bundler",
"jsx": "react-jsx",
"strict": true,
"noFallthroughCasesInSwitch": true,
"noEmit": true,
"isolatedModules": true,
"verbatimModuleSyntax": true,
"skipLibCheck": true,
"resolveJsonModule": true,
"types": ["vite/client"]
},
"include": ["src"]
}
SHAMS_EOF

------------------------------------------------------------------------------

6. index.html (Clean Vite Entry — Zero External Runtime CDNs)

------------------------------------------------------------------------------

echo "  [6/11] Writing index.html"
cat << 'SHAMS_EOF' > index.html

------------------------------------------------------------------------------

7. public/_headers (Strict CSP + Immutable Asset Cache + AI Mic Enabled)

------------------------------------------------------------------------------

echo "  [7/11] Writing public/_headers"
cat << 'SHAMS_EOF' > public/_headers
/*
Strict-Transport-Security: max-age=63072000; includeSubDomains; preload
X-Frame-Options: DENY
X-Content-Type-Options: nosniff
Referrer-Policy: strict-origin-when-cross-origin
Permissions-Policy: camera=(), microphone=(self), geolocation=(), payment=(), usb=(), interest-cohort=()
Cross-Origin-Opener-Policy: same-origin
Cross-Origin-Resource-Policy: same-origin
Cache-Control: no-store, no-cache, must-revalidate, private
Pragma: no-cache
X-Robots-Tag: noindex, nofollow
Content-Security-Policy: default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'; font-src 'self' data:; img-src 'self' https://images.unsplash.com data: blob:; connect-src 'self'; object-src 'none'; base-uri 'self'; form-action 'self'; frame-ancestors 'none'; upgrade-insecure-requests;

/assets/*
Cache-Control: public, max-age=31536000, immutable
SHAMS_EOF

------------------------------------------------------------------------------

8. src/main.tsx (Self-Hosted @fontsource Webfonts + React 19 Mount)

------------------------------------------------------------------------------

echo "  [8/11] Writing src/main.tsx"
cat << 'SHAMS_EOF' > src/main.tsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';

import '@fontsource/playfair-display/600.css';
import '@fontsource/playfair-display/700.css';
import '@fontsource/playfair-display/800.css';
import '@fontsource/plus-jakarta-sans/400.css';
import '@fontsource/plus-jakarta-sans/500.css';
import '@fontsource/plus-jakarta-sans/600.css';
import '@fontsource/plus-jakarta-sans/700.css';
import '@fontsource/plus-jakarta-sans/800.css';
import '@fontsource/jetbrains-mono/500.css';
import '@fontsource/jetbrains-mono/700.css';

import './index.css';
import App from './App';

const rootEl = document.getElementById('root');
if (!rootEl) {
throw new Error('Root mount element #root not found.');
}

createRoot(rootEl).render(



);
SHAMS_EOF

------------------------------------------------------------------------------

9. src/index.css (Compiled Tailwind v4 + Elite Theme & Keyframes)

------------------------------------------------------------------------------

echo "  [9/11] Writing src/index.css"
cat << 'SHAMS_EOF' > src/index.css
@import "tailwindcss";

@theme {
--font-sans: "Plus Jakarta Sans", -apple-system, BlinkMacSystemFont, sans-serif;
--font-serif: "Playfair Display", Georgia, serif;
--font-mono: "JetBrains Mono", ui-monospace, SFMono-Regular, monospace;
}

html,
body {
overflow-x: clip;
margin: 0;
padding: 0;
}

.shams-elite-root {
font-family: var(--font-sans);
background-color: #f4f0e6;
background-image:
url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.85' numOctaves='3' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.024'/%3E%3C/svg%3E"),
radial-gradient(circle at 12% 0%, #faf7f0 0%, #f4f0e6 52%, #efece2 100%);
}

.shams-elite-root .font-serif {
font-family: var(--font-serif);
letter-spacing: -0.015em;
}

.shams-elite-root .font-mono {
font-family: var(--font-mono);
}

.elite-card {
background: #ffffff;
border: 1px solid rgba(11, 31, 58, 0.08);
box-shadow:
0 1px 2px rgba(6, 19, 38, 0.04),
0 12px 32px -10px rgba(6, 19, 38, 0.07),
inset 0 1px 0 rgba(255, 255, 255, 0.9);
}

.elite-card-hover:hover {
border-color: rgba(197, 155, 39, 0.55);
box-shadow:
0 4px 10px rgba(6, 19, 38, 0.05),
0 20px 42px -14px rgba(11, 31, 58, 0.14);
transform: translateY(-2px);
}

.elite-gold-btn {
background: linear-gradient(135deg, #b98d1f 0%, #e5c86f 52%, #c59b27 100%);
box-shadow:
0 4px 14px -3px rgba(185, 141, 31, 0.45),
inset 0 1px 0 rgba(255, 255, 255, 0.55);
}

.elite-gold-btn:hover {
filter: brightness(1.04);
box-shadow:
0 6px 20px -3px rgba(185, 141, 31, 0.58),
inset 0 1px 0 rgba(255, 255, 255, 0.65);
}

.elite-metal-grain {
background-image: repeating-linear-gradient(
115deg,
rgba(255, 255, 255, 0.03) 0px,
rgba(255, 255, 255, 0.03) 1px,
transparent 1px,
transparent 4px
);
}

.elite-search-well {
box-shadow:
inset 0 1px 2px rgba(6, 19, 38, 0.07),
0 1px 0 rgba(255, 255, 255, 0.85);
}

.no-scrollbar::-webkit-scrollbar {
display: none;
}

.no-scrollbar {
-ms-overflow-style: none;
scrollbar-width: none;
}

.elite-focus:focus-visible {
outline: none;
box-shadow: 0 0 0 2px #ffffff, 0 0 0 4px #c59b27;
}

.greeting-mask {
overflow: hidden;
-webkit-mask-image: linear-gradient(90deg, transparent 0%, #000 6%, #000 94%, transparent 100%);
mask-image: linear-gradient(90deg, transparent 0%, #000 6%, #000 94%, transparent 100%);
}

@keyframes shamsKenBurns {
0% { transform: scale(1); }
100% { transform: scale(1.06); }
}

@keyframes shamsProgressFill {
0% { width: 0%; }
100% { width: 100%; }
}

@keyframes shamsModalIn {
0% { opacity: 0; transform: scale(0.96) translateY(6px); }
100% { opacity: 1; transform: scale(1) translateY(0); }
}

@keyframes shamsGreetingRtl {
0% { transform: translateX(100%); }
100% { transform: translateX(-100%); }
}

@media (prefers-reduced-motion: no-preference) {
.animate-ken-burns { animation: shamsKenBurns 6.5s ease-out forwards; }
.animate-slide-progress { animation: shamsProgressFill 5s linear forwards; }
.animate-modal-in { animation: shamsModalIn 200ms cubic-bezier(0.16, 1, 0.3, 1) forwards; }
.animate-greeting-rtl {
display: inline-block;
white-space: nowrap;
animation: shamsGreetingRtl 12s linear infinite;
}
.greeting-mask:hover .animate-greeting-rtl {
animation-play-state: paused;
}
}
SHAMS_EOF

------------------------------------------------------------------------------

10. README.md (Clean GitHub Repository Homepage — Sidebar TIP Removed)

------------------------------------------------------------------------------

echo "  [10/11] Writing README.md"
cat << 'SHAMS_EOF' | sed "s/@@FENCE@@/${FENCE}/g" > README.md

Shams Bank & Co.

Trust • Heritage • Digital

A luxury digital banking portal prototype combining quiet-luxury private banking aesthetics, multilingual voice-and-text AI assistance, 3D tactile card physics, and frontend zero-trust hardening.

Live Demo • Key Features • Design System • Tech Stack • Security & Performance • Deployment

Overview

Shams Bank & Co. is an interactive, end-to-end digital banking frontend prototype inspired by global private banking experiences. Built around a Deep Navy, Champagne Gold, and Warm Ivory visual system, it delivers a compiled Vite 8 + React 19 + TypeScript production setup ready for Cloudflare Pages deployment.

Disclaimer: This is an interactive frontend demo prototype built strictly for portfolio, design, and engineering showcase purposes. Shams Bank & Co. is not a licensed bank. All account balances, identifiers, compliance emblems, and authentication credentials are simulated client-side for demonstration only. Do not enter real banking or personal credentials.

Live Demo & Quick Try

Replace # below with your deployed .pages.dev URL after publishing.
Live Preview: https://your-project-name.pages.dev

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

Compiled Production CSP: The Vite 8 build ships zero runtime Tailwind/font CDNs, disables public source maps (sourcemap: false), caches hashed /assets/* immutably (max-age=31536000, immutable), and enforces strict edge headers (HSTS, X-Frame-Options: DENY, frame-ancestors 'none', COOP, CORP, no-store on HTML, microphone=(self) for Voice AI).

Accessibility (WCAG 2.2 AA Minded): Modal/drawer scroll locking, role="dialog" / aria-modal, aria-live status updates, explicit input labels, gold :focus-visible rings, and prefers-reduced-motion support.

Production Readiness Note: For live banking with real funds, authentication, WebAuthn challenge verification, rate limiting, ACID double-entry ledger storage, and server-side idempotency must live behind a dedicated Backend / Edge BFF with __Host- HttpOnly; Secure; SameSite=Strict cookies.

Local Development

Prerequisites: Node.js 20.19+ or 22.12+ (.node-version pinned to 22.12.0).

@@FENCE@@bash

1. Clone the repository

git clone https://github.com/YOUR_USERNAME/shams-bank-portal.git
cd shams-bank-portal

2. Install dependencies

npm install

3. Start local dev server

npm run dev

4. Run strict TypeScript check & Vite 8 production build

npm run build

5. Preview the compiled production bundle locally (http://localhost:4173)

npm run preview
@@FENCE@@

Deployment (Cloudflare Pages)

Push this repository to GitHub.

In Cloudflare Dashboard → Workers & Pages → Create application → Connect to Git.

Configure build settings:

Framework preset: React (Vite)

Build command: npm run build

Output directory: dist

Environment variable: NODE_VERSION = 22.12.0

Click Save and Deploy.

Project Structure (Vite 8 Production Layout)

@@FENCE@@text
shams-bank-portal/
├── .gitignore             # Ignores node_modules, dist, env & OS files
├── .node-version          # Pins Node 22.12.0 for Cloudflare Pages v3
├── README.md              # Repository documentation
├── index.html             # Clean Vite HTML entry (zero external runtime CDNs)
├── package.json           # React 19, Vite 8, Tailwind v4, @fontsource deps
├── tsconfig.json          # Strict TypeScript compiler options
├── vite.config.ts         # Production build & Lightning CSS config
├── public/
│   └── _headers           # Edge CSP, HSTS, anti-clickjacking, AI mic & asset cache
└── src/
├── main.tsx           # Self-hosted font imports & React 19 mount
├── index.css          # Compiled Tailwind v4 theme & animations
└── App.tsx            # Complete 15-module banking portal + AI Concierge
@@FENCE@@

Roadmap (Future Backend Integration)

[ ] Edge BFF with OAuth 2.0 + PKCE and real FIDO2/WebAuthn passkey verification

[ ] Transactional double-entry PostgreSQL ledger with UUIDv7 server idempotency

[ ] Step-up 2FA (RBI AFA / SCA) across high-value transfers, FD, SIP & Gold orders

[ ] Real-time LLM proxy endpoint for Shams AI Concierge (zero client API keys)

[ ] PWA manifest.json + Service Worker offline shell caching

Built with precision for Shams Bank & Co. — Interactive Demo Prototype

If you found this project inspiring, consider giving it a ⭐ on GitHub!

------------------------------------------------------------------------------

11. src/App.tsx (Complete Production Portal — Vite 8 + React 19 + Strict TS)

------------------------------------------------------------------------------

echo "  [11/11] Writing src/App.tsx"
cat << 'SHAMS_EOF' > src/App.tsx
import React, {
Component,
memo,
useCallback,
useEffect,
useMemo,
useRef,
useState,
type ChangeEvent,
type CSSProperties,
type ErrorInfo,
type FormEvent,
type KeyboardEvent,
type PointerEvent,
type ReactNode,
type TouchEvent,
} from 'react';
import {
AlertTriangle,
ArrowRight,
Bell,
Check,
ChevronLeft,
ChevronRight,
Copy,
CreditCard,
Download,
Eye,
EyeOff,
Fingerprint,
Globe,
Headphones,
Home,
Layers,
Lock,
LogOut,
Menu,
Mic,
MicOff,
RefreshCw,
Search,
Send,
Tag,
Volume2,
VolumeX,
WifiOff,
X,
} from 'lucide-react';

/* ============================================================================

STRICT TYPESCRIPT DOMAIN MODELS & BRANDED INTEGER-PAISE CURRENCY TYPE
============================================================================ */
type Paise = number & { readonly __brand: 'Paise' };

type RouteId =
| 'home'
| 'accounts'
| 'transfers'
| 'bills'
| 'deposits'
| 'loans'
| 'sip'
| 'gold'
| 'insurance'
| 'tax'
| 'forex'
| 'standing'
| 'beneficiaries'
| 'ledger'
| 'security';

type TransferMode = 'IMPS' | 'NEFT' | 'RTGS' | 'UPI';
type TxnType = 'CR' | 'DR';
type OfferCategory = 'All Offers (10)' | 'Dining & Travel' | 'Loans & Auto' | 'Cards & EMI' | 'Wealth & Gold';
type ShopCategory = 'All Brands (8)' | 'Beauty & Skincare' | 'Fashion & Apparel' | 'Marketplaces' | 'Ethnic & Luxury';
type CardSegment = 'All 6 Cards' | 'Entry & Cashback' | 'Travel & Lifestyle' | 'HNI & Ultra-Metal';
type NavAction = route:${RouteId} | scroll:${string};
type ComplianceKind = 'rbi' | 'dicgc' | 'npci' | 'pci' | 'iso' | 'sebi' | 'irdai' | 'fiu';

interface AuthUser {
readonly name: string;
readonly email: string;
}

interface DemoAccountRecord {
readonly name: string;
readonly email: string;
readonly pass: string;
}

interface ModuleItem {
readonly id: RouteId;
readonly label: string;
readonly group: string;
}

interface HeroSlide {
readonly eyebrow: string;
readonly title: string;
readonly desc: string;
readonly cta: string;
readonly action: NavAction;
readonly img: string;
readonly backup: string;
}

interface BankingOffer {
readonly id: string;
readonly cat: Exclude<OfferCategory, 'All Offers (10)'>;
readonly title: string;
readonly desc: string;
readonly code: string;
readonly partner: string;
readonly pill: string;
readonly cta: string;
readonly action: NavAction;
readonly img: string;
readonly backup: string;
}

interface ShoppingBrand {
readonly id: string;
readonly brand: string;
readonly cat: Exclude<ShopCategory, 'All Brands (8)'>;
readonly desc: string;
readonly code: string;
readonly accent: string;
readonly pillBg?: string;
readonly pillText?: string;
readonly pill: string;
readonly img: string;
readonly backup: string;
}

interface BankCard {
readonly id: string;
readonly name: string;
readonly tierLabel: string;
readonly segment: Exclude<CardSegment, 'All 6 Cards'>;
readonly network: string;
readonly masked: string;
readonly bg: string;
readonly feeText: string;
readonly loungeBadge: string;
readonly forex: string;
readonly rewardSummary: string;
readonly perks: string;
readonly minIncomeText: string;
}

interface BillItem {
readonly id: string;
readonly name: string;
readonly sub: string;
readonly paise: Paise;
readonly paid: boolean;
}

interface TransactionItem {
readonly id: string;
readonly date: string;
readonly desc: string;
readonly mode: string;
readonly cat: string;
readonly type: TxnType;
readonly paise: Paise;
}

interface NotificationItem {
readonly id: string;
readonly title: string;
readonly body: string;
readonly time: string;
readonly unread: boolean;
}

interface AppliedCardRecord {
readonly ref: string;
readonly name: string;
readonly fee: string;
}

interface LanguagePack {
readonly code: string;
readonly short: string;
readonly label: string;
readonly hi: string;
readonly morning: string;
readonly afternoon: string;
readonly evening: string;
readonly night: string;
readonly intro: string;
readonly ph: string;
}

interface AiAction {
readonly label: string;
readonly run: () => void;
}

interface AiMessage {
readonly id: string;
readonly role: 'bot' | 'user';
readonly text: string;
readonly action: AiAction | null;
}

interface SpeechRecognitionResultEvent {
readonly resultIndex: number;
readonly results: {
readonly length: number;
[index: number]: {
readonly isFinal: boolean;
[alt: number]: { readonly transcript: string };
};
};
}

interface SpeechRecognitionLike {
lang: string;
interimResults: boolean;
maxAlternatives: number;
onresult: ((ev: SpeechRecognitionResultEvent) => void) | null;
onerror: (() => void) | null;
onend: (() => void) | null;
start: () => void;
stop: () => void;
}

type SpeechRecognitionCtor = new () => SpeechRecognitionLike;

/* ============================================================================
2. INTEGER-PAISE ENGINE, SECURITY ALLOWLISTS, CRYPTO & I18N TRANSLITERATION
============================================================================ */
const AUTH_SESSION_KEY = 'shams_demo_auth_user_v1';
const MAX_TXN_PAISE = 10000000000 as Paise;

const ALLOWED_IMAGE_HOSTS: ReadonlySet = new Set(['images.unsplash.com']);

const ALLOWED_PARTNER_HOSTS: ReadonlySet = new Set([
'www.zomato.com',
'www.emirates.com',
'auto.mahindra.com',
'www.safegold.com',
'www.apple.com',
'www.nykaa.com',
'www.amazon.in',
'www.myntra.com',
'www.ajio.com',
'www.flipkart.com',
'luxury.tatacliq.com',
'www.zara.com',
'www.fabindia.com',
]);

const PARTNER_DIRECTORY: Readonly<Record<string, { readonly name: string; readonly url: string }>> = {
SHAMSZOMATO20: { name: 'Zomato', url: 'https://www.zomato.com/' },
SHAMSEMIRATES: { name: 'Emirates Airlines', url: 'https://www.emirates.com/in/english/' },
SHAMSXUV700: { name: 'Mahindra XUV700', url: 'https://auto.mahindra.com/suv/xuv700' },
SHAMSVAULT24: { name: 'SafeGold 24K', url: 'https://www.safegold.com/' },
SHAMSTECH0: { name: 'Apple India', url: 'https://www.apple.com/in/' },
SHAMSNYKAA15: { name: 'Nykaa', url: 'https://www.nykaa.com/' },
SHAMSAMZ10: { name: 'Amazon India', url: 'https://www.amazon.in/' },
SHAMSMYNTRA10: { name: 'Myntra', url: 'https://www.myntra.com/' },
SHAMSAJIO1K: { name: 'AJIO', url: 'https://www.ajio.com/' },
SHAMSFLIP10: { name: 'Flipkart', url: 'https://www.flipkart.com/' },
SHAMSCLIQ12: { name: 'Tata CLiQ Luxury', url: 'https://luxury.tatacliq.com/' },
SHAMSHIGHST: { name: 'Zara India', url: 'https://www.zara.com/in/' },
SHAMSETHNIC15: { name: 'Fabindia', url: 'https://www.fabindia.com/' },
};

const inrFormatter = new Intl.NumberFormat('en-IN', {
style: 'currency',
currency: 'INR',
minimumFractionDigits: 2,
maximumFractionDigits: 2,
});

function toPaise(raw: number): Paise {
return (Number.isFinite(raw) ? Math.round(raw) : 0) as Paise;
}

function formatINR(paise: Paise): string {
return inrFormatter.format((Number.isFinite(paise) ? Math.round(paise) : 0) / 100);
}

/ Exact string-to-paise parser avoiding IEEE-754 float rounding glitches. */
function rupeesToPaise(rupees: number | string): Paise {
const raw = String(rupees).replace(/,/g, '').trim();
if (!raw || !/^\d+(?:.\d+)?$/.test(raw)) return toPaise(0);
const parts = raw.split('.');
const whole = parts[0] ?? '0';
const frac = (parts[1] ?? '').padEnd(3, '0').slice(0, 3);
const basePaise = Number(whole) * 100 + Number(frac.slice(0, 2));
const roundUp = Number(frac.charAt(2)) >= 5 ? 1 : 0;
const total = basePaise + roundUp;
return Number.isSafeInteger(total) && total >= 0 ? toPaise(total) : toPaise(0);
}

function timingSafeEqual(a: string, b: string): boolean {
const len = Math.max(a.length, b.length);
let diff = a.length ^ b.length;
for (let i = 0; i < len; i += 1) {
diff |= (a.charCodeAt(i) || 0) ^ (b.charCodeAt(i) || 0);
}
return diff === 0;
}

function secureRandomInt(min: number, max: number): number {
const range = max - min + 1;
const buf = new Uint32Array(1);
crypto.getRandomValues(buf);
return min + ((buf[0] ?? 0) % range);
}

function safeHexColor(color: string | undefined, fallback: string): string {
return typeof color === 'string' && /^#[0-9A-Fa-f]{6}$/.test(color) ? color : fallback;
}

function isSafeImageUrl(url: string | undefined): url is string {
if (!url) return false;
if (url.startsWith('/') && !url.startsWith('//')) return true;
try {
const parsed = new URL(url);
return parsed.protocol === 'https:' && ALLOWED_IMAGE_HOSTS.has(parsed.hostname);
} catch {
return false;
}
}

function isSafePartnerUrl(url: string | undefined): url is string {
if (!url) return false;
try {
const parsed = new URL(url);
return parsed.protocol === 'https:' && ALLOWED_PARTNER_HOSTS.has(parsed.hostname);
} catch {
return false;
}
}

function sanitizeCsvCell(value: string): string {
const cleaned = value.replace(/\r?\n/g, ' ');
const guarded = /^\s*[=+-@\t\r]/.test(cleaned) ? '${cleaned} : cleaned;
return "${guarded.replace(/"/g, '""')}";
}

function readSessionUser(): AuthUser | null {
try {
const raw = window.sessionStorage.getItem(AUTH_SESSION_KEY);
if (!raw) return null;
const parsed: unknown = JSON.parse(raw);
if (
typeof parsed === 'object' &&
parsed !== null &&
'name' in parsed &&
'email' in parsed &&
typeof (parsed as AuthUser).name === 'string' &&
typeof (parsed as AuthUser).email === 'string'
) {
return {
name: (parsed as AuthUser).name.slice(0, 60),
email: (parsed as AuthUser).email.slice(0, 80),
};
}
} catch {
// Ignore restricted sessionStorage
}
return null;
}

function writeSessionUser(user: AuthUser | null): void {
try {
if (user) window.sessionStorage.setItem(AUTH_SESSION_KEY, JSON.stringify(user));
else window.sessionStorage.removeItem(AUTH_SESSION_KEY);
} catch {
// Ignore restricted sessionStorage
}
}

/* 24+ World Languages & Timezone Greeting Engine (Zero "Namaste") */
const WORLD_LANGUAGES: readonly LanguagePack[] = [
{ code: 'en-US', short: 'EN', label: 'English (Global)', hi: 'Hello', morning: 'Good morning', afternoon: 'Good afternoon', evening: 'Good evening', night: 'Good evening', intro: 'I am Shams AI Concierge. You can type or speak in any world language — how may I assist you today?', ph: 'Type or speak in any language...' },
{ code: 'en-IN', short: 'EN-IN', label: 'English (India)', hi: 'Hello', morning: 'Good morning', afternoon: 'Good afternoon', evening: 'Good evening', night: 'Good evening', intro: 'I am Shams AI Concierge. You can type or speak in any world language — how may I assist you today?', ph: 'Type or speak in any language...' },
{ code: 'hi-IN', short: 'HI', label: 'हिन्दी (Hindi)', hi: 'हैलो', morning: 'सुप्रभात', afternoon: 'शुभ दोपहर', evening: 'शुभ संध्या', night: 'शुभ संध्या', intro: 'मैं Shams AI Concierge हूँ। आप किसी भी भाषा में बोल या लिख सकते हैं — आज मैं आपकी कैसे मदद कर सकता हूँ?', ph: 'किसी भी भाषा में लिखें या बोलें...' },
{ code: 'fr-FR', short: 'FR', label: 'Français (French)', hi: 'Bonjour', morning: 'Bonjour', afternoon: 'Bon après-midi', evening: 'Bonsoir', night: 'Bonsoir', intro: 'Je suis Shams AI Concierge. Vous pouvez écrire ou parler dans la langue de votre choix — comment puis-je vous aider ?', ph: 'Écrivez ou parlez dans votre langue...' },
{ code: 'es-ES', short: 'ES', label: 'Español (Spanish)', hi: 'Hola', morning: 'Buenos días', afternoon: 'Buenas tardes', evening: 'Buenas tardes', night: 'Buenas noches', intro: 'Soy Shams AI Concierge. Puede escribir o hablar en cualquier idioma — ¿cómo puedo ayudarle hoy?', ph: 'Escribe o habla en cualquier idioma...' },
{ code: 'ar-SA', short: 'AR', label: 'العربية (Arabic)', hi: 'مرحباً', morning: 'صباح الخير', afternoon: 'مساء الخير', evening: 'مساء الخير', night: 'مساء الخير', intro: 'أنا Shams AI Concierge. يمكنك الكتابة أو التحدث بأي لغة — كيف يمكنني مساعدتك اليوم؟', ph: 'اكتب أو تحدث بأي لغة...' },
{ code: 'bn-IN', short: 'BN', label: 'বাংলা (Bengali)', hi: 'হ্যালো', morning: 'শুভ সকাল', afternoon: 'শুভ অপরাহ্ণ', evening: 'শুভ সন্ধ্যা', night: 'শুভ রাত্রি', intro: 'আমি Shams AI Concierge। আপনি যেকোনো ভাষায় লিখতে বা বলতে পারেন — আজ আপনাকে কীভাবে সাহায্য করতে পারি?', ph: 'যেকোনো ভাষায় লিখুন বা বলুন...' },
{ code: 'de-DE', short: 'DE', label: 'Deutsch (German)', hi: 'Hallo', morning: 'Guten Morgen', afternoon: 'Guten Tag', evening: 'Guten Abend', night: 'Guten Abend', intro: 'Ich bin Shams AI Concierge. Sie können in jeder Sprache schreiben oder sprechen — wie kann ich Ihnen helfen?', ph: 'In jeder Sprache schreiben oder sprechen...' },
{ code: 'it-IT', short: 'IT', label: 'Italiano (Italian)', hi: 'Ciao', morning: 'Buongiorno', afternoon: 'Buon pomeriggio', evening: 'Buonasera', night: 'Buonasera', intro: 'Sono Shams AI Concierge. Puoi scrivere o parlare in qualsiasi lingua — come posso aiutarti oggi?', ph: 'Scrivi o parla in qualsiasi lingua...' },
{ code: 'pt-BR', short: 'PT', label: 'Português (Portuguese)', hi: 'Olá', morning: 'Bom dia', afternoon: 'Boa tarde', evening: 'Boa noite', night: 'Boa noite', intro: 'Sou o Shams AI Concierge. Você pode digitar ou falar em qualquer idioma — como posso ajudar hoje?', ph: 'Digite ou fale em qualquer idioma...' },
{ code: 'ja-JP', short: 'JA', label: '日本語 (Japanese)', hi: 'こんにちは', morning: 'おはようございます', afternoon: 'こんにちは', evening: 'こんばんは', night: 'こんばんは', intro: 'Shams AIコンシェルジュです。世界中のどの言語でも入力・音声でお話しいただけます。ご用件をどうぞ。', ph: 'お好みの言語で入力または音声...' },
{ code: 'ko-KR', short: 'KO', label: '한국어 (Korean)', hi: '안녕하세요', morning: '좋은 아침입니다', afternoon: '안녕하세요', evening: '좋은 저녁입니다', night: '좋은 밤입니다', intro: 'Shams AI 컨시어지입니다. 어떤 언어로든 입력하거나 말씀하실 수 있습니다. 무엇을 도와드릴까요?', ph: '원하시는 언어로 입력하거나 말씀하세요...' },
{ code: 'zh-CN', short: 'ZH', label: '中文 (Chinese)', hi: '您好', morning: '早上好', afternoon: '下午好', evening: '晚上好', night: '晚上好', intro: '我是 Shams AI 礼宾助手。您可以使用全球任何语言输入或语音对话，请问有什么可以帮您？', ph: '请用任何语言输入或语音...' },
{ code: 'ru-RU', short: 'RU', label: 'Русский (Russian)', hi: 'Здравствуйте', morning: 'Доброе утро', afternoon: 'Добрый день', evening: 'Добрый вечер', night: 'Добрый вечер', intro: 'Я Shams AI Concierge. Вы можете писать или говорить на любом языке — чем я могу вам помочь?', ph: 'Пишите или говорите на любом языке...' },
{ code: 'tr-TR', short: 'TR', label: 'Türkçe (Turkish)', hi: 'Merhaba', morning: 'Günaydın', afternoon: 'İyi günler', evening: 'İyi akşamlar', night: 'İyi geceler', intro: 'Ben Shams AI Concierge. Herhangi bir dilde yazabilir veya konuşabilirsiniz — size nasıl yardımcı olabilirim?', ph: 'Herhangi bir dilde yazın veya konuşun...' },
{ code: 'ur-PK', short: 'UR', label: 'اردو (Urdu)', hi: 'ہیلو', morning: 'صبح بخیر', afternoon: 'سہ پہر بخیر', evening: 'شام بخیر', night: 'شب بخیر', intro: 'میں Shams AI Concierge ہوں۔ آپ دنیا کی کسی بھی زبان میں لکھ یا بول سکتے ہیں — میں آپ کی کیا مدد کر سکتا ہوں؟', ph: 'کسی بھی زبان میں لکھیں یا بولیں...' },
{ code: 'ta-IN', short: 'TA', label: 'தமிழ் (Tamil)', hi: 'வணக்கம்', morning: 'காலை வணக்கம்', afternoon: 'மதிய வணக்கம்', evening: 'மாலை வணக்கம்', night: 'இனிய இரவு', intro: 'நான் Shams AI Concierge. நீங்கள் எந்த மொழியிலும் தட்டச்சு செய்யலாம் அல்லது பேசலாம் — இன்று நான் உங்களுக்கு எவ்வாறு உதவலாம்?', ph: 'எந்த மொழியிலும் தட்டச்சு செய்யவும்...' },
{ code: 'te-IN', short: 'TE', label: 'తెలుగు (Telugu)', hi: 'హలో', morning: 'శుభోదయం', afternoon: 'శుభ మధ్యాహ్నం', evening: 'శుభ సాయంత్రం', night: 'శుభ రాత్రి', intro: 'నేను Shams AI Concierge. మీరు ఏ భాషలోనైనా టైప్ చేయవచ్చు లేదా మాట్లాడవచ్చు — ఈరోజు మీకు ఎలా సహాయం చేయగలను?', ph: 'ఏ భాషలోనైనా టైప్ చేయండి...' },
{ code: 'mr-IN', short: 'MR', label: 'मराठी (Marathi)', hi: 'हॅलो', morning: 'शुभ प्रभात', afternoon: 'शुभ दुपार', evening: 'शुभ संध्याकाळ', night: 'शुभ रात्री', intro: 'मी Shams AI Concierge आहे. तुम्ही कोणत्याही भाषेत टाइप करू किंवा बोलू शकता — आज मी तुमची कशी मदत करू शकतो?', ph: 'कोणत्याही भाषेत टाइप करा किंवा बोला...' },
{ code: 'nl-NL', short: 'NL', label: 'Nederlands (Dutch)', hi: 'Hallo', morning: 'Goedemorgen', afternoon: 'Goedemiddag', evening: 'Goedenavond', night: 'Goedenavond', intro: 'Ik ben Shams AI Concierge. U kunt in elke taal typen of spreken — waarmee kan ik u vandaag helpen?', ph: 'Typ of spreek in elke taal...' },
{ code: 'pl-PL', short: 'PL', label: 'Polski (Polish)', hi: 'Cześć', morning: 'Dzień dobry', afternoon: 'Dzień dobry', evening: 'Dobry wieczór', night: 'Dobry wieczór', intro: 'Jestem Shams AI Concierge. Możesz pisać lub mówić w dowolnym języku — w czym mogę Ci dzisiaj pomóc?', ph: 'Pisz lub mów w dowolnym języku...' },
{ code: 'th-TH', short: 'TH', label: 'ไทย (Thai)', hi: 'สวัสดีครับ', morning: 'สวัสดีตอนเช้า', afternoon: 'สวัสดีตอนบ่าย', evening: 'สวัสดีตอนเย็น', night: 'สวัสดีตอนค่ำ', intro: 'ผมคือ Shams AI Concierge คุณสามารถพิมพ์หรือพูดได้ทุกภาษาทั่วโลก วันนี้ให้ผมช่วยดูแลเรื่องอะไรดีครับ?', ph: 'พิมพ์หรือพูดได้ทุกภาษา...' },
{ code: 'vi-VN', short: 'VI', label: 'Tiếng Việt (Vietnamese)', hi: 'Xin chào', morning: 'Chào buổi sáng', afternoon: 'Chào buổi chiều', evening: 'Chào buổi tối', night: 'Chào buổi tối', intro: 'Tôi là Shams AI Concierge. Bạn có thể nhập hoặc nói bằng bất kỳ ngôn ngữ nào — tôi có thể giúp gì cho bạn hôm nay?', ph: 'Nhập hoặc nói bằng bất kỳ ngôn ngữ nào...' },
{ code: 'id-ID', short: 'ID', label: 'Bahasa Indonesia', hi: 'Halo', morning: 'Selamat pagi', afternoon: 'Selamat siang', evening: 'Selamat sore', night: 'Selamat malam', intro: 'Saya Shams AI Concierge. Anda dapat mengetik atau berbicara dalam bahasa apa pun — ada yang bisa saya bantu hari ini?', ph: 'Ketik atau bicara dalam bahasa apa pun...' },
];

type UiKey =
| 'welcomeBack'
| 'bankingOffers'
| 'shoppingLounge'
| 'shamsCards'
| 'manageAccounts'
| 'offersHeading'
| 'offersSub'
| 'shoppingHeading'
| 'shoppingSub'
| 'cardsHeading'
| 'applyInstantly'
| 'copy'
| 'copied'
| 'logout'
| 'home'
| 'offers'
| 'cards'
| 'menu'
| 'bankingServices'
| 'securityCompliance'
| 'regulatoryDicgc'
| 'lockVault'
| 'helpPrompt'
| 'helpLabel'
| 'searchPlaceholder'
| 'shopSearchPh';

const UI_I18N: Readonly<Record<string, Readonly<Record<UiKey, string>>>> = {
en: {
welcomeBack: 'Welcome back',
bankingOffers: 'Banking Offers',
shoppingLounge: 'Shopping Lounge',
shamsCards: 'Shams Cards',
manageAccounts: 'Manage Accounts →',
offersHeading: 'Exclusive Banking & Partner Offers',
offersSub: 'Click partner cards (Zomato, Emirates, Mahindra, SafeGold, Apple) to visit their official site with promo code copied.',
shoppingHeading: 'Shopping, Fashion & Lifestyle Lounge',
shoppingSub: 'Tap any brand to open its real official store with your Shams Bank promo code copied.',
cardsHeading: 'Shams Bank Cards — Entry-Level to Ultra-Premium Metal',
applyInstantly: 'Apply Instantly →',
copy: 'Copy',
copied: 'Copied ✓',
logout: 'Logout',
home: 'Home',
offers: 'Offers',
cards: 'Cards',
menu: 'Menu',
bankingServices: 'Banking Services',
securityCompliance: 'Security & Compliance',
regulatoryDicgc: 'Regulatory & DICGC',
lockVault: 'Lock Security Vault',
helpPrompt: 'Can I help you?',
helpLabel: 'Help • AI Assistant',
searchPlaceholder: 'Search modules, cards, offers...',
shopSearchPh: 'Search Nykaa, Amazon, Myntra...',
},
hi: {
welcomeBack: 'वापसी पर स्वागत है',
bankingOffers: 'बैंकिंग ऑफ़र',
shoppingLounge: 'शॉपिंग लाउंज',
shamsCards: 'शम्स कार्ड्स',
manageAccounts: 'खाते प्रबंधित करें →',
offersHeading: 'विशेष बैंकिंग और पार्टनर ऑफ़र',
offersSub: 'प्रोमो कोड कॉपी के साथ आधिकारिक साइट खोलने के लिए पार्टनर कार्ड पर क्लिक करें।',
shoppingHeading: 'शॉपिंग, फ़ैशन और लाइफ़स्टाइल लाउंज',
shoppingSub: 'शम्स बैंक प्रोमो कोड के साथ आधिकारिक स्टोर खोलने के लिए किसी भी ब्रांड पर टैप करें।',
cardsHeading: 'शम्स बैंक कार्ड्स — एंट्री-लेवल से अल्ट्रा-प्रीमियम मेटल तक',
applyInstantly: 'तुरंत आवेदन करें →',
copy: 'कॉपी',
copied: 'कॉपी हुआ ✓',
logout: 'लॉग आउट',
home: 'होम',
offers: 'ऑफ़र',
cards: 'कार्ड्स',
menu: 'मेनू',
bankingServices: 'बैंकिंग सेवाएँ',
securityCompliance: 'सुरक्षा और अनुपालन',
regulatoryDicgc: 'नियामक और DICGC',
lockVault: 'सिक्योरिटी वॉल्ट लॉक करें',
helpPrompt: 'क्या मैं आपकी मदद कर सकता हूँ?',
helpLabel: 'सहायता • AI असिस्टेंट',
searchPlaceholder: 'मॉड्यूल, कार्ड, ऑफ़र खोजें...',
shopSearchPh: 'Nykaa, Amazon, Myntra खोजें...',
},
fr: {
welcomeBack: 'Bon retour',
bankingOffers: 'Offres Bancaires',
shoppingLounge: 'Salon Shopping',
shamsCards: 'Cartes Shams',
manageAccounts: 'Gérer les Comptes →',
offersHeading: 'Offres Bancaires & Partenaires Exclusives',
offersSub: 'Cliquez sur une carte partenaire pour ouvrir son site officiel avec le code promo copié.',
shoppingHeading: 'Salon Shopping, Mode & Lifestyle',
shoppingSub: 'Touchez une marque pour ouvrir sa boutique officielle avec votre code promo Shams Bank.',
cardsHeading: 'Cartes Shams Bank — De Classique à Métal Ultra-Premium',
applyInstantly: 'Demander Instantanément →',
copy: 'Copier',
copied: 'Copié ✓',
logout: 'Déconnexion',
home: 'Accueil',
offers: 'Offres',
cards: 'Cartes',
menu: 'Menu',
bankingServices: 'Services Bancaires',
securityCompliance: 'Sécurité & Conformité',
regulatoryDicgc: 'Réglementation & DICGC',
lockVault: 'Verrouiller le Coffre',
helpPrompt: 'Puis-je vous aider ?',
helpLabel: 'Aide • Assistant IA',
searchPlaceholder: 'Rechercher modules, cartes, offres...',
shopSearchPh: 'Rechercher Nykaa, Amazon, Myntra...',
},
es: {
welcomeBack: 'Bienvenido de nuevo',
bankingOffers: 'Ofertas Bancarias',
shoppingLounge: 'Salón de Compras',
shamsCards: 'Tarjetas Shams',
manageAccounts: 'Gestionar Cuentas →',
offersHeading: 'Ofertas Bancarias y de Socios Exclusivas',
offersSub: 'Haga clic en cualquier tarjeta asociada para visitar su sitio oficial con el código copiado.',
shoppingHeading: 'Salón de Compras, Moda y Estilo de Vida',
shoppingSub: 'Toque cualquier marca para abrir su tienda oficial con su código promocional.',
cardsHeading: 'Tarjetas Shams Bank — De Clásica a Metal Ultra-Premium',
applyInstantly: 'Solicitar al Instante →',
copy: 'Copiar',
copied: 'Copiado ✓',
logout: 'Cerrar sesión',
home: 'Inicio',
offers: 'Ofertas',
cards: 'Tarjetas',
menu: 'Menú',
bankingServices: 'Servicios Bancarios',
securityCompliance: 'Seguridad y Cumplimiento',
regulatoryDicgc: 'Regulación y DICGC',
lockVault: 'Bloquear Bóveda',
helpPrompt: '¿Puedo ayudarte?',
helpLabel: 'Ayuda • Asistente IA',
searchPlaceholder: 'Buscar módulos, tarjetas, ofertas...',
shopSearchPh: 'Buscar Nykaa, Amazon, Myntra...',
},
ar: {
welcomeBack: 'مرحباً بعودتك',
bankingOffers: 'العروض المصرفية',
shoppingLounge: 'صالة التسوق',
shamsCards: 'بطاقات شمس',
manageAccounts: 'إدارة الحسابات →',
offersHeading: 'عروض مصرفية وشركاء حصرية',
offersSub: 'اضغط على أي بطاقة شريك لزيارة الموقع الرسمي مع نسخ رمز الخصم تلقائياً.',
shoppingHeading: 'صالة التسوق والأزياء وأسلوب الحياة',
shoppingSub: 'اختر أي علامة تجارية لفتح متجرها الرسمي مع نسخ رمز الخصم الخاص بك.',
cardsHeading: 'بطاقات بنك شمس — من الكلاسيكية إلى المعدنية الفاخرة',
applyInstantly: 'قدّم الآن →',
copy: 'نسخ',
copied: 'تم النسخ ✓',
logout: 'تسجيل الخروج',
home: 'الرئيسية',
offers: 'العروض',
cards: 'البطاقات',
menu: 'القائمة',
bankingServices: 'الخدمات المصرفية',
securityCompliance: 'الأمان والامتثال',
regulatoryDicgc: 'التنظيم والتأمين',
lockVault: 'قفل الخزنة الأمنية',
helpPrompt: 'هل يمكنني مساعدتك؟',
helpLabel: 'مساعدة • مساعد ذكي',
searchPlaceholder: 'ابحث عن الخدمات، البطاقات، العروض...',
shopSearchPh: 'ابحث عن Nykaa, Amazon, Myntra...',
},
bn: {
welcomeBack: 'স্বাগতম',
bankingOffers: 'ব্যাংকিং অফার',
shoppingLounge: 'শপিং লাউঞ্জ',
shamsCards: 'শামস কার্ড',
manageAccounts: 'অ্যাকাউন্ট পরিচালনা →',
offersHeading: 'বিশেষ ব্যাংকিং ও পার্টনার অফার',
offersSub: 'প্রোমো কোড কপি করে অফিসিয়াল সাইটে যেতে পার্টনার কার্ডে ক্লিক করুন।',
shoppingHeading: 'শপিং, ফ্যাশন ও লাইফস্টাইল লাউঞ্জ',
shoppingSub: 'শামস ব্যাংক প্রোমো কোডসহ অফিসিয়াল স্টোর খুলতে যেকোনো ব্র্যান্ডে ট্যাপ করুন।',
cardsHeading: 'শামস ব্যাংক কার্ড — এন্ট্রি-লেভেল থেকে আল্ট্রা-প্রিমিয়াম মেটাল',
applyInstantly: 'তাৎক্ষণিক আবেদন →',
copy: 'কপি',
copied: 'কপি হয়েছে ✓',
logout: 'লগআউট',
home: 'হোম',
offers: 'অফার',
cards: 'কার্ড',
menu: 'মেনু',
bankingServices: 'ব্যাংকিং সেবা',
securityCompliance: 'নিরাপত্তা ও কমপ্লায়েন্স',
regulatoryDicgc: 'নিয়ন্ত্রক ও DICGC',
lockVault: 'ভল্ট লক করুন',
helpPrompt: 'আমি কি আপনাকে সাহায্য করতে পারি?',
helpLabel: 'সহায়তা • AI অ্যাসিস্ট্যান্ট',
searchPlaceholder: 'মডিউল, কার্ড, অফার খুঁজুন...',
shopSearchPh: 'Nykaa, Amazon, Myntra খুঁজুন...',
},
de: {
welcomeBack: 'Willkommen zurück',
bankingOffers: 'Bankangebote',
shoppingLounge: 'Shopping-Lounge',
shamsCards: 'Shams Karten',
manageAccounts: 'Konten verwalten →',
offersHeading: 'Exklusive Bank- & Partnerangebote',
offersSub: 'Klicken Sie auf eine Partnerkarte, um die offizielle Website mit kopiertem Code zu öffnen.',
shoppingHeading: 'Shopping-, Mode- & Lifestyle-Lounge',
shoppingSub: 'Tippen Sie auf eine Marke, um den offiziellen Shop mit Ihrem Promo-Code zu öffnen.',
cardsHeading: 'Shams Bank Karten — Von Einstieg bis Ultra-Premium Metall',
applyInstantly: 'Sofort beantragen →',
copy: 'Kopieren',
copied: 'Kopiert ✓',
logout: 'Abmelden',
home: 'Start',
offers: 'Angebote',
cards: 'Karten',
menu: 'Menü',
bankingServices: 'Bankdienstleistungen',
securityCompliance: 'Sicherheit & Compliance',
regulatoryDicgc: 'Regulierung & DICGC',
lockVault: 'Tresor sperren',
helpPrompt: 'Kann ich Ihnen helfen?',
helpLabel: 'Hilfe • KI-Assistent',
searchPlaceholder: 'Module, Karten, Angebote suchen...',
shopSearchPh: 'Nykaa, Amazon, Myntra suchen...',
},
ja: {
welcomeBack: 'おかえりなさい',
bankingOffers: '銀行特典',
shoppingLounge: 'ショッピング',
shamsCards: 'Shamsカード',
manageAccounts: '口座管理 →',
offersHeading: '限定バンキング＆パートナー特典',
offersSub: 'パートナーカードをクリックすると、プロモコードをコピーして公式サイトを開きます。',
shoppingHeading: 'ショッピング＆ファッションラウンジ',
shoppingSub: 'ブランドをタップすると、プロモコード付きで公式ストアを開きます。',
cardsHeading: 'Shams Bank カード — スタンダードから最高峰メタルまで',
applyInstantly: '今すぐ申し込む →',
copy: 'コピー',
copied: 'コピー済 ✓',
logout: 'ログアウト',
home: 'ホーム',
offers: '特典',
cards: 'カード',
menu: 'メニュー',
bankingServices: '銀行サービス',
securityCompliance: 'セキュリティ・法令遵守',
regulatoryDicgc: '規制・預金保険',
lockVault: 'セキュリティロック',
helpPrompt: 'お手伝いしましょうか？',
helpLabel: 'ヘルプ • AIアシスタント',
searchPlaceholder: 'サービス・カード・特典を検索...',
shopSearchPh: 'Nykaa, Amazon, Myntra を検索...',
},
ru: {
welcomeBack: 'С возвращением',
bankingOffers: 'Банковские акции',
shoppingLounge: 'Шопинг-лаунж',
shamsCards: 'Карты Shams',
manageAccounts: 'Управление счетами →',
offersHeading: 'Эксклюзивные предложения банка и партнёров',
offersSub: 'Нажмите на карту партнёра, чтобы перейти на официальный сайт со скопированным промокодом.',
shoppingHeading: 'Лаунж покупок, моды и стиля',
shoppingSub: 'Нажмите на бренд, чтобы открыть официальный магазин с промокодом Shams Bank.',
cardsHeading: 'Карты Shams Bank — от базовых до ультра-премиум металл',
applyInstantly: 'Оформить сейчас →',
copy: 'Копировать',
copied: 'Скопировано ✓',
logout: 'Выйти',
home: 'Главная',
offers: 'Акции',
cards: 'Карты',
menu: 'Меню',
bankingServices: 'Банковские услуги',
securityCompliance: 'Безопасность и комплаенс',
regulatoryDicgc: 'Регулирование и DICGC',
lockVault: 'Заблокировать сейф',
helpPrompt: 'Чем я могу помочь?',
helpLabel: 'Помощь • ИИ-ассистент',
searchPlaceholder: 'Поиск модулей, карт, акций...',
shopSearchPh: 'Поиск Nykaa, Amazon, Myntra...',
},
ur: {
welcomeBack: 'خوش آمدید',
bankingOffers: 'بینکنگ آفرز',
shoppingLounge: 'شاپنگ لاؤنج',
shamsCards: 'شمس کارڈز',
manageAccounts: 'اکاؤنٹس کا انتظام →',
offersHeading: 'خصوصی بینکنگ اور پارٹنر آفرز',
offersSub: 'پرومو کوڈ کے ساتھ آفیشل ویب سائٹ کھولنے کے لیے پارٹنر کارڈ پر کلک کریں۔',
shoppingHeading: 'شاپنگ، فیشن اور لائف اسٹائل لاؤنج',
shoppingSub: 'اپنے شمس بینک پرومو کوڈ کے ساتھ آفیشل اسٹور کھولنے کے لیے کسی بھی برانڈ پر ٹیپ کریں۔',
cardsHeading: 'شمس بینک کارڈز — بیسک سے الٹرا پریمیم میٹل تک',
applyInstantly: 'فوری درخواست دیں →',
copy: 'کاپی',
copied: 'کاپی ہو گیا ✓',
logout: 'لاگ آؤٹ',
home: 'ہوم',
offers: 'آفرز',
cards: 'کارڈز',
menu: 'مینو',
bankingServices: 'بینکنگ سروسز',
securityCompliance: 'سیکیورٹی اور تعمیل',
regulatoryDicgc: 'ریگولیٹری اور DICGC',
lockVault: 'سیکیورٹی والٹ لاک کریں',
helpPrompt: 'کیا میں آپ کی مدد کر سکتا ہوں؟',
helpLabel: 'مدد • AI اسسٹنٹ',
searchPlaceholder: 'ماڈیولز، کارڈز، آفرز تلاش کریں...',
shopSearchPh: 'Nykaa, Amazon, Myntra تلاش کریں...',
},
};

function getBaseLang(code: string): string {
return String(code || 'en-US').toLowerCase().split('-')[0] ?? 'en';
}

function getLangPack(code: string): LanguagePack {
const exact = WORLD_LANGUAGES.find((l) => l.code.toLowerCase() === code.toLowerCase());
if (exact) return exact;
const base = getBaseLang(code);
return WORLD_LANGUAGES.find((l) => getBaseLang(l.code) === base) ?? WORLD_LANGUAGES[0]!;
}

function detectUserLanguage(): string {
try {
const langs = navigator.languages?.length ? navigator.languages : [navigator.language || 'en-US'];
for (const candidate of langs) {
if (!candidate) continue;
const exact = WORLD_LANGUAGES.find((l) => l.code.toLowerCase() === candidate.toLowerCase());
if (exact) return exact.code;
const base = getBaseLang(candidate);
const byBase = WORLD_LANGUAGES.find((l) => getBaseLang(l.code) === base);
if (byBase) return byBase.code;
}
} catch {
// Fallback to en-US
}
return 'en-US';
}

function getUserTimeZone(): string {
try {
return Intl.DateTimeFormat().resolvedOptions().timeZone || 'Local Time';
} catch {
return 'Local Time';
}
}

function getTimeOfDayKey(): 'morning' | 'afternoon' | 'evening' | 'night' {
const h = new Date().getHours();
if (h >= 5 && h < 12) return 'morning';
if (h >= 12 && h < 17) return 'afternoon';
if (h >= 17 && h < 21) return 'evening';
return 'night';
}

interface IndicScriptCfg {
readonly halant: string;
readonly endHalant: boolean;
readonly vowels: Readonly<Record<string, string>>;
readonly matras: Readonly<Record<string, string>>;
readonly cons: Readonly<Record<string, string>>;
}

const INDIC_SCRIPTS: Readonly<Record<'deva' | 'bn' | 'ta' | 'te', IndicScriptCfg>> = {
deva: {
halant: '्',
endHalant: false,
vowels: { aa: 'आ', ee: 'ई', oo: 'ऊ', ai: 'ऐ', au: 'औ', a: 'अ', e: 'ए', i: 'इ', o: 'ओ', u: 'उ' },
matras: { aa: 'ा', ee: 'ी', oo: 'ू', ai: 'ै', au: 'ौ', a: '', e: 'े', i: 'ि', o: 'ो', u: 'ु' },
cons: {
ksh: 'क्ष', sh: 'श', ch: 'च', th: 'थ', dh: 'ध', kh: 'ख', gh: 'घ', ph: 'फ', bh: 'भ', jh: 'झ',
b: 'ब', c: 'क', d: 'द', f: 'फ़', g: 'ग', h: 'ह', j: 'ज', k: 'क', l: 'ल', m: 'म', n: 'न', p: 'प', q: 'क़', r: 'र', s: 'स', t: 'त', v: 'व', w: 'व', x: 'क्स', y: 'य', z: 'ज़',
},
},
bn: {
halant: '্',
endHalant: false,
vowels: { aa: 'আ', ee: 'ঈ', oo: 'ঊ', ai: 'ঐ', au: 'ঔ', a: 'অ', e: 'এ', i: 'ই', o: 'ও', u: 'উ' },
matras: { aa: 'া', ee: 'ী', oo: 'ূ', ai: 'ৈ', au: 'ৌ', a: '', e: 'ে', i: 'ি', o: 'ো', u: 'ু' },
cons: {
sh: 'শ', ch: 'চ', th: 'থ', dh: 'ধ', kh: 'খ', gh: 'ঘ', ph: 'ফ', bh: 'ভ', jh: 'ঝ',
b: 'ব', c: 'ক', d: 'দ', f: 'ফ', g: 'গ', h: 'হ', j: 'জ', k: 'ক', l: 'ল', m: 'ম', n: 'ন', p: 'প', q: 'ক', r: 'র', s: 'স', t: 'ত', v: 'ভ', w: 'ও', x: 'ক্স', y: 'য়', z: 'জ',
},
},
ta: {
halant: '்',
endHalant: true,
vowels: { aa: 'ஆ', ee: 'ஈ', oo: 'ஊ', ai: 'ஐ', au: 'ஔ', a: 'அ', e: 'ஏ', i: 'இ', o: 'ஓ', u: 'உ' },
matras: { aa: 'ா', ee: 'ீ', oo: 'ூ', ai: 'ை', au: 'ௌ', a: '', e: 'ே', i: 'ி', o: 'ோ', u: 'ு' },
cons: {
sh: 'ஷ', ch: 'ச', th: 'த', dh: 'த', kh: 'க', ph: 'ப', bh: 'ப',
b: 'ப', c: 'க', d: 'த', f: 'ப', g: 'க', h: 'ஹ', j: 'ஜ', k: 'க', l: 'ல', m: 'ம', n: 'ன', p: 'ப', q: 'க', r: 'ர', s: 'ஸ', t: 'த', v: 'வ', w: 'வ', x: 'க்ஸ்', y: 'ய', z: 'ஸ',
},
},
te: {
halant: '్',
endHalant: true,
vowels: { aa: 'ఆ', ee: 'ఈ', oo: 'ఊ', ai: 'ఐ', au: 'ఔ', a: 'అ', e: 'ఏ', i: 'ఇ', o: 'ఓ', u: 'ఉ' },
matras: { aa: 'ా', ee: 'ీ', oo: 'ూ', ai: 'ై', au: 'ౌ', a: '', e: 'ే', i: 'ి', o: 'ో', u: 'ు' },
cons: {
sh: 'ష', ch: 'చ', th: 'థ', dh: 'ధ', kh: 'ఖ', gh: 'ఘ', ph: 'ఫ', bh: 'భ',
b: 'బ', c: 'క', d: 'ద', f: 'ఫ', g: 'గ', h: 'హ', j: 'జ', k: 'క', l: 'ల', m: 'మ', n: 'న', p: 'ప', q: 'క', r: 'ర', s: 'స', t: 'త', v: 'వ', w: 'వ', x: 'క్స్', y: 'య', z: 'జ',
},
},
};

const LINEAR_SCRIPTS: Readonly<Record<'ar' | 'ur' | 'ru' | 'ja' | 'ko' | 'zh' | 'th', Readonly<Record<string, string>>>> = {
ar: { sh: 'ش', ch: 'تش', th: 'ث', kh: 'خ', gh: 'غ', ph: 'ف', aa: 'ا', ee: 'ي', oo: 'و', a: 'ا', b: 'ب', c: 'ك', d: 'د', e: 'ي', f: 'ف', g: 'ج', h: 'ه', i: 'ي', j: 'ج', k: 'ك', l: 'ل', m: 'م', n: 'ن', o: 'و', p: 'ب', q: 'ق', r: 'ر', s: 'س', t: 'ت', u: 'و', v: 'ف', w: 'و', x: 'كس', y: 'ي', z: 'ز' },
ur: { sh: 'ش', ch: 'چ', th: 'تھ', kh: 'خ', gh: 'غ', ph: 'پھ', bh: 'بھ', dh: 'دھ', aa: 'ا', ee: 'ی', oo: 'و', a: 'ا', b: 'ب', c: 'ک', d: 'د', e: 'ے', f: 'ف', g: 'گ', h: 'ہ', i: 'ی', j: 'ج', k: 'ک', l: 'ل', m: 'م', n: 'ن', o: 'و', p: 'پ', q: 'ق', r: 'ر', s: 'س', t: 'ت', u: 'و', v: 'و', w: 'و', x: 'کس', y: 'ی', z: 'ز' },
ru: { sh: 'ш', ch: 'ч', zh: 'ж', kh: 'х', ts: 'ц', ya: 'я', yu: 'ю', yo: 'ё', th: 'т', ph: 'ф', a: 'а', b: 'б', c: 'к', d: 'д', e: 'е', f: 'ф', g: 'г', h: 'х', i: 'и', j: 'дж', k: 'к', l: 'л', m: 'м', n: 'н', o: 'о', p: 'п', q: 'к', r: 'р', s: 'с', t: 'т', u: 'у', v: 'в', w: 'в', x: 'кс', y: 'й', z: 'з' },
ja: { sha: 'シャ', shi: 'シ', shu: 'シュ', sho: 'ショ', ka: 'カ', ki: 'キ', ku: 'ク', ke: 'ケ', ko: 'コ', sa: 'サ', si: 'シ', su: 'ス', se: 'セ', so: 'ソ', ta: 'タ', ti: 'ティ', tu: 'ツ', te: 'テ', to: 'ト', na: 'ナ', ni: 'ニ', nu: 'ヌ', ne: 'ネ', no: 'ノ', ma: 'マ', mi: 'ミ', mu: 'ム', me: 'メ', mo: 'モ', ra: 'ラ', ri: 'リ', ru: 'ル', re: 'レ', ro: 'ロ', sh: 'シュ', ch: 'チ', a: 'ア', i: 'イ', u: 'ウ', e: 'エ', o: 'オ', b: 'ブ', c: 'ク', d: 'ド', f: 'フ', g: 'グ', h: 'ハ', j: 'ジ', k: 'ク', l: 'ル', m: 'ム', n: 'ン', p: 'プ', q: 'ク', r: 'ル', s: 'ス', t: 'ト', v: 'ヴ', w: 'ウ', x: 'クス', y: 'イ', z: 'ズ' },
ko: { sha: '샤', shi: '시', shu: '슈', sho: '쇼', ka: '카', ki: '키', ku: '쿠', ke: '케', ko: '코', sa: '사', si: '시', su: '수', se: '세', so: '소', ta: '타', ti: '티', tu: '투', te: '테', to: '토', na: '나', ni: '니', nu: '누', ne: '네', no: '노', ma: '마', mi: '미', mu: '무', me: '메', mo: '모', ra: '라', ri: '리', ru: '루', re: '레', ro: '로', sh: '쉬', ch: '치', a: '아', i: '이', u: '우', e: '에', o: '오', b: '브', c: '크', d: '드', f: '프', g: '그', h: '흐', j: '즈', k: '크', l: '르', m: '므', n: '느', p: '프', q: '크', r: '르', s: '스', t: '트', v: '브', w: '우', x: '크스', y: '이', z: '즈' },
zh: { sha: '沙', shi: '什', ta: '塔', te: '特', ba: '巴', ra: '拉', ma: '马', sa: '萨', ka: '卡', ha: '哈', ja: '贾', sh: '什', ch: '奇', a: '阿', e: '埃', i: '伊', o: '奥', u: '乌', b: '布', c: '克', d: '德', f: '夫', g: '格', h: '赫', j: '杰', k: '克', l: '尔', m: '姆', n: '恩', p: '普', q: '克', r: '尔', s: '斯', t: '特', v: '夫', w: '瓦', x: '克斯', y: '伊', z: '兹' },
th: { sh: 'ช', ch: 'ช', th: 'ท', kh: 'ข', ph: 'พ', aa: 'า', ee: 'ี', oo: 'ู', a: 'า', b: 'บ', c: 'ค', d: 'ด', e: 'เ', f: 'ฟ', g: 'ก', h: 'ฮ', i: 'ิ', j: 'จ', k: 'ค', l: 'ล', m: 'ม', n: 'น', o: 'โ', p: 'พ', q: 'ค', r: 'ร', s: 'ส', t: 'ท', u: 'ุ', v: 'ว', w: 'ว', x: 'กซ', y: 'ย', z: 'ซ' },
};

function transliterateIndicWord(word: string, cfg: IndicScriptCfg): string {
const w = word.toLowerCase();
let out = '';
let i = 0;
let prevCons = false;
while (i < w.length) {
const tri = w.slice(i, i + 3);
const di = w.slice(i, i + 2);
const ch = w.charAt(i);
let kind: 'v' | 'c' | null = null;
let val = '';
let step = 1;

if (cfg.vowels[di]) {
  kind = 'v';
  val = prevCons ? (cfg.matras[di] ?? '') : (cfg.vowels[di] ?? '');
  step = 2;
} else if (cfg.cons[tri]) {
  kind = 'c';
  val = cfg.cons[tri] ?? '';
  step = 3;
} else if (cfg.cons[di]) {
  kind = 'c';
  val = cfg.cons[di] ?? '';
  step = 2;
} else if (cfg.vowels[ch]) {
  kind = 'v';
  val = prevCons ? (cfg.matras[ch] ?? '') : (cfg.vowels[ch] ?? '');
  step = 1;
} else if (cfg.cons[ch]) {
  kind = 'c';
  val = cfg.cons[ch] ?? '';
  step = 1;
}

if (!kind) {
  out += word.charAt(i);
  prevCons = false;
  i += 1;
  continue;
}

if (kind === 'c') {
  if (prevCons && cfg.halant && i > 0) out += cfg.halant;
  out += val;
  prevCons = true;
} else {
  out += val;
  prevCons = false;
}
i += step;


}
if (prevCons && cfg.endHalant) out += cfg.halant;
return out;
}

function transliterateLinearWord(word: string, map: Readonly<Record<string, string>>, keepCase: boolean): string {
const lower = word.toLowerCase();
let out = '';
let i = 0;
while (i < lower.length) {
const tri = lower.slice(i, i + 3);
const di = lower.slice(i, i + 2);
const ch = lower.charAt(i);
if (map[tri]) {
out += map[tri];
i += 3;
} else if (map[di]) {
out += map[di];
i += 2;
} else if (map[ch]) {
out += map[ch];
i += 1;
} else {
out += word.charAt(i);
i += 1;
}
}
if (keepCase && out.length > 0 && word.charAt(0) === word.charAt(0).toUpperCase()) {
out = out.charAt(0).toUpperCase() + out.slice(1);
}
return out;
}

function transliterateName(rawName: string, langCode: string): string {
const clean = rawName.trim();
if (!clean) return '';
const base = getBaseLang(langCode);
if (base === 'en') return clean;
if (base === 'hi' || base === 'mr') return clean.split(/\s+/).map((w) => transliterateIndicWord(w, INDIC_SCRIPTS.deva)).join(' ');
if (base === 'bn') return clean.split(/\s+/).map((w) => transliterateIndicWord(w, INDIC_SCRIPTS.bn)).join(' ');
if (base === 'ta') return clean.split(/\s+/).map((w) => transliterateIndicWord(w, INDIC_SCRIPTS.ta)).join(' ');
if (base === 'te') return clean.split(/\s+/).map((w) => transliterateIndicWord(w, INDIC_SCRIPTS.te)).join(' ');
if (base === 'ar') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.ar, false)).join(' ');
if (base === 'ur') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.ur, false)).join(' ');
if (base === 'ru') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.ru, true)).join(' ');
if (base === 'ja') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.ja, false)).join('・');
if (base === 'ko') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.ko, false)).join(' ');
if (base === 'zh') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.zh, false)).join('·');
if (base === 'th') return clean.split(/\s+/).map((w) => transliterateLinearWord(w, LINEAR_SCRIPTS.th, false)).join(' ');
return clean;
}

function buildPoliteAiGreeting(langCode: string, userName: string): string {
const pack = getLangPack(langCode);
const slot = getTimeOfDayKey();
const timeWish = pack[slot];
const localizedName = userName ? transliterateName(userName, langCode) : '';
const opener = pack.hi.toLowerCase() === timeWish.toLowerCase() ? timeWish : ${pack.hi}, ${timeWish};
return ${localizedName ? ${opener}, ${localizedName}!:${opener}!} ${pack.intro};
}

/* ============================================================================
3. DOMAIN DATA (15 MODULES, 5 SLIDES, 10 OFFERS, 8 BRANDS, 6 CARDS, 8 SEALS)
============================================================================ */
const MODULES: readonly ModuleItem[] = [
{ id: 'home', label: 'Home & Offers', group: 'Core Banking' },
{ id: 'accounts', label: 'Accounts & Cards', group: 'Core Banking' },
{ id: 'transfers', label: 'Fund Transfers (IMPS/NEFT/RTGS/UPI)', group: 'Core Banking' },
{ id: 'bills', label: 'Bills & Recharges (BBPS)', group: 'Core Banking' },
{ id: 'deposits', label: 'Fixed Deposits (444-Day FD)', group: 'Wealth & Credit' },
{ id: 'loans', label: 'Loans & EMI Calculator', group: 'Wealth & Credit' },
{ id: 'sip', label: 'Direct SIP Investments', group: 'Wealth & Credit' },
{ id: 'gold', label: '24K Digital Gold Vault', group: 'Wealth & Credit' },
{ id: 'insurance', label: 'Insurance & Demat', group: 'Wealth & Credit' },
{ id: 'tax', label: 'Tax & Form 26AS', group: 'Global & Operations' },
{ id: 'forex', label: 'Forex & Travel', group: 'Global & Operations' },
{ id: 'standing', label: 'Standing Instructions', group: 'Global & Operations' },
{ id: 'beneficiaries', label: 'Beneficiaries', group: 'Global & Operations' },
{ id: 'ledger', label: 'Statements & Spending Analytics', group: 'Insights & Security' },
{ id: 'security', label: 'Zero-Trust Security Controls', group: 'Insights & Security' },
];

const VALID_ROUTE_IDS: ReadonlySet = new Set(MODULES.map((m) => m.id));
function isRouteId(val: string): val is RouteId {
return VALID_ROUTE_IDS.has(val);
}

const HERO_SLIDES: readonly HeroSlide[] = [
{
eyebrow: '24K GOLD LOAN EXPRESS',
title: '24K Gold Loan Express — 8.40% p.a.',
desc: '30-minute instant disbursal with insured bank vaulting and zero hidden foreclosure charges.',
cta: 'Open Loans Hub',
action: 'route:loans',
img: 'https://images.unsplash.com/photo-1610375461246-83df859d849d?auto=format&fit=crop&w=1400&q=85',
backup: 'https://images.unsplash.com/photo-1589758438368-0ad531db3366?auto=format&fit=crop&w=1400&q=85',
},
{
eyebrow: 'SHAMS PLATINUM VISA CREDIT CARD',
title: 'Shams Platinum Visa Credit Card',
desc: '5X Rewards on Emirates & luxury hotels + 12 Domestic & 4 International Priority Pass Lounges/yr.',
cta: 'Explore 6-Tier Cards',
action: 'scroll:shams-cards-section',
img: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=1400&q=85',
backup: 'https://images.unsplash.com/photo-1563013544-824ae1b704d3?auto=format&fit=crop&w=1400&q=85',
},
{
eyebrow: '444-DAY SPECIAL FIXED DEPOSIT',
title: '444-Day Special Fixed Deposit — 7.85% p.a.',
desc: '8.35% p.a. for Senior Citizens | DICGC Insured up to ₹5,00,000 | Instant digital FD booking.',
cta: 'Book 444-Day FD Now',
action: 'route:deposits',
img: 'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?auto=format&fit=crop&w=1400&q=85',
backup: 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=1400&q=85',
},
{
eyebrow: 'DIRECT SIP & 24K DIGITAL GOLD',
title: 'Zero-Commission Direct SIP & 24K Gold',
desc: 'Invest in 1,400+ Direct Mutual Funds with 0% commission or accumulate 99.9% pure certified 24K gold.',
cta: 'Start Direct SIP',
action: 'route:sip',
img: 'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?auto=format&fit=crop&w=1400&q=85',
backup: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1400&q=85',
},
{
eyebrow: 'HOME & CAR LOANS',
title: 'Home Loan (8.35% p.a.) & Car Loans',
desc: 'Fast digital sanction with flexible 30-year tenure and zero processing fee on Mahindra XUV700.',
cta: 'Calculate Loan EMI',
action: 'route:loans',
img: 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=1400&q=85',
backup: 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?auto=format&fit=crop&w=1400&q=85',
},
];

const BANKING_OFFERS: readonly BankingOffer[] = [
{ id: 'bo1', cat: 'Dining & Travel', title: 'Zomato Dining', desc: 'Flat 20% off up to ₹500 on dining out & delivery with Shams Bank Cards.', code: 'SHAMSZOMATO20', partner: 'Zomato', pill: 'FLAT 20% OFF', cta: 'Visit Zomato →', action: 'scroll:shams-cards-section', img: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo2', cat: 'Dining & Travel', title: 'Emirates Airlines', desc: 'Up to ₹12,000 off on international Economy & Business Class bookings.', code: 'SHAMSEMIRATES', partner: 'Emirates', pill: 'UP TO ₹12,000 OFF', cta: 'Visit Emirates →', action: 'scroll:shams-cards-section', img: 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1569154941061-e231b4725ef1?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo3', cat: 'Loans & Auto', title: 'Mahindra XUV700 Car Loan', desc: '8.75% p.a. with Zero Processing Fee & up to 100% on-road financing.', code: 'SHAMSXUV700', partner: 'Mahindra XUV700', pill: '8.75% P.A.', cta: 'Visit Mahindra XUV700 →', action: 'route:loans', img: 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo4', cat: 'Loans & Auto', title: '24K Gold Loan Express', desc: '8.40% p.a. with 30-Min instant disbursal & insured bank vaulting.', code: 'SHAMSGOLD24', partner: '24K Gold Desk', pill: '8.40% P.A.', cta: 'Apply Gold Loan →', action: 'route:loans', img: 'https://images.unsplash.com/photo-1610375461246-83df859d849d?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1589758438368-0ad531db3366?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo5', cat: 'Loans & Auto', title: 'Shams Dream Home Loan', desc: '8.35% p.a. with digital sanction & flexible 30-year repayment tenure.', code: 'SHAMSHOME', partner: 'Home Loans', pill: '8.35% P.A.', cta: 'Check Home EMI →', action: 'route:loans', img: 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo6', cat: 'Cards & EMI', title: 'Shams Platinum Visa Card', desc: '5X Rewards on Emirates & hotels + 12 Domestic & 4 Intl Priority Pass Lounges.', code: 'SHAMSPLATINUM', partner: 'Platinum Visa', pill: '5X + 16 LOUNGES', cta: 'View Card Suite →', action: 'scroll:shams-cards-section', img: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1563013544-824ae1b704d3?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo7', cat: 'Wealth & Gold', title: '444-Day Special FD', desc: '7.85% p.a. Assured (8.35% Senior Citizens), DICGC insured up to ₹5 Lakh.', code: 'SHAMSFD444', partner: 'Term Deposits', pill: '7.85% P.A.', cta: 'Book 444-Day FD →', action: 'route:deposits', img: 'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo8', cat: 'Wealth & Gold', title: 'Zero-Commission Direct SIP', desc: '0% Commission Direct Plans across 1,400+ Mutual Funds starting ₹500/month.', code: 'SHAMSSIP0', partner: 'Shams Wealth', pill: '0% COMMISSION', cta: 'Start Direct SIP →', action: 'route:sip', img: 'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo9', cat: 'Wealth & Gold', title: '24K SafeGold Vault', desc: '99.9% Pure Certified 24K Gold with instant buy/sell & insured vaulting.', code: 'SHAMSVAULT24', partner: 'SafeGold 24K', pill: '99.9% PURE', cta: 'Visit SafeGold →', action: 'route:gold', img: 'https://images.unsplash.com/photo-1610375461369-d613b564f4c4?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1610375461246-83df859d849d?auto=format&fit=crop&w=900&q=80' },
{ id: 'bo10', cat: 'Cards & EMI', title: 'Apple & Flagship No-Cost EMI', desc: 'No-Cost EMI up to 18 Months + Instant Cashback on iPhone, MacBook & iPad.', code: 'SHAMSTECH0', partner: 'Apple India', pill: '18M NO-COST EMI', cta: 'Visit Apple India →', action: 'scroll:shams-cards-section', img: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1491933382434-500287f9b54b?auto=format&fit=crop&w=900&q=80' },
];

const SHOPPING_BRANDS: readonly ShoppingBrand[] = [
{ id: 'sb-nykaa', brand: 'Nykaa & Nykaa Fashion', cat: 'Beauty & Skincare', desc: 'Flat 15% Off luxury skincare, fragrances & curated designer fashion.', code: 'SHAMSNYKAA15', accent: '#9D174D', pill: 'FLAT 15% OFF', img: 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-amazon', brand: 'Amazon India & Fashion', cat: 'Marketplaces', desc: '10% Instant Bank Discount up to ₹1,500 on fashion, watches & essentials.', code: 'SHAMSAMZ10', accent: '#131921', pillBg: '#E5C86F', pillText: '#0B1F3A', pill: '10% UP TO ₹1,500', img: 'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1472851294608-062f824d29cc?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-myntra', brand: 'Myntra', cat: 'Fashion & Apparel', desc: '10% Instant Off + 500 SuperCoins across global apparel & sneakers.', code: 'SHAMSMYNTRA10', accent: '#BE123C', pill: '10% + 500 COINS', img: 'https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1445205170230-053b83016050?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-ajio', brand: 'AJIO & AJIO Luxe', cat: 'Fashion & Apparel', desc: 'Flat ₹1,000 Off on ₹3,999+ across international luxury & designer labels.', code: 'SHAMSAJIO1K', accent: '#1E293B', pill: 'FLAT ₹1,000 OFF', img: 'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-flipkart', brand: 'Flipkart', cat: 'Marketplaces', desc: '10% Instant Off + No-Cost EMI on lifestyle, electronics & appliances.', code: 'SHAMSFLIP10', accent: '#1D4ED8', pillBg: '#FEF08A', pillText: '#0B1F3A', pill: '10% + NO-COST EMI', img: 'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-cliq', brand: 'Tata CLiQ Luxury', cat: 'Ethnic & Luxury', desc: '12% Savings up to ₹3,000 on Swiss watches, handbags & couture.', code: 'SHAMSCLIQ12', accent: '#881337', pill: '12% UP TO ₹3,000', img: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-zara', brand: 'Zara & H&M India', cat: 'Fashion & Apparel', desc: '5X Rewards + ₹600 Cashback on in-store tap-to-pay & online orders.', code: 'SHAMSHIGHST', accent: '#0F172A', pill: '5X + ₹600 BACK', img: 'https://images.unsplash.com/photo-1441984904996-e0b6ba687e04?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?auto=format&fit=crop&w=900&q=80' },
{ id: 'sb-fabindia', brand: 'Fabindia & Manyavar', cat: 'Ethnic & Luxury', desc: 'Flat 15% Off Festive & Ethnic wear across silk kurtas & handlooms.', code: 'SHAMSETHNIC15', accent: '#7F1D1D', pill: 'FLAT 15% OFF', img: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=900&q=80', backup: 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=900&q=80' },
];

const BANK_CARDS: readonly BankCard[] = [
{ id: 'card-rupay', name: 'Shams RuPay Jan-Sanchay Classic', tierLabel: 'Entry-Level', segment: 'Entry & Cashback', network: 'RuPay', masked: '6521 •••• •••• 3104', bg: 'linear-gradient(135deg,#0F766E 0%,#1E3A5F 58%,#061326 100%)', feeText: 'Lifetime Free (₹0)', loungeBadge: '2 Railway Lounges/yr', forex: '3.5%', rewardSummary: '1% UPI Cashback on Groceries & Bills', perks: 'UPI Scan & Pay credit, 1% Fuel waiver', minIncomeText: '₹1.8L / yr' },
{ id: 'card-millennia', name: 'Shams Millennia Cashback', tierLabel: 'Young Professionals', segment: 'Entry & Cashback', network: 'VISA', masked: '4532 •••• •••• 5819', bg: 'linear-gradient(135deg,#1E3A8A 0%,#312E81 55%,#061326 100%)', feeText: '₹499 + GST', loungeBadge: '4 Domestic + 4 Railway', forex: '3.5%', rewardSummary: '5% Cashback on Amazon, Flipkart, Myntra, Nykaa, Zomato', perks: '₹500 Welcome Voucher, No-Cost EMI', minIncomeText: '₹4L / yr' },
{ id: 'card-gold', name: 'Shams Gold Advantage', tierLabel: 'Mid-Tier Family', segment: 'Travel & Lifestyle', network: 'Mastercard', masked: '5412 •••• •••• 6902', bg: 'linear-gradient(135deg,#854D0E 0%,#C59B27 48%,#061326 100%)', feeText: '₹1,499 + GST', loungeBadge: '8 Domestic Lounges/yr', forex: '3.0%', rewardSummary: '4 pts/₹150, 2X Dining & Flights', perks: 'BOGO Movies up to ₹300/mo, 20% Dining', minIncomeText: '₹7.5L / yr' },
{ id: 'card-platinum', name: 'Shams Platinum Visa Travel', tierLabel: 'Affluent Executives', segment: 'Travel & Lifestyle', network: 'VISA Signature', masked: '4532 •••• •••• 7426', bg: 'linear-gradient(135deg,#061326 0%,#122E54 55%,#475569 100%)', feeText: '₹3,500 + GST', loungeBadge: '12 Dom + 4 Intl', forex: '2.0%', rewardSummary: '6 pts/₹150, 5X Emirates & Hotels', perks: '2 Golf Rounds/yr, Priority Pass', minIncomeText: '₹15L / yr' },
{ id: 'card-imperial', name: 'Shams Imperial Signature', tierLabel: 'HNI / Premier', segment: 'HNI & Ultra-Metal', network: 'VISA Infinite', masked: '4916 •••• •••• 8841', bg: 'linear-gradient(135deg,#064E3B 0%,#061326 55%,#78350F 100%)', feeText: '₹10,000 + GST', loungeBadge: 'Unlimited Dom + 12 Intl', forex: '1.5%', rewardSummary: '10 pts/₹150, 10X Luxury & Intl', perks: '6 Golf Rounds, Taj Voucher ₹10K', minIncomeText: '₹30L / yr' },
{ id: 'card-sovereign', name: 'Shams Sovereign Infinite Metal', tierLabel: 'Ultra-HNI Metal', segment: 'HNI & Ultra-Metal', network: 'VISA Infinite Metal', masked: '4895 •••• •••• 9901', bg: 'linear-gradient(135deg,#09090B 0%,#1C1917 48%,#4A3813 100%)', feeText: '₹25,000 + GST', loungeBadge: 'Unlimited Global + VIP', forex: '0% Forex', rewardSummary: '15 pts/₹150, 1:1 AirMiles Transfer', perks: 'Taj Epicure, Unlimited Golf, 0% Forex', minIncomeText: 'Invite-Only / ₹60L+' },
];

const COMPLIANCE_BADGES: readonly { readonly code: string; readonly title: string; readonly sub: string; readonly kind: ComplianceKind }[] = [
{ code: 'RBI', title: 'Reserve Bank of India', sub: 'Banking Regulation', kind: 'rbi' },
{ code: 'DICGC', title: 'Deposit Insurance', sub: 'Insured up to ₹5 Lakh', kind: 'dicgc' },
{ code: 'NPCI • UPI', title: 'National Payments', sub: 'BHIM UPI • RuPay', kind: 'npci' },
{ code: 'PCI DSS v4.0', title: 'Card Data Security', sub: 'Level 1 Compliant', kind: 'pci' },
{ code: 'ISO 27001', title: 'ISO/IEC 27001:2022', sub: 'ISMS Certified', kind: 'iso' },
{ code: 'SEBI', title: 'Securities Board', sub: 'Wealth & Demat', kind: 'sebi' },
{ code: 'IRDAI', title: 'Insurance Authority', sub: 'Bancassurance', kind: 'irdai' },
{ code: 'FIU-IND', title: 'Financial Intelligence', sub: 'PMLA / AML Ready', kind: 'fiu' },
];

const SEARCH_HINTS: readonly string[] = [
'Search modules, cards, offers...',
'Search 444-Day FD (7.85% p.a.)...',
'Search Sovereign Metal Card...',
'Search Zomato & Emirates offers...',
'Search Mahindra XUV700 loan...',
];

/* ============================================================================
4. ERROR BOUNDARY, BRANDED SVGs, SAFE PHOTO & ZERO-RERENDER WIDGETS
============================================================================ */
interface BoundaryProps {
readonly moduleName: string;
readonly children: ReactNode;
}
interface BoundaryState {
readonly hasError: boolean;
readonly message: string;
}

class ModuleErrorBoundary extends Component<BoundaryProps, BoundaryState> {
constructor(props: BoundaryProps) {
super(props);
this.state = { hasError: false, message: '' };
}
static getDerivedStateFromError(error: Error): BoundaryState {
return { hasError: true, message: error.message || 'Module fault' };
}
override componentDidCatch(_error: Error, _info: ErrorInfo): void {
// Isolated fault contained inside module boundary
}
override render(): ReactNode {
if (this.state.hasError) {
return (


{this.props.moduleName} Isolated
{this.state.message}
<button
type="button"
onClick={() => this.setState({ hasError: false, message: '' })}
className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-[#0B1F3A] text-white text-xs font-bold"
>
 Reload Module


);
}
return this.props.children;
}
}

function SBShieldCrest({ size = 38 }: { readonly size?: number }) {
return (





);
}

function AiBotSymbol({ size = 30 }: { readonly size?: number }) {
return (









);
}

function ComplianceEmblem({ kind }: { readonly kind: ComplianceKind }) {
switch (kind) {
case 'rbi':
return (






);
case 'dicgc':
return (




);
case 'npci':
return (






);
case 'pci':
return (






);
case 'iso':
return (






);
case 'sebi':
return (





);
case 'irdai':
return (





);
case 'fiu':
return (





);
}
}

function SafePhoto({
src,
backup,
alt,
className = '',
style,
priority = false,
}: {
readonly src: string;
readonly backup?: string;
readonly alt: string;
readonly className?: string;
readonly style?: CSSProperties;
readonly priority?: boolean;
}) {
const [stage, setStage] = useState<0 | 1 | 2>(0);
const activeSrc = stage === 0 ? src : backup;
const safeSrc = isSafeImageUrl(activeSrc) ? activeSrc : null;

if (stage === 2 || !safeSrc) {
return (
<div className={flex flex-col items-center justify-center bg-gradient-to-br from-[#061326] via-[#0B1F3A] to-[#122E54] text-[#E5C86F] p-4 text-center ${className}}>

{alt}

);
}

return (
<img
src={safeSrc}
alt={alt}
style={style}
className={className}
loading={priority ? 'eager' : 'lazy'}
decoding={priority ? 'sync' : 'async'}
fetchPriority={priority ? 'high' : 'auto'}
referrerPolicy="no-referrer"
onError={() => setStage((s) => (s === 0 && isSafeImageUrl(backup) ? 1 : 2))}
/>
);
}

/ Zero-rerender scroll hairline using DOM ref + rAF. */
function ScrollProgressHairline() {
const barRef = useRef<HTMLDivElement | null>(null);
useEffect(() => {
let rafId = 0;
const syncBar = (): void => {
rafId = 0;
const el = barRef.current;
if (!el) return;
const h = document.documentElement.scrollHeight - window.innerHeight;
el.style.width = ${h > 0 ? Math.min(100, (window.scrollY / h) * 100) : 0}%;
};
const onScroll = (): void => {
if (!rafId) rafId = window.requestAnimationFrame(syncBar);
};
window.addEventListener('scroll', onScroll, { passive: true });
syncBar();
return () => {
window.removeEventListener('scroll', onScroll);
if (rafId) window.cancelAnimationFrame(rafId);
};
}, []);
return (
<div
ref={barRef}
className="fixed top-0 left-0 h-[3px] z-50 bg-gradient-to-r from-[#9A7716] via-[#C59B27] to-[#E5C86F]"
style={{ width: '0%' }}
aria-hidden="true"
/>
);
}

/ Isolated rotating search hint (pauses when tab hidden). */
function RotatingSearchHint({ fallback }: { readonly fallback?: string }) {
const [idx, setIdx] = useState(0);
useEffect(() => {
const id = window.setInterval(() => {
if (document.hidden) return;
setIdx((i) => (i + 1) % SEARCH_HINTS.length);
}, 3200);
return () => window.clearInterval(id);
}, []);
return {fallback ?? SEARCH_HINTS[idx]};
}

/ Desktop + Mobile Touch 3D Left-Right Hand-Held Tilt Card (Zero React Re-Renders via DOM Ref + rAF). */
const TiltBankCard = memo(function TiltBankCard({
card,
holderName,
}: {
readonly card: BankCard;
readonly holderName: string;
}) {
const tileRef = useRef<HTMLDivElement | null>(null);
const sheenRef = useRef<HTMLDivElement | null>(null);
const rafRef = useRef(0);
const pendingRef = useRef<string | null>(null);

const scheduleTilt = useCallback((transform: string, sheenOpacity: string) => {
pendingRef.current = transform;
if (sheenRef.current) sheenRef.current.style.opacity = sheenOpacity;
if (!rafRef.current) {
rafRef.current = window.requestAnimationFrame(() => {
rafRef.current = 0;
if (tileRef.current && pendingRef.current) {
tileRef.current.style.transform = pendingRef.current;
}
});
}
}, []);

const applyFromCoords = useCallback(
(clientX: number, clientY: number) => {
const el = tileRef.current;
if (!el) return;
const rect = el.getBoundingClientRect();
if (!rect.width || !rect.height) return;
const nx = Math.max(0, Math.min(1, (clientX - rect.left) / rect.width));
const ny = Math.max(0, Math.min(1, (clientY - rect.top) / rect.height));
const rotY = (nx - 0.5) * 28;
const rotX = (0.5 - ny) * 14;
const shiftX = (nx - 0.5) * 12;
scheduleTilt(
perspective(900px) translateX(${shiftX.toFixed(1)}px) rotateX(${rotX.toFixed(2)}deg) rotateY(${rotY.toFixed(2)}deg) scale(1.03),
'1'
);
},
[scheduleTilt]
);

const resetTilt = useCallback(() => {
scheduleTilt('perspective(900px) translateX(0px) rotateX(0deg) rotateY(0deg) scale(1)', '0');
}, [scheduleTilt]);

useEffect(() => {
return () => {
if (rafRef.current) window.cancelAnimationFrame(rafRef.current);
};
}, []);

return (
<div
ref={tileRef}
onPointerDown={(e: PointerEvent) => applyFromCoords(e.clientX, e.clientY)}
onPointerMove={(e: PointerEvent) => applyFromCoords(e.clientX, e.clientY)}
onPointerUp={resetTilt}
onPointerCancel={resetTilt}
onPointerLeave={resetTilt}
onTouchMove={(e: TouchEvent) => {
const touch = e.touches[0];
if (touch) applyFromCoords(touch.clientX, touch.clientY);
}}
onTouchEnd={resetTilt}
onTouchCancel={resetTilt}
style={{
background: card.bg,
transform: 'perspective(900px) translateX(0px) rotateX(0deg) rotateY(0deg) scale(1)',
transformStyle: 'preserve-3d',
transition: 'transform 160ms cubic-bezier(0.22, 1, 0.36, 1)',
willChange: 'transform',
}}
className="relative aspect-[1.586/1] w-full rounded-2xl p-4 sm:p-5 text-white flex flex-col justify-between overflow-hidden shadow-xl border border-white/25 select-none cursor-pointer"
>

<div
ref={sheenRef}
className="pointer-events-none absolute inset-0 opacity-0 transition-opacity duration-200"
style={{ background: 'linear-gradient(115deg, transparent 20%, rgba(255,255,255,0.22) 50%, transparent 80%)' }}
/>

SHAMS BANK & CO.
{card.tierLabel}

<div
className="relative z-10 w-10 h-7 rounded-md border border-white/50"
style={{ background: 'linear-gradient(135deg,#FEF08A 0%,#D4AF37 50%,#92400E 100%)' }}
/>


{card.masked}
{holderName}

{card.network}


);
});

/* ============================================================================
5. ANIMATED LIQUID-MORPH LOGIN & CREATE ACCOUNT GATE (PASSWORD: 1234)
============================================================================ */
function LiquidAuthGate({
demoAccounts,
onAddAccount,
onLogin,
onToast,
}: {
readonly demoAccounts: readonly DemoAccountRecord[];
readonly onAddAccount: (acc: DemoAccountRecord) => void;
readonly onLogin: (user: AuthUser, method: string) => void;
readonly onToast: (msg: string) => void;
}) {
const [isSignup, setIsSignup] = useState(false);
const [siName, setSiName] = useState('');
const [siPass, setSiPass] = useState('');
const [siShow, setSiShow] = useState(false);
const [siMsg, setSiMsg] = useState('');
const [siOk, setSiOk] = useState(false);

const [suName, setSuName] = useState('');
const [suEmail, setSuEmail] = useState('');
const [suPass, setSuPass] = useState('');
const [suShow, setSuShow] = useState(false);
const [suMsg, setSuMsg] = useState('');

const shellRef = useRef<HTMLDivElement | null>(null);
const canvasRef = useRef<HTMLCanvasElement | null>(null);
const targetRef = useRef(0);

useEffect(() => {
targetRef.current = isSignup ? 1 : 0;
}, [isSignup]);

useEffect(() => {
const canvas = canvasRef.current;
const shell = shellRef.current;
if (!canvas || !shell) return;
const ctx = canvas.getContext('2d');
if (!ctx) return;

let rafId = 0;
let progress = targetRef.current;
let wavePhase = 0;
let lastW = 0;
let lastH = 0;
const dpr = Math.min(window.devicePixelRatio || 1, 2);

const syncSize = (): void => {
  const r = shell.getBoundingClientRect();
  const rw = Math.round(r.width);
  const rh = Math.round(r.height);
  if (rw <= 0 || rh <= 0 || (rw === lastW && rh === lastH)) return;
  lastW = rw;
  lastH = rh;
  canvas.width = Math.round(rw * dpr);
  canvas.height = Math.round(rh * dpr);
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
};

window.addEventListener('resize', syncSize);
syncSize();

const tick = (): void => {
  if (!document.hidden) {
    syncSize();
    if (lastW > 1 && lastH > 1) {
      ctx.clearRect(0, 0, lastW, lastH);
      const tgt = targetRef.current;
      progress += (tgt - progress) * 0.085;
      if (Math.abs(tgt - progress) < 0.001) progress = tgt;
      wavePhase += 0.035;
      const str = Math.sin(progress * Math.PI);
      const edge = lastW * (0.48 + 0.04 * progress);
      const grad = ctx.createLinearGradient(0, 0, lastW, lastH);
      grad.addColorStop(0, '#061326');
      grad.addColorStop(0.55, '#0B1F3A');
      grad.addColorStop(1, '#122E54');
      ctx.fillStyle = grad;
      ctx.beginPath();
      const steps = 32;
      const dy = lastH / steps;
      if (progress < 0.5) {
        ctx.moveTo(0, 0);
        for (let i = 0; i <= steps; i += 1) {
          const t = i / steps;
          ctx.lineTo(edge - Math.sin(t * Math.PI) * 54 + Math.sin(t * 7 + wavePhase) * (10 + str * 38) + progress * lastW * 0.14, i * dy);
        }
        ctx.lineTo(0, lastH);
      } else {
        ctx.moveTo(lastW, 0);
        for (let i = 0; i <= steps; i += 1) {
          const t = i / steps;
          ctx.lineTo(lastW - edge + Math.sin(t * Math.PI) * 54 - Math.sin(t * 7 + wavePhase) * (10 + str * 38) - (1 - progress) * lastW * 0.14, i * dy);
        }
        ctx.lineTo(lastW, lastH);
      }
      ctx.closePath();
      ctx.fill();
      ctx.strokeStyle = 'rgba(229, 200, 111, 0.45)';
      ctx.lineWidth = 2;
      ctx.stroke();
    }
  }
  rafId = window.requestAnimationFrame(tick);
};
rafId = window.requestAnimationFrame(tick);

return () => {
  window.removeEventListener('resize', syncSize);
  if (rafId) window.cancelAnimationFrame(rafId);
};


}, []);

const handleSignIn = (e: FormEvent): void => {
e.preventDefault();
const entered = siName.trim().replace(/\s+/g, ' ').slice(0, 60);
const pass = siPass.trim();
setSiOk(false);
if (entered.length < 2) {
setSiMsg('Please enter your name (at least 2 characters).');
return;
}
const matched = demoAccounts.find(
(a) => (a.name.toLowerCase() === entered.toLowerCase() || a.email.toLowerCase() === entered.toLowerCase()) && timingSafeEqual(a.pass, pass)
);
if (!timingSafeEqual(pass, '1234') && !matched) {
setSiMsg('Invalid password. Please enter 1234 to sign in.');
return;
}
const finalName = matched ? matched.name : entered;
const slug = finalName.toLowerCase().replace(/[^a-z0-9]+/g, '.') || 'guest';
onLogin({ name: finalName, email: matched ? matched.email : ${slug}@shamsbank.demo }, 'Password');
};

const handleSignUp = (e: FormEvent): void => {
e.preventDefault();
const n = suName.trim().replace(/\s+/g, ' ').slice(0, 60);
const em = suEmail.trim().toLowerCase();
const pw = suPass.trim();
if (n.length < 2) {
setSuMsg('Please enter your full name.');
return;
}
if (!/^[^\s@]+@[^\s@]+.[^\s@]+$/.test(em)) {
setSuMsg('Please enter a valid email address.');
return;
}
if (pw.length < 4) {
setSuMsg('Password must be at least 4 characters.');
return;
}
if (demoAccounts.some((a) => a.email.toLowerCase() === em)) {
setSuMsg('Account already exists. Please sign in.');
return;
}
onAddAccount({ name: n, email: em, pass: pw });
setSiName(n);
setSiPass('');
setSuMsg('');
setIsSignup(false);
setSiOk(true);
setSiMsg(Account created for ${n}! Enter 1234 or your password to sign in.);
onToast(Account created for ${n}!);
};

return (


{/* Mobile Brand Header */}




Shams Bank & Co.
Trust • Heritage • Digital


Demo


    {/* Desktop Liquid Canvas */}
    <div className="hidden md:block absolute inset-0 z-10 pointer-events-none" aria-hidden="true">
      <canvas ref={canvasRef} className="w-full h-full block" />
    </div>

    {/* Left Wave Copy (Sign In) */}
    <section
      className={`hidden md:flex absolute inset-y-0 left-0 w-[44%] p-9 flex-col justify-between text-white z-20 transition-all duration-500 ${
        isSignup ? 'opacity-0 -translate-x-6 pointer-events-none' : 'opacity-100 translate-x-0'
      }`}
    >
      <div className="flex items-center gap-3">
        <SBShieldCrest size={38} />
        <div>
          <div className="font-serif text-lg font-bold leading-tight">Shams Bank &amp; Co.</div>
          <div className="text-[9.5px] font-bold tracking-[0.18em] text-[#E5C86F] uppercase">Private Banking Portal</div>
        </div>
      </div>
      <div>
        <h2 className="font-serif text-4xl font-bold mb-2">WELCOME BACK</h2>
        <p className="text-[11px] font-extrabold uppercase tracking-[0.14em] text-[#E5C86F] mb-3">Your Wealth &amp; Cards, In One Place</p>
        <p className="text-xs text-slate-200/90 leading-relaxed max-w-[270px]">
          Accounts, 444-Day Special FD, 6-tier metallic cards, and instant transfers ready right where you left them.
        </p>
      </div>
      <div className="text-[10px] text-slate-300/80">Interactive Demo • Vite 8 + React 19 Portal</div>
    </section>

    {/* Right Wave Copy (Create Account) */}
    <section
      className={`hidden md:flex absolute inset-y-0 right-0 w-[44%] p-9 flex-col justify-between text-white text-right z-20 transition-all duration-500 ${
        isSignup ? 'opacity-100 translate-x-0' : 'opacity-0 translate-x-6 pointer-events-none'
      }`}
    >
      <div className="flex items-center justify-end gap-3">
        <div>
          <div className="font-serif text-lg font-bold leading-tight">Shams Bank &amp; Co.</div>
          <div className="text-[9.5px] font-bold tracking-[0.18em] text-[#E5C86F] uppercase">Open Digital Account</div>
        </div>
        <SBShieldCrest size={38} />
      </div>
      <div>
        <h2 className="font-serif text-4xl font-bold mb-2">HELLO, FRIEND</h2>
        <p className="text-[11px] font-extrabold uppercase tracking-[0.14em] text-[#E5C86F] mb-3">Start Your Private Banking Journey</p>
        <p className="text-xs text-slate-200/90 leading-relaxed max-w-[270px] ml-auto">
          Create your demo profile in under a minute — explore Direct SIPs, 24K Gold Vault, and real partner offers.
        </p>
      </div>
      <div className="text-[10px] text-slate-300/80">No credit card required • Demo UI Only</div>
    </section>

    {/* Sign In Form */}
    <form
      onSubmit={handleSignIn}
      noValidate
      className={`md:absolute md:inset-y-0 md:right-0 md:w-[52%] p-6 sm:p-10 flex flex-col justify-center transition-all duration-500 ${
        isSignup ? 'hidden md:flex md:opacity-0 md:translate-x-7 md:pointer-events-none' : 'flex opacity-100 translate-x-0 z-10'
      }`}
    >
      <div className="mb-4">
        <h1 className="font-serif text-3xl font-bold text-[#0B1F3A] mb-1">Sign in</h1>
        <p className="text-xs text-[#5B6472]">
          Enter your name and password{' '}
          <code className="font-mono font-bold text-[#0B1F3A] bg-[#FEF9E7] px-1.5 py-0.5 rounded border border-[#C59B27]/40">1234</code>{' '}
          to enter your personalized portal.
        </p>
      </div>
      <div className="space-y-3">
        <div>
          <label htmlFor="si-name" className="block text-[11px] font-bold text-[#0B1F3A] mb-1">Your Name</label>
          <input
            id="si-name"
            type="text"
            autoComplete="name"
            value={siName}
            onChange={(e) => setSiName(e.target.value)}
            placeholder="Enter your name (e.g. Rahul Sharma)"
            className="w-full h-11 px-3.5 rounded-xl border border-[#0B1F3A]/15 bg-white text-sm text-[#0B1F3A] focus:outline-none focus:border-[#C59B27]"
            required
          />
        </div>
        <div>
          <label htmlFor="si-pass" className="block text-[11px] font-bold text-[#0B1F3A] mb-1">Password (1234)</label>
          <div className="relative">
            <input
              id="si-pass"
              type={siShow ? 'text' : 'password'}
              autoComplete="off"
              value={siPass}
              onChange={(e) => setSiPass(e.target.value)}
              placeholder="Enter password (1234)"
              className="w-full h-11 pl-3.5 pr-16 rounded-xl border border-[#0B1F3A]/15 bg-white text-sm text-[#0B1F3A] focus:outline-none focus:border-[#C59B27]"
              required
            />
            <button
              type="button"
              onClick={() => setSiShow((v) => !v)}
              className="absolute right-3 top-1/2 -translate-y-1/2 text-[11px] font-extrabold text-[#8B6A12]"
            >
              {siShow ? 'Hide' : 'Show'}
            </button>
          </div>
        </div>
        {siMsg && (
          <p role="alert" className={`text-xs font-semibold ${siOk ? 'text-emerald-700' : 'text-rose-600'}`}>
            {siMsg}
          </p>
        )}
        <button type="submit" className="elite-focus w-full h-11 rounded-xl bg-[#0B1F3A] hover:bg-[#122E54] text-white text-sm font-bold shadow-md transition">
          Sign in
        </button>
        <div className="flex items-center gap-3 text-[11px] text-slate-400">
          <span className="h-px flex-1 bg-slate-200" />
          <span>or</span>
          <span className="h-px flex-1 bg-slate-200" />
        </div>
        <button
          type="button"
          onClick={() => {
            const typed = siName.trim().replace(/\s+/g, ' ').slice(0, 60);
            const finalName = typed.length >= 2 ? typed : 'Valued Guest';
            const slug = finalName.toLowerCase().replace(/[^a-z0-9]+/g, '.') || 'guest';
            onLogin({ name: finalName, email: `${slug}@shamsbank.demo` }, 'Passkey');
          }}
          className="elite-focus w-full h-11 rounded-xl border border-[#0B1F3A]/20 bg-white hover:border-[#C59B27] hover:bg-[#FEF9E7] text-[#0B1F3A] text-xs font-extrabold inline-flex items-center justify-center gap-2 transition"
        >
          <Fingerprint className="w-4 h-4 text-[#8B6A12]" /> Sign in with a Passkey
        </button>
        <p className="text-center text-xs text-[#5B6472] pt-1">
          Don&apos;t have an account?{' '}
          <button
            type="button"
            onClick={() => {
              setIsSignup(true);
              setSiMsg('');
            }}
            className="font-extrabold text-[#0B1F3A] underline decoration-[#C59B27] underline-offset-2 ml-1"
          >
            Create account
          </button>
        </p>
      </div>
    </form>

    {/* Create Account Form */}
    <form
      onSubmit={handleSignUp}
      noValidate
      className={`md:absolute md:inset-y-0 md:left-0 md:w-[52%] p-6 sm:p-10 flex flex-col justify-center transition-all duration-500 ${
        isSignup ? 'flex opacity-100 translate-x-0 z-10' : 'hidden md:flex md:opacity-0 md:-translate-x-7 md:pointer-events-none'
      }`}
    >
      <div className="mb-4">
        <h1 className="font-serif text-3xl font-bold text-[#0B1F3A] mb-1">Create account</h1>
        <p className="text-xs text-[#5B6472]">It takes a minute. No credit card required.</p>
      </div>
      <div className="space-y-3">
        <div>
          <label htmlFor="su-name" className="block text-[11px] font-bold text-[#0B1F3A] mb-1">Full Name</label>
          <input
            id="su-name"
            type="text"
            value={suName}
            onChange={(e) => setSuName(e.target.value)}
            placeholder="Shams Tabrez"
            className="w-full h-11 px-3.5 rounded-xl border border-[#0B1F3A]/15 bg-white text-sm text-[#0B1F3A] focus:outline-none focus:border-[#C59B27]"
            required
          />
        </div>
        <div>
          <label htmlFor="su-email" className="block text-[11px] font-bold text-[#0B1F3A] mb-1">Work / Personal Email</label>
          <input
            id="su-email"
            type="email"
            value={suEmail}
            onChange={(e) => setSuEmail(e.target.value)}
            placeholder="you@example.com"
            className="w-full h-11 px-3.5 rounded-xl border border-[#0B1F3A]/15 bg-white text-sm text-[#0B1F3A] focus:outline-none focus:border-[#C59B27]"
            required
          />
        </div>
        <div>
          <label htmlFor="su-pass" className="block text-[11px] font-bold text-[#0B1F3A] mb-1">Create Password</label>
          <div className="relative">
            <input
              id="su-pass"
              type={suShow ? 'text' : 'password'}
              autoComplete="new-password"
              value={suPass}
              onChange={(e) => setSuPass(e.target.value)}
              placeholder="Min. 4 characters (or 1234)"
              className="w-full h-11 pl-3.5 pr-16 rounded-xl border border-[#0B1F3A]/15 bg-white text-sm text-[#0B1F3A] focus:outline-none focus:border-[#C59B27]"
              required
            />
            <button
              type="button"
              onClick={() => setSuShow((v) => !v)}
              className="absolute right-3 top-1/2 -translate-y-1/2 text-[11px] font-extrabold text-[#8B6A12]"
            >
              {suShow ? 'Hide' : 'Show'}
            </button>
          </div>
        </div>
        {suMsg && <p role="alert" className="text-xs font-semibold text-rose-600">{suMsg}</p>}
        <button type="submit" className="elite-focus w-full h-11 rounded-xl elite-gold-btn text-[#061326] text-sm font-extrabold transition">
          Create account
        </button>
        <p className="text-center text-xs text-[#5B6472] pt-1">
          Already have an account?{' '}
          <button
            type="button"
            onClick={() => {
              setIsSignup(false);
              setSuMsg('');
            }}
            className="font-extrabold text-[#0B1F3A] underline decoration-[#C59B27] underline-offset-2 ml-1"
          >
            Sign in
          </button>
        </p>
      </div>
    </form>
  </main>
</div>


);
}

/* ============================================================================
6. SHAMS AI CONCIERGE CHATBOT (VOICE + TEXT + TIMEZONE + 24+ WORLD LANGUAGES)
============================================================================ */
function ShamsAiConcierge({
siteLang,
userName,
savingsPaise,
currentPaise,
fdPaise,
cardFrozen,
onFreezeCard,
onNavigate,
onScrollTo,
onOpenCare,
onLockVault,
onToast,
t,
}: {
readonly siteLang: string;
readonly userName: string;
readonly savingsPaise: Paise;
readonly currentPaise: Paise;
readonly fdPaise: Paise;
readonly cardFrozen: boolean;
readonly onFreezeCard: () => void;
readonly onNavigate: (r: RouteId) => void;
readonly onScrollTo: (id: string) => void;
readonly onOpenCare: () => void;
readonly onLockVault: () => void;
readonly onToast: (msg: string) => void;
readonly t: (key: UiKey) => string;
}) {
const [open, setOpen] = useState(false);
const [helpDismissed, setHelpDismissed] = useState(false);
const [aiLang, setAiLang] = useState(siteLang);
const [voiceReply, setVoiceReply] = useState(true);
const [listening, setListening] = useState(false);
const [speakingId, setSpeakingId] = useState<string | null>(null);
const [inputVal, setInputVal] = useState('');
const [messages, setMessages] = useState<AiMessage[]>(() => [
{ id: 'ai-welcome', role: 'bot', text: buildPoliteAiGreeting(siteLang, userName), action: null },
]);

const recRef = useRef<SpeechRecognitionLike | null>(null);
const scrollRef = useRef<HTMLDivElement | null>(null);

/* Sync AI language when global website header language changes */
useEffect(() => {
setAiLang(siteLang);
setMessages((prev) => {
const greeting = buildPoliteAiGreeting(siteLang, userName);
if (prev.length <= 1) return [{ id: ai-w-${Date.now()}, role: 'bot', text: greeting, action: null }];
return [...prev, { id: ai-l-${Date.now()}, role: 'bot', text: greeting, action: null }];
});
}, [siteLang, userName]);

useEffect(() => {
if (scrollRef.current) scrollRef.current.scrollTop = scrollRef.current.scrollHeight;
}, [messages, open]);

const stopSpeech = useCallback(() => {
try {
if (typeof window !== 'undefined' && typeof window.speechSynthesis !== 'undefined') {
window.speechSynthesis.cancel();
}
} catch {
// Ignore speech synthesis errors
}
setSpeakingId(null);
}, []);

const stopVoiceInput = useCallback(() => {
try {
recRef.current?.stop();
} catch {
// Ignore stop errors
}
recRef.current = null;
setListening(false);
}, []);

useEffect(() => {
return () => {
stopSpeech();
stopVoiceInput();
};
}, [stopSpeech, stopVoiceInput]);

const speakText = useCallback(
(text: string, msgId: string) => {
if (speakingId === msgId) {
stopSpeech();
return;
}
stopSpeech();
try {
if (typeof window === 'undefined' || typeof window.speechSynthesis === 'undefined') return;
const utt = new SpeechSynthesisUtterance(text.replace(/[*#_`]/g, '').slice(0, 420));
utt.lang = aiLang;
utt.rate = 1.02;
utt.onend = () => setSpeakingId((cur) => (cur === msgId ? null : cur));
utt.onerror = () => setSpeakingId((cur) => (cur === msgId ? null : cur));
setSpeakingId(msgId);
window.speechSynthesis.speak(utt);
} catch {
setSpeakingId(null);
}
},
[aiLang, speakingId, stopSpeech]
);

const resolveProblem = useCallback(
(query: string): { text: string; action: AiAction | null } => {
const q = query.toLowerCase();
const locName = transliterateName(userName, aiLang);
if (/freeze|block|lost|stolen|fraud/.test(q)) {
return {
text: ${locName}, for immediate protection you can freeze your card right here or call our 24×7 Toll-Free desk (1800-108-7426) or National Cybercrime Helpline (1930).,
action: {
label: cardFrozen ? 'Open Card Controls →' : 'Freeze Card Instantly',
run: () => {
if (!cardFrozen) onFreezeCard();
else onNavigate('accounts');
},
},
};
}
if (/balance|account|paisa|kitna/.test(q)) {
return {
text: Savings A/C (•••• 9174): ${formatINR(savingsPaise)} • Current A/C: ${formatINR(currentPaise)} • 444-Day Special FD: ${formatINR(fdPaise)}.,
action: { label: 'Open Accounts & Cards →', run: () => onNavigate('accounts') },
};
}
if (/transfer|send|upi|neft|imps|rtgs/.test(q)) {
return {
text: 'Send money 24×7 via IMPS, NEFT, RTGS (min ₹2,00,000), or UPI from Fund Transfers.',
action: { label: 'Open Fund Transfers →', run: () => onNavigate('transfers') },
};
}
if (/fd|deposit|444|interest/.test(q)) {
return {
text: 'Our 444-Day Special FD earns 7.85% p.a. (8.35% p.a. for Senior Citizens), DICGC insured up to ₹5,00,000.',
action: { label: 'Book 444-Day FD →', run: () => onNavigate('deposits') },
};
}
if (/card|credit|lounge|metal/.test(q)) {
return {
text: 'Compare 6 metallic card tiers from RuPay Classic (Lifetime Free) to Sovereign Infinite Metal (0% Forex & Unlimited Global Lounges).',
action: { label: 'View 6-Tier Cards →', run: () => onScrollTo('shams-cards-section') },
};
}
if (/zomato|nykaa|amazon|myntra|offer|shop|discount/.test(q)) {
return {
text: 'Enjoy Flat 20% off Zomato (SHAMSZOMATO20), Emirates savings, and official store offers across Nykaa, Amazon, Myntra, AJIO, Flipkart, Tata CLiQ, Zara & Fabindia.',
action: { label: 'Explore Shopping Lounge →', run: () => onScrollTo('shopping-lounge-sec') },
};
}
if (/lock|vault|logout/.test(q)) {
return {
text: 'You can lock your Security Vault (Demo MPIN: 1234) or log out anytime from the Header or Hamburger Menu.',
action: { label: 'Lock Security Vault', run: onLockVault },
};
}
return {
text: Hi ${locName}! I can help you check balances, send transfers, book a 7.85% 444-Day FD, compare 6-tier metallic cards, explore Zomato & Shopping offers, or freeze a lost card.,
action: { label: 'Open 24×7 Customer Care →', run: onOpenCare },
};
},
[aiLang, cardFrozen, currentPaise, fdPaise, onFreezeCard, onLockVault, onNavigate, onOpenCare, onScrollTo, savingsPaise, userName]
);

const sendQuery = useCallback(
(raw: string) => {
const q = raw.trim();
if (!q) return;
stopSpeech();
setInputVal('');
const res = resolveProblem(q);
const botId = b-${Date.now()};
setMessages((prev) => [
...prev.slice(-38),
{ id: u-${Date.now()}, role: 'user', text: q, action: null },
{ id: botId, role: 'bot', text: res.text, action: res.action },
]);
if (voiceReply) speakText(res.text, botId);
},
[resolveProblem, speakText, stopSpeech, voiceReply]
);

const toggleVoiceInput = (): void => {
if (listening) {
stopVoiceInput();
return;
}
const win = window as unknown as { SpeechRecognition?: SpeechRecognitionCtor; webkitSpeechRecognition?: SpeechRecognitionCtor };
const Ctor = win.SpeechRecognition ?? win.webkitSpeechRecognition;
if (!Ctor) {
onToast('Voice input is not supported in this browser. Please type your question.');
return;
}
stopSpeech();
try {
const rec = new Ctor();
recRef.current = rec;
rec.lang = aiLang;
rec.interimResults = true;
rec.maxAlternatives = 1;
setListening(true);
let finalStr = '';
rec.onresult = (ev) => {
let interim = '';
for (let i = ev.resultIndex; i < ev.results.length; i += 1) {
const item = ev.results[i];
const text = item?.[0]?.transcript ?? '';
if (item?.isFinal) finalStr += ${text} ;
else interim += text;
}
setInputVal(${finalStr}${interim}.trim());
};
rec.onerror = () => {
stopVoiceInput();
onToast('Mic permission needed or no speech detected. Try again or type.');
};
rec.onend = () => {
const spoken = finalStr.trim();
stopVoiceInput();
if (spoken) sendQuery(spoken);
};
rec.start();
} catch {
stopVoiceInput();
onToast('Unable to start microphone right now.');
}
};

const pack = getLangPack(aiLang);
const tzLabel = getUserTimeZone().split('/').pop()?.replace(/_/g, ' ') ?? 'Local';

return (

{open ? (





Shams AI Concierge


Voice & Text • {tzLabel}




<select
aria-label="AI Concierge Language"
value={aiLang}
onChange={(e) => {
const next = e.target.value;
setAiLang(next);
stopSpeech();
stopVoiceInput();
setMessages((prev) => [
...prev,
{ id: al-${Date.now()}, role: 'bot', text: buildPoliteAiGreeting(next, userName), action: null },
]);
}}
className="max-w-[84px] h-7 px-1.5 rounded-lg bg-white/10 border border-[#E5C86F]/40 text-[10px] font-bold text-[#E5C86F] focus:outline-none cursor-pointer"
>
{WORLD_LANGUAGES.map((l) => (

{l.short} • {l.label}

))}

<button
type="button"
aria-label={voiceReply ? 'Mute voice reply' : 'Unmute voice reply'}
onClick={() => {
setVoiceReply((v) => {
if (v) stopSpeech();
return !v;
});
}}
className="w-7 h-7 rounded-lg bg-white/10 text-[#E5C86F] flex items-center justify-center"
>
{voiceReply ?  : }

<button
type="button"
aria-label="Close AI Chat"
onClick={() => {
stopSpeech();
stopVoiceInput();
setOpen(false);
}}
className="w-7 h-7 rounded-lg hover:bg-white/15 flex items-center justify-center"
>





      <div ref={scrollRef} aria-live="polite" className="flex-1 overflow-y-auto p-3.5 space-y-3 bg-[#FAF7F0]">
        {messages.map((m) => {
          const isUser = m.role === 'user';
          const isSpeaking = speakingId === m.id;
          return (
            <div key={m.id} className={`flex flex-col ${isUser ? 'items-end' : 'items-start'}`}>
              <div
                className={`max-w-[86%] rounded-2xl px-3.5 py-2.5 text-xs leading-relaxed shadow-sm ${
                  isUser ? 'bg-[#0B1F3A] text-white rounded-br-sm' : 'bg-white text-[#0B1F3A] border border-[#C59B27]/30 rounded-bl-sm'
                }`}
              >
                <div>{m.text}</div>
                {!isUser && (
                  <div className="mt-2 pt-1.5 border-t border-slate-100 flex flex-wrap items-center justify-between gap-2">
                    <button
                      type="button"
                      onClick={() => speakText(m.text, m.id)}
                      className={`text-[10.5px] font-extrabold ${isSpeaking ? 'text-rose-600' : 'text-[#8B6A12] hover:text-[#0B1F3A]'}`}
                    >
                      {isSpeaking ? '■ Stop Audio' : '🔊 Listen'}
                    </button>
                    {m.action && (
                      <button
                        type="button"
                        onClick={() => {
                          setOpen(false);
                          m.action?.run();
                        }}
                        className="px-2.5 py-1 rounded-lg bg-[#0B1F3A] hover:bg-[#122E54] text-[#E5C86F] text-[10px] font-bold"
                      >
                        {m.action.label}
                      </button>
                    )}
                  </div>
                )}
              </div>
            </div>
          );
        })}
      </div>

      <div className="px-3 py-2 bg-white border-t border-slate-100 flex overflow-x-auto no-scrollbar gap-1.5">
        {['Check my balance', '444-Day FD rate', 'Best Credit Card', 'Zomato & Shopping offers', 'Freeze my card'].map((qp) => (
          <button
            key={qp}
            type="button"
            onClick={() => sendQuery(qp)}
            className="shrink-0 px-2.5 py-1 rounded-full bg-[#FAF7F0] hover:bg-[#FEF7E0] border border-[#C59B27]/35 text-[10.5px] font-bold text-[#0B1F3A]"
          >
            {qp}
          </button>
        ))}
      </div>

      <form
        onSubmit={(e) => {
          e.preventDefault();
          sendQuery(inputVal);
        }}
        className="p-2.5 bg-white border-t border-slate-200 flex items-center gap-2"
      >
        <button
          type="button"
          aria-label={listening ? 'Stop voice input' : 'Start voice input'}
          onClick={toggleVoiceInput}
          className={`elite-focus w-10 h-10 rounded-xl flex items-center justify-center shrink-0 transition ${
            listening ? 'bg-rose-600 text-white shadow-md' : 'bg-[#FAF7F0] hover:bg-[#FEF7E0] border border-[#C59B27]/45 text-[#0B1F3A]'
          }`}
        >
          {listening ? <MicOff className="w-4 h-4" /> : <Mic className="w-4 h-4" />}
        </button>
        <input
          type="text"
          aria-label="Message Shams AI Concierge"
          value={inputVal}
          onChange={(e) => setInputVal(e.target.value)}
          placeholder={listening ? 'Listening... speak in any language' : pack.ph}
          className="flex-1 h-10 px-3 rounded-xl border border-[#0B1F3A]/15 bg-white text-xs text-[#0B1F3A] focus:outline-none focus:border-[#C59B27]"
        />
        <button
          type="submit"
          aria-label="Send message"
          className="elite-focus h-10 px-3.5 rounded-xl elite-gold-btn text-[#061326] text-xs font-extrabold inline-flex items-center gap-1 shrink-0"
        >
          <Send className="w-3.5 h-3.5" />
        </button>
      </form>
    </section>
  ) : (
    !helpDismissed && (
      <div className="flex items-center gap-2 pl-3.5 pr-2 py-2 rounded-2xl bg-[#0B1F3A] text-white border border-[#E5C86F]/65 shadow-xl">
        <button type="button" onClick={() => setOpen(true)} className="text-left flex items-center gap-2">
          <span className="w-2 h-2 rounded-full bg-emerald-400 shrink-0" />
          <div>
            <div className="text-[9.5px] font-extrabold uppercase tracking-[0.14em] text-[#E5C86F] leading-none mb-0.5">{t('helpLabel')}</div>
            <div className="text-xs font-bold text-white leading-tight">{t('helpPrompt')}</div>
          </div>
        </button>
        <button
          type="button"
          aria-label="Dismiss help prompt"
          onClick={() => setHelpDismissed(true)}
          className="w-5 h-5 rounded-full hover:bg-white/15 text-[10px] text-slate-300 flex items-center justify-center"
        >
          ✕
        </button>
      </div>
    )
  )}

  <button
    type="button"
    aria-label={open ? 'Minimize Shams AI Concierge' : 'Open Shams AI Concierge'}
    onClick={() => {
      setOpen((v) => {
        if (v) {
          stopSpeech();
          stopVoiceInput();
        }
        return !v;
      });
    }}
    className="elite-focus w-14 h-14 rounded-full bg-gradient-to-br from-[#061326] via-[#0B1F3A] to-[#122E54] border-2 border-[#E5C86F] shadow-2xl flex items-center justify-center hover:scale-105 transition"
  >
    {open ? <X className="w-5 h-5 text-[#E5C86F]" /> : <AiBotSymbol size={32} />}
  </button>
</div>


);
}

/* ============================================================================
7. MAIN PRODUCTION APPLICATION (VITE 8 + REACT 19 + STRICT TYPESCRIPT)
============================================================================ */
export default function App() {
const [authUser, setAuthUser] = useState<AuthUser | null>(() => readSessionUser());
const [demoAccounts, setDemoAccounts] = useState<DemoAccountRecord[]>([
{ name: 'Shams Tabrez', email: 'shams@shamsbank.demo', pass: '1234' },
]);

const [siteLang, setSiteLang] = useState(() => detectUserLanguage());
const [route, setRoute] = useState('home');
const [slideIdx, setSlideIdx] = useState(0);
const [offerCat, setOfferCat] = useState('All Offers (10)');
const [shopCat, setShopCat] = useState('All Brands (8)');
const [shopSearch, setShopSearch] = useState('');
const [cardSegment, setCardSegment] = useState('All 6 Cards');

const [drawerOpen, setDrawerOpen] = useState(false);
const [notifOpen, setNotifOpen] = useState(false);
const [cmdkOpen, setCmdkOpen] = useState(false);
const [cmdkQuery, setCmdkQuery] = useState('');
const [careOpen, setCareOpen] = useState(false);
const [sessionLocked, setSessionLocked] = useState(false);
const [privacyBlur, setPrivacyBlur] = useState(false);
const [copiedCode, setCopiedCode] = useState('');
const [toastMsg, setToastMsg] = useState('');
const [isOffline, setIsOffline] = useState(() => (typeof navigator !== 'undefined' ? !navigator.onLine : false));

const [mpinInput, setMpinInput] = useState('');
const [mpinError, setMpinError] = useState('');
const [mpinAttempts, setMpinAttempts] = useState(0);
const [mpinLockUntil, setMpinLockUntil] = useState(0);

const [savingsPaise, setSavingsPaise] = useState(toPaise(148542050));
const [currentPaise] = useState(toPaise(421090000));
const [fdPaise, setFdPaise] = useState(toPaise(50000000));
const [cardFrozen, setCardFrozen] = useState(false);
const [cardLimitPaise] = useState(toPaise(30000000));
const [cardIntl, setCardIntl] = useState(true);
const [appliedCards, setAppliedCards] = useState<AppliedCardRecord[]>([]);

const [bills, setBills] = useState<BillItem[]>([
{ id: 'b1', name: 'CESC Kolkata Electricity', sub: 'Consumer ID: 4401928371 • Due 18 Dec', paise: toPaise(342000), paid: false },
{ id: 'b2', name: 'Airtel Xstream Broadband', sub: 'Account #033-891240 • 300 Mbps', paise: toPaise(117882), paid: false },
{ id: 'b3', name: 'Bengal Gas Piped Gas', sub: 'BP No. 77482019 • Kolkata', paise: toPaise(94500), paid: false },
]);

const [transactions, setTransactions] = useState<TransactionItem[]>([
{ id: 'UTR-90482', date: '14 Dec 2026, 09:42 AM', desc: 'Salary Credit — Shams Holdings Pvt Ltd', mode: 'NEFT', cat: 'Income', type: 'CR', paise: toPaise(24500000) },
{ id: 'UTR-90419', date: '13 Dec 2026, 06:15 PM', desc: 'Zomato Dining (SHAMSZOMATO20)', mode: 'CARD', cat: 'Dining', type: 'DR', paise: toPaise(184000) },
{ id: 'UTR-90388', date: '12 Dec 2026, 11:20 AM', desc: 'Direct SIP — Shams Nifty 50 Index', mode: 'SIP', cat: 'Wealth', type: 'DR', paise: toPaise(1500000) },
{ id: 'UTR-90350', date: '11 Dec 2026, 04:40 PM', desc: 'Emirates Skywards — Kolkata to Dubai', mode: 'CARD', cat: 'Travel', type: 'DR', paise: toPaise(4200000) },
]);

const [notifications, setNotifications] = useState<NotificationItem[]>([
{ id: 'n1', title: '444-Day Special FD Live (7.85% p.a.)', body: 'Senior Citizens earn 8.35% p.a. • DICGC insured up to ₹5,00,000.', time: '10m ago', unread: true },
{ id: 'n2', title: 'Shams Card Suite — 6 Tiers Ready', body: 'Compare RuPay Classic to Sovereign Infinite Metal.', time: '1h ago', unread: true },
{ id: 'n3', title: 'Zomato Dining Flat 20% Off', body: 'Use code SHAMSZOMATO20 on Shams Cards.', time: '3h ago', unread: true },
]);

/* Transfer form state */
const [txMode, setTxMode] = useState('IMPS');
const [txRecipient, setTxRecipient] = useState('');
const [txAmount, setTxAmount] = useState('10000');
const [txError, setTxError] = useState('');

const showToast = useCallback((msg: string) => setToastMsg(msg), []);

useEffect(() => {
if (!toastMsg) return;
const id = window.setTimeout(() => setToastMsg(''), 3200);
return () => window.clearTimeout(id);
}, [toastMsg]);

/* Enforce strict LTR layout direction even for Arabic/Urdu */
useEffect(() => {
document.documentElement.lang = siteLang;
document.documentElement.dir = 'ltr';
}, [siteLang]);

/* Online / Offline listeners */
useEffect(() => {
const onOnline = () => setIsOffline(false);
const onOffline = () => setIsOffline(true);
window.addEventListener('online', onOnline);
window.addEventListener('offline', onOffline);
return () => {
window.removeEventListener('online', onOnline);
window.removeEventListener('offline', onOffline);
};
}, []);

/* Modal body scroll lock (WCAG 2.2 AA) */
useEffect(() => {
const locked = drawerOpen || cmdkOpen || careOpen || sessionLocked;
document.body.style.overflow = locked ? 'hidden' : '';
return () => {
document.body.style.overflow = '';
};
}, [drawerOpen, cmdkOpen, careOpen, sessionLocked]);

/* Visibility-aware 5s Hero Carousel auto-slide */
useEffect(() => {
if (!authUser || sessionLocked || route !== 'home' || drawerOpen || cmdkOpen || careOpen) return;
const id = window.setInterval(() => {
if (document.hidden) return;
setSlideIdx((i) => (i + 1) % HERO_SLIDES.length);
}, 5000);
return () => window.clearInterval(id);
}, [authUser, sessionLocked, route, drawerOpen, cmdkOpen, careOpen]);

/* Keyboard shortcuts (⌘K & ESC) */
useEffect(() => {
const onKey = (e: globalThis.KeyboardEvent): void => {
if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k' && authUser && !sessionLocked) {
e.preventDefault();
setCmdkOpen((o) => !o);
} else if (e.key === 'Escape') {
setDrawerOpen(false);
setNotifOpen(false);
setCmdkOpen(false);
setCareOpen(false);
}
};
window.addEventListener('keydown', onKey);
return () => window.removeEventListener('keydown', onKey);
}, [authUser, sessionLocked]);

const t = useCallback(
(key: UiKey): string => {
const base = getBaseLang(siteLang);
const dict = UI_I18N[base] ?? UI_I18N.en!;
return dict[key] ?? UI_I18N.en![key];
},
[siteLang]
);

const localizedUserName = useMemo(
() => transliterateName(authUser?.name ?? 'Shams Tabrez', siteLang),
[authUser?.name, siteLang]
);

const navigateTo = useCallback((next: RouteId) => {
setRoute(next);
setDrawerOpen(false);
setNotifOpen(false);
window.scrollTo({ top: 0, behavior: 'smooth' });
}, []);

const scrollToSection = useCallback(
(id: string) => {
if (route !== 'home') setRoute('home');
window.setTimeout(() => document.getElementById(id)?.scrollIntoView({ behavior: 'smooth', block: 'start' }), 60);
},
[route]
);

const handleAction = useCallback(
(act: NavAction) => {
if (act.startsWith('route:')) {
const candidate = act.slice(6);
if (isRouteId(candidate)) navigateTo(candidate);
} else if (act.startsWith('scroll:')) {
scrollToSection(act.slice(7));
}
},
[navigateTo, scrollToSection]
);

const copyPromo = useCallback(
(code: string) => {
try {
void navigator.clipboard?.writeText(code).catch(() => undefined);
} catch {
// Ignore blocked clipboard
}
setCopiedCode(code);
showToast(Copied Promo Code: ${code});
window.setTimeout(() => setCopiedCode((cur) => (cur === code ? '' : cur)), 2000);
},
[showToast]
);

const openPartnerSite = useCallback(
(code: string): boolean => {
const entry = PARTNER_DIRECTORY[code];
if (!entry || !isSafePartnerUrl(entry.url)) return false;
try {
void navigator.clipboard?.writeText(code).catch(() => undefined);
} catch {
// Ignore blocked clipboard
}
showToast(Opening ${entry.name} • Promo ${code} copied!);
try {
const win = window.open(entry.url, '_blank', 'noopener,noreferrer');
if (!win) {
const a = document.createElement('a');
a.href = entry.url;
a.target = '_blank';
a.rel = 'noopener noreferrer';
document.body.appendChild(a);
a.click();
a.remove();
}
} catch {
showToast(Partner URL ready: ${entry.url});
}
return true;
},
[showToast]
);

const handleLogout = useCallback(() => {
writeSessionUser(null);
setAuthUser(null);
setSessionLocked(false);
setDrawerOpen(false);
setNotifOpen(false);
setCmdkOpen(false);
setCareOpen(false);
setRoute('home');
showToast('Logged out securely. Sign in again to access your portal.');
window.scrollTo({ top: 0, behavior: 'smooth' });
}, [showToast]);

const exportCsv = useCallback(() => {
const header = ['UTR', 'Date', 'Narration', 'Mode', 'Category', 'Type', 'Amount_INR'];
const lines = [
header.map(sanitizeCsvCell).join(','),
...transactions.map((tx) =>
[tx.id, tx.date, tx.desc, tx.mode, tx.cat, tx.type, (tx.paise / 100).toFixed(2)].map(sanitizeCsvCell).join(',')
),
];
const blob = new Blob([lines.join('\n')], { type: 'text/csv;charset=utf-8;' });
const url = URL.createObjectURL(blob);
const a = document.createElement('a');
a.href = url;
a.download = 'ShamsBank_Ledger_2026.csv';
a.click();
URL.revokeObjectURL(url);
showToast('Statement CSV exported.');
}, [showToast, transactions]);

const filteredOffers = useMemo(
() => BANKING_OFFERS.filter((o) => offerCat === 'All Offers (10)' || o.cat === offerCat),
[offerCat]
);

const filteredBrands = useMemo(() => {
const q = shopSearch.trim().toLowerCase();
return SHOPPING_BRANDS.filter(
(b) => (shopCat === 'All Brands (8)' || b.cat === shopCat) && (!q || b.brand.toLowerCase().includes(q) || b.code.toLowerCase().includes(q))
);
}, [shopCat, shopSearch]);

const filteredCards = useMemo(
() => BANK_CARDS.filter((c) => cardSegment === 'All 6 Cards' || c.segment === cardSegment),
[cardSegment]
);

const unreadCount = useMemo(() => notifications.filter((n) => n.unread).length, [notifications]);

/* Gate 1: Animated Liquid Login / Create Account */
if (!authUser) {
return (
<>
<LiquidAuthGate
demoAccounts={demoAccounts}
onAddAccount={(acc) => setDemoAccounts((prev) => [...prev, acc])}
onLogin={(user, method) => {
writeSessionUser(user);
setAuthUser(user);
setRoute('home');
showToast(Welcome, ${user.name}! Signed in via ${method}.);
}}
onToast={showToast}
/>
{toastMsg && (

{toastMsg}

)}
</>
);
}

/* Gate 2: Unmounted Security Vault Lock */
if (sessionLocked) {
return (





Security Vault Locked
Sensitive views are unmounted. Enter Demo MPIN (1234) to unlock.
<input
type="password"
maxLength={4}
autoComplete="off"
aria-label="4-Digit Demo MPIN"
value={mpinInput}
onChange={(e: ChangeEvent) => {
setMpinInput(e.target.value.replace(/\D/g, ''));
setMpinError('');
}}
placeholder="Enter Demo MPIN (1234)"
className="w-full px-4 py-2.5 rounded-xl border border-slate-300 text-center font-mono text-lg tracking-[0.4em] mb-2"
/>
{mpinError && {mpinError}}
<button
type="button"
onClick={() => {
if (Date.now() < mpinLockUntil) {
setMpinError('Too many attempts. Wait 30 seconds.');
return;
}
if (timingSafeEqual(mpinInput.trim(), '1234')) {
setSessionLocked(false);
setMpinInput('');
setMpinAttempts(0);
showToast('Vault unlocked.');
} else {
const next = mpinAttempts + 1;
if (next >= 5) {
setMpinLockUntil(Date.now() + 30000);
setMpinAttempts(0);
setMpinError('Locked for 30s after 5 failed attempts.');
} else {
setMpinAttempts(next);
setMpinError('Invalid MPIN. Demo MPIN is 1234.');
}
}
}}
className="w-full py-2.5 rounded-xl bg-[#0B1F3A] text-white text-sm font-bold mb-2"
>
Unlock Vault


Logout to Sign In



);
}

const maskAmt = (p: Paise) => (privacyBlur ? '₹ ••,••,•••.••' : formatINR(p));

const renderAccountStrip = () => (


CIF-90847261 • {localizedUserName} (Demo Verified)
<button
type="button"
onClick={() => setPrivacyBlur((v) => !v)}
className="elite-focus inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white border border-[#0B1F3A]/15 text-xs font-bold text-[#0B1F3A] hover:border-[#C59B27]"
>
{privacyBlur ? <> Show Balances</> : <> Hide Balances</>}




Savings A/C • •••• 9174
{maskAmt(savingsPaise)}
IFSC: SHAM0000101 • Park Street, Kolkata


Current A/C • •••• 4120
{maskAmt(currentPaise)}
● Active • Zero-Trust Protected


444-Day Special FD (7.85% p.a.)
{maskAmt(fdPaise)}
DICGC Insured up to ₹5,00,000



);

const activeSlide = HERO_SLIDES[slideIdx] ?? HERO_SLIDES[0]!;

return (



  {isOffline && (
    <div role="alert" className="bg-amber-600 text-white text-xs font-bold px-4 py-2 flex items-center justify-center gap-2">
      <WifiOff className="w-4 h-4" /> Offline Mode Active — Cached banking views remain accessible.
    </div>
  )}

  {/* STICKY FROSTED HEADER WITH GLOBAL LANGUAGE SELECTOR + LOGOUT */}
  <header className="sticky top-0 z-40 bg-white/90 backdrop-blur-xl border-b border-[#C59B27]/25 shadow-sm">
    <div className="max-w-7xl mx-auto px-2.5 sm:px-6 py-2.5 sm:py-3 flex items-center justify-between gap-1.5 sm:gap-3">
      <button
        type="button"
        onClick={() => navigateTo('home')}
        className="elite-focus flex items-center gap-2 sm:gap-2.5 text-left min-w-0 shrink rounded-xl"
      >
        <SBShieldCrest size={36} />
        <div className="min-w-0">
          <div className="font-serif text-sm sm:text-xl font-bold text-[#0B1F3A] leading-tight truncate">Shams Bank &amp; Co.</div>
          <div className="text-[8.5px] sm:text-[10px] font-extrabold tracking-[0.14em] text-[#8B6A12] uppercase truncate">TRUST • HERITAGE • DIGITAL</div>
        </div>
      </button>

      <div className="hidden md:flex flex-1 min-w-0 justify-center max-w-2xl mx-3">
        <button
          type="button"
          onClick={() => setCmdkOpen(true)}
          aria-label="Quick Search (Command K)"
          className="elite-focus elite-search-well w-full h-11 px-4 rounded-xl bg-[#FAF7F0] hover:bg-white border border-[#0B1F3A]/10 hover:border-[#C59B27] flex items-center justify-between gap-3 text-xs font-medium text-[#4B5563]"
        >
          <span className="inline-flex items-center gap-2 truncate">
            <Search className="w-4 h-4 text-[#8B6A12] shrink-0" />
            <RotatingSearchHint fallback={getBaseLang(siteLang) === 'en' ? undefined : t('searchPlaceholder')} />
          </span>
          <kbd className="px-1.5 py-0.5 rounded bg-white border border-slate-200 font-mono text-[10px] font-bold text-[#0B1F3A]">⌘K</kbd>
        </button>
      </div>

      <div className="flex items-center gap-1 sm:gap-2 shrink-0">
        {/* Global 24+ World Languages Selector */}
        <div className="relative h-9 sm:h-11 px-1.5 sm:px-2.5 rounded-xl bg-[#FAF7F0] hover:bg-white border border-[#0B1F3A]/12 hover:border-[#C59B27] inline-flex items-center gap-1 shrink-0">
          <Globe className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#8B6A12] shrink-0" />
          <select
            aria-label="Select Website Language"
            value={siteLang}
            onChange={(e) => {
              const next = e.target.value;
              setSiteLang(next);
              showToast(`Website Language: ${getLangPack(next).label}`);
            }}
            className="bg-transparent text-[11px] font-extrabold text-[#0B1F3A] focus:outline-none cursor-pointer max-w-[54px] sm:max-w-[104px] truncate"
          >
            {WORLD_LANGUAGES.map((l) => (
              <option key={l.code} value={l.code}>
                {l.short} — {l.label}
              </option>
            ))}
          </select>
        </div>

        <button
          type="button"
          aria-label="Customer Care"
          onClick={() => {
            setCareOpen(true);
            setNotifOpen(false);
          }}
          className="elite-focus relative w-9 h-9 sm:w-11 sm:h-11 rounded-xl bg-[#FAF7F0] hover:bg-white border border-[#0B1F3A]/10 hover:border-[#C59B27] flex items-center justify-center text-[#0B1F3A]"
        >
          <Headphones className="w-4 h-4 sm:w-5 sm:h-5" />
          <span className="absolute top-1.5 right-1.5 w-2 h-2 rounded-full bg-emerald-500 ring-2 ring-white" />
        </button>

        <div className="relative">
          <button
            type="button"
            aria-label="Notifications"
            onClick={() => setNotifOpen((o) => !o)}
            className="elite-focus relative w-9 h-9 sm:w-11 sm:h-11 rounded-xl bg-[#FAF7F0] hover:bg-white border border-[#0B1F3A]/10 hover:border-[#C59B27] flex items-center justify-center text-[#0B1F3A]"
          >
            <Bell className="w-4 h-4 sm:w-5 sm:h-5" />
            {unreadCount > 0 && (
              <span className="absolute -top-1 -right-1 min-w-[18px] h-[18px] px-1 rounded-full bg-rose-600 text-white text-[10px] font-extrabold flex items-center justify-center border-2 border-white">
                {unreadCount}
              </span>
            )}
          </button>
          {notifOpen && (
            <div className="absolute right-0 top-full mt-2 z-50 w-80 max-w-[90vw] rounded-2xl bg-white border border-[#C59B27]/40 shadow-2xl overflow-hidden">
              <div className="px-4 py-2.5 bg-[#0B1F3A] text-white flex justify-between items-center text-xs font-bold">
                <span>Shams Bank Alerts</span>
                <button
                  type="button"
                  onClick={() => setNotifications((prev) => prev.map((n) => ({ ...n, unread: false })))}
                  className="text-[#E5C86F]"
                >
                  Mark read
                </button>
              </div>
              <div className="divide-y divide-slate-100 max-h-64 overflow-y-auto">
                {notifications.map((n) => (
                  <div key={n.id} className={`p-3 text-xs ${n.unread ? 'bg-[#FEF7E0]/45' : 'bg-white'}`}>
                    <div className="font-bold text-[#0B1F3A]">{n.title}</div>
                    <div className="text-[#4B5563]">{n.body}</div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>

        <button
          type="button"
          aria-label="Logout"
          onClick={handleLogout}
          className="elite-focus h-9 sm:h-11 px-2 sm:px-3 rounded-xl bg-rose-50 hover:bg-rose-600 text-rose-700 hover:text-white border border-rose-200 hover:border-rose-600 inline-flex items-center justify-center gap-1.5 text-[11px] font-extrabold shrink-0 transition"
        >
          <LogOut className="w-4 h-4 shrink-0" />
          <span className="hidden sm:inline">{t('logout')}</span>
        </button>

        <button
          type="button"
          aria-label="Open Banking Menu"
          onClick={() => {
            setDrawerOpen(true);
            setNotifOpen(false);
          }}
          className="elite-focus w-9 h-9 sm:w-11 sm:h-11 rounded-xl bg-[#FAF7F0] hover:bg-white border border-[#0B1F3A]/10 hover:border-[#C59B27] flex items-center justify-center text-[#0B1F3A]"
        >
          <Menu className="w-4 h-4 sm:w-5 sm:h-5" />
        </button>
      </div>
    </div>

    {/* Mobile Search Row */}
    <div className="md:hidden px-3 pb-2.5">
      <button
        type="button"
        onClick={() => setCmdkOpen(true)}
        className="w-full h-10 px-3.5 rounded-xl bg-[#FAF7F0] border border-[#0B1F3A]/10 flex items-center justify-between text-xs text-[#4B5563]"
      >
        <span className="inline-flex items-center gap-2 truncate">
          <Search className="w-3.5 h-3.5 text-[#8B6A12] shrink-0" />
          <RotatingSearchHint fallback={getBaseLang(siteLang) === 'en' ? undefined : t('searchPlaceholder')} />
        </span>
        <kbd className="px-1.5 py-0.5 rounded bg-white border border-slate-200 font-mono text-[10px] font-bold">⌘K</kbd>
      </button>
    </div>
  </header>

  {/* MAIN BANKING VIEWPORT */}
  <main className="max-w-7xl w-full mx-auto px-3 sm:px-6 py-6 flex-1">
    <ModuleErrorBoundary moduleName="ActiveBankingModule">
      {route === 'home' ? (
        <div className="space-y-8">
          {/* Continuous RTL Sliding Greeting Bar */}
          <div className="rounded-2xl elite-card px-4 sm:px-5 py-3.5 flex flex-wrap items-center justify-between gap-3">
            <div className="greeting-mask flex-1 min-w-[200px]">
              <h1 className="animate-greeting-rtl font-serif text-lg sm:text-2xl font-bold text-[#0B1F3A]">
                {t('welcomeBack')}, {localizedUserName}
              </h1>
            </div>
            <div className="flex flex-wrap items-center gap-2">
              <button type="button" onClick={() => scrollToSection('banking-offers-sec')} className="elite-focus px-3 py-1.5 rounded-xl border border-[#0B1F3A]/12 bg-[#FAF7F0] hover:bg-white text-xs font-bold text-[#0B1F3A]">
                {t('bankingOffers')}
              </button>
              <button type="button" onClick={() => scrollToSection('shopping-lounge-sec')} className="elite-focus px-3 py-1.5 rounded-xl border border-[#9D174D]/25 bg-rose-50 text-xs font-bold text-[#831843]">
                {t('shoppingLounge')}
              </button>
              <button type="button" onClick={() => scrollToSection('shams-cards-section')} className="elite-focus px-3 py-1.5 rounded-xl border border-[#C59B27]/40 bg-[#FEF9E7] text-xs font-bold text-[#7A5B08]">
                {t('shamsCards')}
              </button>
              <button type="button" onClick={() => navigateTo('accounts')} className="elite-focus px-3.5 py-1.5 rounded-xl bg-[#0B1F3A] hover:bg-[#122E54] text-xs font-bold text-white">
                {t('manageAccounts')}
              </button>
            </div>
          </div>

          {/* 5-Slide Hero Carousel (Pause Button Removed, Slide 0 LCP Priority) */}
          <section className="relative rounded-3xl overflow-hidden bg-[#061326] ring-1 ring-[#C59B27]/35 shadow-xl min-h-[360px] sm:min-h-[400px] flex flex-col sm:flex-row sm:items-center">
            <div className="relative w-full h-56 sm:h-full sm:absolute sm:inset-0 overflow-hidden shrink-0">
              <SafePhoto src={activeSlide.img} backup={activeSlide.backup} alt={activeSlide.title} priority={slideIdx === 0} className="w-full h-full object-cover" />
              <div className="sm:hidden absolute inset-x-0 bottom-0 h-24 bg-gradient-to-t from-[#061326] via-[#061326]/65 to-transparent pointer-events-none" />
            </div>
            <div
              className="hidden sm:block absolute inset-0 pointer-events-none"
              style={{ background: 'linear-gradient(90deg, rgba(6,19,38,0.96) 0%, rgba(11,31,58,0.88) 36%, rgba(11,31,58,0.4) 55%, rgba(11,31,58,0.05) 75%)' }}
            />
            <div className="relative z-10 px-6 pb-14 pt-3 sm:px-14 sm:py-12 -mt-6 sm:mt-0 max-w-xl text-white">
              <span className="inline-flex px-3 py-1 rounded-full bg-[#C59B27]/20 border border-[#E5C86F]/50 text-[#E5C86F] text-[10px] font-extrabold tracking-[0.14em] mb-3">
                {activeSlide.eyebrow}
              </span>
              <h2 className="font-serif text-2xl sm:text-4xl font-bold leading-tight mb-3">{activeSlide.title}</h2>
              <p className="text-sm sm:text-[15px] text-slate-200 mb-6">{activeSlide.desc}</p>
              <button
                type="button"
                onClick={() => handleAction(activeSlide.action)}
                className="elite-focus inline-flex items-center gap-1.5 px-5 py-2.5 rounded-xl elite-gold-btn text-[#061326] font-extrabold text-sm"
              >
                {activeSlide.cta} <ArrowRight className="w-4 h-4" />
              </button>
            </div>
            <button
              type="button"
              aria-label="Previous slide"
              onClick={() => setSlideIdx((i) => (i - 1 + HERO_SLIDES.length) % HERO_SLIDES.length)}
              className="elite-focus absolute left-3 top-1/2 -translate-y-1/2 z-10 w-9 h-9 rounded-full bg-[#061326]/70 hover:bg-[#C59B27] text-white hover:text-[#061326] border border-white/25 flex items-center justify-center"
            >
              <ChevronLeft className="w-4 h-4" />
            </button>
            <button
              type="button"
              aria-label="Next slide"
              onClick={() => setSlideIdx((i) => (i + 1) % HERO_SLIDES.length)}
              className="elite-focus absolute right-3 top-1/2 -translate-y-1/2 z-10 w-9 h-9 rounded-full bg-[#061326]/70 hover:bg-[#C59B27] text-white hover:text-[#061326] border border-white/25 flex items-center justify-center"
            >
              <ChevronRight className="w-4 h-4" />
            </button>
            <div className="absolute bottom-4 right-4 z-10 flex items-center gap-2 bg-[#061326]/80 px-3 py-1.5 rounded-full border border-white/15">
              {HERO_SLIDES.map((sl, idx) => (
                <button
                  key={sl.eyebrow}
                  type="button"
                  aria-label={`Slide ${idx + 1}`}
                  onClick={() => setSlideIdx(idx)}
                  className={`h-2 rounded-full transition-all ${idx === slideIdx ? 'w-7 bg-[#E5C86F]' : 'w-2 bg-white/40'}`}
                />
              ))}
            </div>
          </section>

          {/* 10 Core Banking & Partner Offers */}
          <section id="banking-offers-sec" className="scroll-mt-24">
            <div className="mb-4">
              <h2 className="font-serif text-2xl sm:text-[28px] font-bold text-[#0B1F3A]">
                {t('offersHeading')} ({filteredOffers.length})
              </h2>
              <p className="text-sm text-[#4B5563]">{t('offersSub')}</p>
            </div>
            <div className="flex flex-nowrap sm:flex-wrap overflow-x-auto no-scrollbar gap-2 mb-5 pb-1">
              {(['All Offers (10)', 'Dining & Travel', 'Loans & Auto', 'Cards & EMI', 'Wealth & Gold'] as const).map((cat) => (
                <button
                  key={cat}
                  type="button"
                  onClick={() => setOfferCat(cat)}
                  className={`elite-focus shrink-0 px-4 py-1.5 rounded-full text-xs font-bold border transition ${
                    offerCat === cat ? 'bg-[#0B1F3A] text-[#E5C86F] border-[#0B1F3A]' : 'bg-white text-[#4B5563] border-[#0B1F3A]/12'
                  }`}
                >
                  {cat}
                </button>
              ))}
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
              {filteredOffers.map((o) => {
                const isExt = Boolean(PARTNER_DIRECTORY[o.code]);
                const isCopied = copiedCode === o.code;
                return (
                  <article
                    key={o.id}
                    onClick={() => {
                      if (!openPartnerSite(o.code)) handleAction(o.action);
                    }}
                    className="group rounded-2xl elite-card elite-card-hover overflow-hidden transition-all flex flex-col cursor-pointer"
                  >
                    <div className="relative aspect-[16/9] overflow-hidden bg-[#061326]">
                      <SafePhoto src={o.img} backup={o.backup} alt={o.title} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" />
                      <div className="absolute top-3 left-3 px-2.5 py-1 rounded-lg bg-white/92 text-xs font-extrabold text-[#0B1F3A] shadow">{o.partner}</div>
                      <span className="absolute top-3 right-3 px-2.5 py-1 rounded-full bg-[#0F766E] text-white text-[10px] font-extrabold">{o.pill}</span>
                    </div>
                    <div className="p-4 flex-1 flex flex-col justify-between gap-3">
                      <div>
                        <div className="text-[10px] font-extrabold uppercase tracking-wider text-[#8B6A12] mb-1">{o.cat}</div>
                        <h3 className="text-base font-extrabold text-[#0B1F3A] mb-1">{o.title}</h3>
                        <p className="text-xs text-[#4B5563]">{o.desc}</p>
                      </div>
                      <div className="pt-3 border-t border-dashed border-[#0B1F3A]/15 space-y-2">
                        <div className="flex items-center justify-between gap-2">
                          <span className="font-mono text-xs font-bold px-2.5 py-1 rounded-lg bg-[#FAF7F0] border border-dashed border-[#C59B27]/50 text-[#0B1F3A]">
                            {o.code}
                          </span>
                          <button
                            type="button"
                            onClick={(ev) => {
                              ev.stopPropagation();
                              copyPromo(o.code);
                            }}
                            className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg border border-slate-200 bg-white text-xs font-bold text-[#0B1F3A]"
                          >
                            {isCopied ? <><Check className="w-3 h-3 text-emerald-700" /> {t('copied')}</> : <><Copy className="w-3 h-3" /> {t('copy')}</>}
                          </button>
                        </div>
                        <button
                          type="button"
                          onClick={(ev) => {
                            ev.stopPropagation();
                            if (!openPartnerSite(o.code)) handleAction(o.action);
                          }}
                          className="w-full py-2 rounded-xl bg-[#0B1F3A] hover:bg-[#122E54] text-white text-xs font-bold"
                        >
                          {o.cta}
                          {isExt ? ' ↗' : ''}
                        </button>
                      </div>
                    </div>
                  </article>
                );
              })}
            </div>
          </section>

          {/* 8-Brand Shopping & Fashion Lounge */}
          <section id="shopping-lounge-sec" className="scroll-mt-24 rounded-3xl bg-gradient-to-b from-white to-[#FDF2F6]/85 border border-[#9D174D]/15 p-5 sm:p-7 shadow-sm">
            <div className="flex flex-wrap items-end justify-between gap-4 mb-4">
              <div>
                <span className="inline-flex px-3 py-1 rounded-full bg-rose-50 border border-rose-200 text-[#9D174D] text-[10px] font-extrabold tracking-widest mb-2">
                  SHAMS CARD PARTNER MALL
                </span>
                <h2 className="font-serif text-2xl sm:text-[28px] font-bold text-[#0B1F3A]">
                  {t('shoppingHeading')} ({filteredBrands.length})
                </h2>
                <p className="text-sm text-[#4B5563]">{t('shoppingSub')}</p>
              </div>
              <input
                type="search"
                aria-label="Search shopping brands"
                value={shopSearch}
                onChange={(e) => setShopSearch(e.target.value)}
                placeholder={t('shopSearchPh')}
                className="w-full sm:w-64 px-3.5 py-2 rounded-xl border border-slate-200 bg-white text-sm"
              />
            </div>
            <div className="flex flex-nowrap sm:flex-wrap overflow-x-auto no-scrollbar gap-2 mb-5 pb-1">
              {(['All Brands (8)', 'Beauty & Skincare', 'Fashion & Apparel', 'Marketplaces', 'Ethnic & Luxury'] as const).map((cat) => (
                <button
                  key={cat}
                  type="button"
                  onClick={() => setShopCat(cat)}
                  className={`shrink-0 px-3.5 py-1.5 rounded-full text-xs font-bold border ${
                    shopCat === cat ? 'bg-[#0B1F3A] text-[#E5C86F] border-[#0B1F3A]' : 'bg-white text-[#4B5563] border-slate-200'
                  }`}
                >
                  {cat}
                </button>
              ))}
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
              {filteredBrands.map((b) => {
                const acc = safeHexColor(b.accent, '#0B1F3A');
                const pBg = safeHexColor(b.pillBg ?? b.accent, '#0B1F3A');
                const pTx = safeHexColor(b.pillText ?? '#FFFFFF', '#FFFFFF');
                return (
                  <article
                    key={b.id}
                    onClick={() => openPartnerSite(b.code)}
                    className="group cursor-pointer rounded-2xl elite-card elite-card-hover overflow-hidden flex flex-col"
                  >
                    <div className="relative aspect-[16/10] overflow-hidden bg-[#061326]">
                      <SafePhoto src={b.img} backup={b.backup} alt={b.brand} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" />
                      <span className="absolute top-2.5 right-2.5 px-2.5 py-1 rounded-full text-[10px] font-extrabold" style={{ backgroundColor: pBg, color: pTx }}>
                        {b.pill}
                      </span>
                    </div>
                    <div className="p-4 flex-1 flex flex-col justify-between gap-3">
                      <div>
                        <div className="text-[10px] font-extrabold uppercase mb-1" style={{ color: acc }}>{b.cat}</div>
                        <h3 className="text-sm font-extrabold text-[#0B1F3A] mb-1">{b.brand}</h3>
                        <p className="text-xs text-[#4B5563]">{b.desc}</p>
                      </div>
                      <div className="pt-3 border-t border-dashed border-[#0B1F3A]/12 space-y-2">
                        <div className="flex items-center justify-between gap-2">
                          <span className="font-mono text-[11px] font-bold px-2 py-0.5 rounded bg-[#FAF7F0] border border-dashed border-[#C59B27]/50">{b.code}</span>
                          <button
                            type="button"
                            onClick={(ev) => {
                              ev.stopPropagation();
                              copyPromo(b.code);
                            }}
                            className="text-xs font-bold text-[#4B5563] hover:text-[#0B1F3A]"
                          >
                            {copiedCode === b.code ? t('copied') : t('copy')}
                          </button>
                        </div>
                        <button
                          type="button"
                          onClick={(ev) => {
                            ev.stopPropagation();
                            openPartnerSite(b.code);
                          }}
                          style={{ backgroundColor: acc }}
                          className="w-full py-2 rounded-xl text-white text-xs font-bold"
                        >
                          Shop at {b.brand.split('&')[0]?.trim()} ↗
                        </button>
                      </div>
                    </div>
                  </article>
                );
              })}
            </div>
          </section>

          {/* 6-Tier Metallic Card Suite (Desktop + Mobile Touch Tilt) */}
          <section id="shams-cards-section" className="scroll-mt-24 rounded-3xl elite-card p-5 sm:p-7">
            <div className="mb-4">
              <span className="inline-flex px-3 py-1 rounded-full bg-[#FEF7E0] border border-[#C59B27]/40 text-[#8B6A12] text-[10px] font-extrabold tracking-widest mb-2">
                SHAMS BANK &amp; CO. • 6 CUSTOMER TIERS
              </span>
              <h2 className="font-serif text-2xl sm:text-[28px] font-bold text-[#0B1F3A]">{t('cardsHeading')}</h2>
            </div>
            <div className="flex flex-nowrap sm:flex-wrap overflow-x-auto no-scrollbar gap-2 mb-5 pb-1">
              {(['All 6 Cards', 'Entry & Cashback', 'Travel & Lifestyle', 'HNI & Ultra-Metal'] as const).map((seg) => (
                <button
                  key={seg}
                  type="button"
                  onClick={() => setCardSegment(seg)}
                  className={`shrink-0 px-4 py-1.5 rounded-full text-xs font-bold border ${
                    cardSegment === seg ? 'bg-[#0B1F3A] text-[#E5C86F] border-[#0B1F3A]' : 'bg-white text-[#4B5563] border-slate-200'
                  }`}
                >
                  {seg}
                </button>
              ))}
            </div>
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              {filteredCards.map((c) => (
                <article key={c.id} className="rounded-2xl p-4 sm:p-5 elite-card elite-card-hover flex flex-col justify-between gap-4">
                  <div>
                    <TiltBankCard card={c} holderName={localizedUserName} />
                    <h3 className="font-serif text-lg font-bold text-[#0B1F3A] mt-4 mb-2">{c.name}</h3>
                    <div className="flex flex-wrap gap-1.5 mb-3">
                      <span className="px-2.5 py-0.5 rounded-full bg-[#FEF7E0] text-[#8B6A12] text-[11px] font-bold">{c.feeText}</span>
                      <span className="px-2.5 py-0.5 rounded-full bg-slate-100 text-[#0B1F3A] text-[11px] font-bold">{c.loungeBadge}</span>
                      <span className="px-2.5 py-0.5 rounded-full bg-emerald-50 text-emerald-800 text-[11px] font-bold">Forex: {c.forex}</span>
                    </div>
                    <ul className="text-xs text-[#4B5563] space-y-1.5">
                      <li><strong className="text-[#0B1F3A]">Rewards:</strong> {c.rewardSummary}</li>
                      <li><strong className="text-[#0B1F3A]">Perks:</strong> {c.perks}</li>
                      <li><strong className="text-[#0B1F3A]">Eligibility:</strong> {c.minIncomeText}</li>
                    </ul>
                  </div>
                  <button
                    type="button"
                    onClick={() => {
                      const ref = `SHAMS-CRD-${secureRandomInt(100000, 999999)}`;
                      setAppliedCards((prev) => [{ ref, name: c.name, fee: c.feeText }, ...prev]);
                      showToast(`Instant Demo Approval for ${c.name} (Ref: ${ref})`);
                      navigateTo('accounts');
                    }}
                    className="w-full py-2.5 rounded-xl bg-[#0B1F3A] hover:bg-[#122E54] text-white text-xs font-bold"
                  >
                    {t('applyInstantly')}
                  </button>
                </article>
              ))}
            </div>
          </section>
        </div>
      ) : route === 'accounts' ? (
        <div>
          {renderAccountStrip()}
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <div className="rounded-2xl elite-card p-6 space-y-4">
              <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">Virtual Card &amp; Controls</h2>
              <TiltBankCard card={BANK_CARDS[3]!} holderName={localizedUserName} />
              <div className="flex flex-wrap gap-2 pt-2">
                <button
                  type="button"
                  onClick={() => {
                    setCardFrozen((f) => {
                      showToast(!f ? 'Card frozen.' : 'Card unfrozen.');
                      return !f;
                    });
                  }}
                  className={`px-4 py-2 rounded-xl text-xs font-bold text-white ${cardFrozen ? 'bg-emerald-700' : 'bg-[#0B1F3A]'}`}
                >
                  {cardFrozen ? 'Unfreeze Card' : 'Freeze Card'}
                </button>
                <button
                  type="button"
                  onClick={() => setCardIntl((v) => !v)}
                  className="px-4 py-2 rounded-xl border border-slate-300 text-xs font-bold text-[#0B1F3A]"
                >
                  International Spend: {cardIntl ? 'ON' : 'OFF'}
                </button>
                <button
                  type="button"
                  onClick={exportCsv}
                  className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl elite-gold-btn text-[#061326] text-xs font-extrabold"
                >
                  <Download className="w-3.5 h-3.5" /> Export CSV
                </button>
              </div>
            </div>
            <div className="rounded-2xl elite-card p-6 space-y-3">
              <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">Daily Limit &amp; Applied Cards</h2>
              <p className="text-xs text-[#4B5563]">
                Active daily spend limit: <strong>{formatINR(cardLimitPaise)}</strong> • Applied cards: <strong>{appliedCards.length}</strong>
              </p>
              {appliedCards.map((a) => (
                <div key={a.ref} className="p-3 rounded-xl bg-[#FAF7F0] border border-slate-200 text-xs flex justify-between">
                  <span><strong>{a.name}</strong> ({a.fee})</span>
                  <span className="font-mono text-emerald-700 font-bold">{a.ref}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
      ) : route === 'transfers' ? (
        <div>
          {renderAccountStrip()}
          <form
            onSubmit={(e) => {
              e.preventDefault();
              const paise = rupeesToPaise(txAmount);
              if (txRecipient.trim().length < 3) {
                setTxError('Enter a valid beneficiary name / IFSC or UPI ID.');
                return;
              }
              if (paise < 100 || paise > MAX_TXN_PAISE) {
                setTxError('Enter a valid amount between ₹1 and ₹10 Cr.');
                return;
              }
              if (txMode === 'RTGS' && paise < 20000000) {
                setTxError('RTGS requires a minimum of ₹2,00,000.');
                return;
              }
              if (paise > savingsPaise) {
                setTxError('Insufficient Savings balance.');
                return;
              }
              setTxError('');
              const utr = `UTR-${secureRandomInt(10000, 99999)}`;
              setSavingsPaise((s) => toPaise(s - paise));
              setTransactions((prev) => [
                { id: utr, date: 'Just now', desc: `${txMode} to ${txRecipient.trim()}`, mode: txMode, cat: 'Transfer', type: 'DR', paise },
                ...prev,
              ]);
              showToast(`Transfer settled! UTR: ${utr}`);
              navigateTo('ledger');
            }}
            className="max-w-xl rounded-2xl elite-card p-6 space-y-4"
          >
            <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">Fund Transfers (IMPS / NEFT / RTGS / UPI)</h2>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label htmlFor="tx-mode" className="block text-xs font-bold mb-1">Mode</label>
                <select id="tx-mode" value={txMode} onChange={(e) => setTxMode(e.target.value as TransferMode)} className="w-full px-3 py-2.5 rounded-xl border border-slate-200 text-sm bg-white">
                  <option value="IMPS">IMPS</option>
                  <option value="NEFT">NEFT</option>
                  <option value="RTGS">RTGS</option>
                  <option value="UPI">UPI</option>
                </select>
              </div>
              <div>
                <label htmlFor="tx-amt" className="block text-xs font-bold mb-1">Amount (₹)</label>
                <input id="tx-amt" type="number" value={txAmount} onChange={(e) => setTxAmount(e.target.value)} className="w-full px-3 py-2.5 rounded-xl border border-slate-200 text-sm" />
              </div>
            </div>
            <div>
              <label htmlFor="tx-rec" className="block text-xs font-bold mb-1">Beneficiary Name / IFSC or UPI ID</label>
              <input id="tx-rec" value={txRecipient} onChange={(e) => setTxRecipient(e.target.value)} placeholder="Aarav Sen • HDFC0001204 or merchant@upi" className="w-full px-3 py-2.5 rounded-xl border border-slate-200 text-sm" />
            </div>
            {txError && <p role="alert" className="text-xs font-semibold text-rose-600">{txError}</p>}
            <button type="submit" className="px-5 py-2.5 rounded-xl bg-[#0B1F3A] text-white text-sm font-bold">Send Now →</button>
          </form>
        </div>
      ) : route === 'bills' ? (
        <div>
          {renderAccountStrip()}
          <div className="rounded-2xl elite-card p-6 space-y-3">
            <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">Bills &amp; Recharges (BBPS)</h2>
            {bills.map((b) => (
              <div key={b.id} className="flex flex-wrap items-center justify-between gap-3 p-4 rounded-xl bg-[#FAF7F0] border border-slate-200">
                <div>
                  <div className="font-bold text-sm text-[#0B1F3A]">{b.name}</div>
                  <div className="text-xs text-[#5B6472]">{b.sub}</div>
                </div>
                <div className="flex items-center gap-3">
                  <span className="font-extrabold text-sm tabular-nums">{formatINR(b.paise)}</span>
                  {b.paid ? (
                    <span className="px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 text-xs font-bold">Paid ✓</span>
                  ) : (
                    <button
                      type="button"
                      onClick={() => {
                        if (savingsPaise < b.paise) {
                          showToast('Insufficient Savings balance.');
                          return;
                        }
                        setSavingsPaise((s) => toPaise(s - b.paise));
                        setBills((prev) => prev.map((x) => (x.id === b.id ? { ...x, paid: true } : x)));
                        setTransactions((prev) => [
                          { id: `UTR-${secureRandomInt(10000, 99999)}`, date: 'Just now', desc: b.name, mode: 'BBPS', cat: 'Bills', type: 'DR', paise: b.paise },
                          ...prev,
                        ]);
                        showToast(`Paid ${formatINR(b.paise)} for ${b.name}`);
                      }}
                      className="px-3.5 py-1.5 rounded-xl bg-[#0B1F3A] text-white text-xs font-bold"
                    >
                      Pay Now
                    </button>
                  )}
                </div>
              </div>
            ))}
          </div>
        </div>
      ) : route === 'deposits' ? (
        <div>
          {renderAccountStrip()}
          <div className="max-w-xl rounded-2xl elite-card p-6 space-y-4">
            <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">444-Day Special Fixed Deposit (7.85% p.a.)</h2>
            <p className="text-xs text-[#4B5563]">8.35% p.a. for Senior Citizens • DICGC insured up to ₹5,00,000.</p>
            <button
              type="button"
              onClick={() => {
                const p = toPaise(5000000);
                if (savingsPaise < p) {
                  showToast('Insufficient Savings balance.');
                  return;
                }
                setSavingsPaise((s) => toPaise(s - p));
                setFdPaise((f) => toPaise(f + p));
                showToast('Booked ₹50,000 444-Day Special FD!');
              }}
              className="px-5 py-2.5 rounded-xl elite-gold-btn text-[#061326] text-sm font-extrabold"
            >
              Book ₹50,000 444-Day FD →
            </button>
          </div>
        </div>
      ) : route === 'ledger' ? (
        <div>
          {renderAccountStrip()}
          <div className="rounded-2xl elite-card p-6 space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">Statements &amp; Transaction Ledger</h2>
              <button type="button" onClick={exportCsv} className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl elite-gold-btn text-[#061326] text-xs font-extrabold">
                <Download className="w-3.5 h-3.5" /> Export CSV
              </button>
            </div>
            <div className="overflow-x-auto">
              <table className="w-full text-xs text-left">
                <thead className="bg-[#FAF7F0] uppercase text-[#5B6472]">
                  <tr>
                    <th className="p-3">UTR</th>
                    <th className="p-3">Date</th>
                    <th className="p-3">Narration</th>
                    <th className="p-3">Mode</th>
                    <th className="p-3">Amount</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  {transactions.map((tx) => (
                    <tr key={tx.id}>
                      <td className="p-3 font-mono">{tx.id}</td>
                      <td className="p-3 text-[#5B6472]">{tx.date}</td>
                      <td className="p-3 font-bold text-[#0B1F3A]">{tx.desc}</td>
                      <td className="p-3">{tx.mode}</td>
                      <td className={`p-3 font-extrabold tabular-nums ${tx.type === 'CR' ? 'text-emerald-700' : 'text-rose-700'}`}>
                        {tx.type === 'CR' ? '+' : '-'}
                        {formatINR(tx.paise)}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      ) : (
        <div>
          {renderAccountStrip()}
          <div className="rounded-2xl elite-card p-6 space-y-4">
            <h2 className="font-serif text-xl font-bold text-[#0B1F3A]">
              {MODULES.find((m) => m.id === route)?.label ?? 'Banking Module'}
            </h2>
            <p className="text-sm text-[#5B6472]">
              Your unified Shams Bank &amp; Co. workspace is active with integer-paise settlement, Zero-Trust session controls, and 24×7 Park Street Kolkata Private Banking support.
            </p>
            <div className="flex flex-wrap gap-2">
              <button type="button" onClick={() => navigateTo('home')} className="px-4 py-2 rounded-xl bg-[#0B1F3A] text-white text-xs font-bold">
                Back to Home
              </button>
              <button type="button" onClick={() => setSessionLocked(true)} className="px-4 py-2 rounded-xl border border-slate-300 text-xs font-bold text-[#0B1F3A]">
                Lock Vault Now
              </button>
            </div>
          </div>
        </div>
      )}
    </ModuleErrorBoundary>
  </main>

  {/* COMPLETE 4-COLUMN CORPORATE FOOTER + 8 MULTI-COLOR REGULATORY SVG EMBLEMS */}
  <footer className="bg-gradient-to-b from-[#0B1F3A] to-[#061326] text-slate-200 mt-14 border-t-4 border-[#C59B27]">
    <div className="max-w-7xl mx-auto px-4 sm:px-6 py-10">
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8 pb-8 border-b border-white/15">
        <div>
          <div className="font-serif text-white text-lg font-bold">Shams Bank &amp; Co.</div>
          <div className="text-[10px] tracking-[0.18em] text-[#E5C86F] font-extrabold mb-3">TRUST • HERITAGE • DIGITAL</div>
          <p className="text-xs leading-relaxed mb-2 text-slate-200">Registered Office: 24B Park Street, Kolkata – 700016, West Bengal, India.</p>
          <p className="text-[11px] text-slate-300 font-mono">CIN: L65110WB1994PLC064218 • IFSC: SHAM0000101</p>
        </div>
        <div>
          <h3 className="text-xs font-extrabold uppercase tracking-wider text-white mb-3">{t('bankingServices')}</h3>
          <ul className="space-y-2 text-xs">
            <li><button type="button" onClick={() => navigateTo('accounts')} className="hover:text-[#E5C86F]">Accounts &amp; Cards</button></li>
            <li><button type="button" onClick={() => navigateTo('transfers')} className="hover:text-[#E5C86F]">Fund Transfers (IMPS/NEFT/RTGS/UPI)</button></li>
            <li><button type="button" onClick={() => navigateTo('deposits')} className="hover:text-[#E5C86F]">444-Day Special FD (7.85% p.a.)</button></li>
            <li><button type="button" onClick={() => navigateTo('loans')} className="hover:text-[#E5C86F]">24K Gold Loan &amp; Home Loan</button></li>
          </ul>
        </div>
        <div>
          <h3 className="text-xs font-extrabold uppercase tracking-wider text-white mb-3">{t('securityCompliance')}</h3>
          <ul className="space-y-2 text-xs">
            <li><button type="button" onClick={() => navigateTo('security')} className="hover:text-[#E5C86F]">Zero-Trust Security Controls</button></li>
            <li><button type="button" onClick={() => setCareOpen(true)} className="hover:text-[#E5C86F]">RBI Integrated Ombudsman Desk</button></li>
            <li><button type="button" onClick={() => scrollToSection('shams-cards-section')} className="hover:text-[#E5C86F]">6-Tier Card Schedule of Charges</button></li>
          </ul>
        </div>
        <div>
          <h3 className="text-xs font-extrabold uppercase tracking-wider text-white mb-3">{t('regulatoryDicgc')}</h3>
          <p className="text-xs leading-relaxed text-slate-200">
            Deposits with Shams Bank &amp; Co. are insured by <strong>DICGC up to ₹5,00,000</strong> per depositor. 24×7 Toll-Free: <strong>1800-108-7426</strong> • Cybercrime: <strong>1930</strong>.
          </p>
        </div>
      </div>

      <div className="py-6 border-b border-white/10">
        <div className="flex flex-wrap items-center justify-between gap-2 mb-3.5">
          <div className="text-[10.5px] font-extrabold uppercase tracking-[0.18em] text-[#E5C86F]">
            Regulatory Oversight, Deposit Insurance &amp; Security Certifications
          </div>
          <span className="text-[10px] text-slate-300">RBI • DICGC • NPCI • PCI DSS v4.0 • ISO 27001 • SEBI • IRDAI • FIU-IND</span>
        </div>
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3">
          {COMPLIANCE_BADGES.map((b) => (
            <div key={b.code} className="flex items-center gap-3 px-3.5 py-2.5 rounded-xl bg-white/[0.06] border border-white/12 hover:border-[#C59B27]/55 transition">
              <ComplianceEmblem kind={b.kind} />
              <div className="min-w-0">
                <div className="text-[11px] font-extrabold text-white tracking-wide truncate">{b.code} • {b.title}</div>
                <div className="text-[10px] text-[#E5C86F] font-semibold truncate">{b.sub}</div>
              </div>
            </div>
          ))}
        </div>
      </div>

      <div className="pt-5 flex flex-wrap items-center justify-between gap-2 text-[11px] text-slate-300">
        <span>© 2026 Shams Bank &amp; Co. All Rights Reserved. 24B Park Street, Kolkata – 700016.</span>
        <span className="px-2.5 py-0.5 rounded-full bg-white/10 text-[#E5C86F] text-[10px] font-semibold">
          Interactive Demo Prototype — Not a Licensed Bank
        </span>
      </div>
    </div>
  </footer>

  {/* MOBILE FLOATING DOCK */}
  <nav aria-label="Mobile Navigation" className="md:hidden fixed bottom-3 inset-x-3 z-40 bg-white/92 backdrop-blur-xl border border-[#0B1F3A]/10 rounded-2xl px-2 py-2 flex items-center justify-around shadow-xl">
    <button type="button" onClick={() => navigateTo('home')} className={`flex flex-col items-center gap-0.5 text-[10px] font-bold ${route === 'home' ? 'text-[#0B1F3A]' : 'text-[#5B6472]'}`}>
      <Home className="w-4 h-4" /> {t('home')}
    </button>
    <button type="button" onClick={() => scrollToSection('banking-offers-sec')} className="flex flex-col items-center gap-0.5 text-[10px] font-bold text-[#5B6472]">
      <Tag className="w-4 h-4" /> {t('offers')}
    </button>
    <button type="button" onClick={() => scrollToSection('shams-cards-section')} className="flex flex-col items-center gap-0.5 text-[10px] font-bold text-[#5B6472]">
      <CreditCard className="w-4 h-4" /> {t('cards')}
    </button>
    <button type="button" onClick={() => setDrawerOpen(true)} className="flex flex-col items-center gap-0.5 text-[10px] font-bold text-[#5B6472]">
      <Layers className="w-4 h-4" /> {t('menu')}
    </button>
    <button type="button" onClick={handleLogout} className="flex flex-col items-center gap-0.5 text-[10px] font-bold text-rose-700">
      <LogOut className="w-4 h-4" /> {t('logout')}
    </button>
  </nav>

  {/* 15-MODULE HAMBURGER DRAWER (WITH LOGOUT INSIDE) */}
  {drawerOpen && (
    <div className="fixed inset-0 z-50 flex justify-end">
      <div className="fixed inset-0 bg-[#061326]/65 backdrop-blur-sm" onClick={() => setDrawerOpen(false)} />
      <aside role="dialog" aria-modal="true" aria-label="15 Banking Modules" className="relative z-10 w-80 max-w-[90vw] h-full bg-gradient-to-b from-[#061326] to-[#0B1F3A] text-white border-l border-[#C59B27]/35 flex flex-col shadow-2xl">
        <div className="p-4 border-b border-white/10 flex items-center justify-between">
          <div>
            <div className="font-serif font-bold text-base">Shams Bank &amp; Co.</div>
            <div className="text-[11px] text-slate-400">15-Module Unified Banking</div>
          </div>
          <button type="button" aria-label="Close menu" onClick={() => setDrawerOpen(false)} className="p-1.5 rounded-lg hover:bg-white/10">
            <X className="w-5 h-5" />
          </button>
        </div>
        <nav className="flex-1 overflow-y-auto p-3 space-y-1">
          {MODULES.map((m, idx) => (
            <button
              key={m.id}
              type="button"
              onClick={() => navigateTo(m.id)}
              className={`w-full flex items-center gap-2.5 px-3 py-2 rounded-xl text-xs font-semibold text-left transition ${
                route === m.id ? 'elite-gold-btn text-[#061326] font-extrabold' : 'text-slate-200 hover:bg-white/10'
              }`}
            >
              <span className="w-5 h-5 rounded-md text-[10px] font-extrabold flex items-center justify-center bg-white/10">{idx + 1}</span>
              <span>{m.label}</span>
            </button>
          ))}
        </nav>
        <div className="p-3 border-t border-white/10 space-y-2">
          <button
            type="button"
            onClick={() => {
              setDrawerOpen(false);
              setSessionLocked(true);
            }}
            className="w-full py-2 px-3 rounded-xl bg-white/10 hover:bg-white/15 text-xs font-bold text-[#E5C86F]"
          >
            {t('lockVault')}
          </button>
          <button
            type="button"
            onClick={handleLogout}
            className="w-full py-2.5 px-3 rounded-xl bg-rose-500/20 hover:bg-rose-600 border border-rose-400/40 text-rose-200 hover:text-white flex items-center justify-center gap-2 text-xs font-extrabold transition"
          >
            <LogOut className="w-4 h-4" /> {t('logout')} ({localizedUserName})
          </button>
        </div>
      </aside>
    </div>
  )}

  {/* SPOTLIGHT SEARCH MODAL (⌘K) */}
  {cmdkOpen && (
    <div className="fixed inset-0 z-50 bg-[#061326]/70 backdrop-blur-sm flex items-start justify-center pt-16 px-4" onClick={() => setCmdkOpen(false)}>
      <div role="dialog" aria-modal="true" aria-label="Spotlight Search" onClick={(e) => e.stopPropagation()} className="w-full max-w-lg rounded-2xl bg-white border border-[#C59B27]/40 shadow-2xl overflow-hidden">
        <div className="px-4 py-3 bg-[#0B1F3A] text-white flex justify-between items-center text-sm font-bold">
          <span className="font-serif">Shams Bank Spotlight Search (⌘K)</span>
          <button type="button" aria-label="Close search" onClick={() => setCmdkOpen(false)}>
            <X className="w-4 h-4" />
          </button>
        </div>
        <div className="p-4">
          <input
            autoFocus
            type="search"
            aria-label="Spotlight search"
            value={cmdkQuery}
            onChange={(e) => setCmdkQuery(e.target.value)}
            onKeyDown={(e: KeyboardEvent<HTMLInputElement>) => {
              if (e.key === 'Escape') setCmdkOpen(false);
            }}
            placeholder="Search modules, Zomato, Nykaa, Amazon, Cards..."
            className="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm mb-3"
          />
          <div className="space-y-1.5 max-h-72 overflow-y-auto">
            {[
              ...MODULES.map((m) => ({
                label: m.label,
                sub: m.group,
                run: () => {
                  setCmdkOpen(false);
                  navigateTo(m.id);
                },
              })),
              ...SHOPPING_BRANDS.map((b) => ({
                label: b.brand,
                sub: `${b.pill} (${b.code})`,
                run: () => {
                  setCmdkOpen(false);
                  openPartnerSite(b.code);
                },
              })),
            ]
              .filter((it) => !cmdkQuery.trim() || `${it.label} ${it.sub}`.toLowerCase().includes(cmdkQuery.trim().toLowerCase()))
              .slice(0, 8)
              .map((it) => (
                <button
                  key={`${it.label}-${it.sub}`}
                  type="button"
                  onClick={it.run}
                  className="w-full flex items-center justify-between px-3 py-2 rounded-xl bg-[#FAF7F0] hover:bg-[#FEF7E0] text-left"
                >
                  <div>
                    <div className="text-xs font-bold text-[#0B1F3A]">{it.label}</div>
                    <div className="text-[11px] text-[#5B6472]">{it.sub}</div>
                  </div>
                  <span className="text-xs font-bold text-[#8B6A12]">→</span>
                </button>
              ))}
          </div>
        </div>
      </div>
    </div>
  )}

  {/* CUSTOMER CARE HUB MODAL */}
  {careOpen && (
    <div className="fixed inset-0 z-50 bg-[#061326]/70 backdrop-blur-sm flex items-center justify-center p-4" onClick={() => setCareOpen(false)}>
      <div role="dialog" aria-modal="true" aria-label="24x7 Customer Care Hub" onClick={(e) => e.stopPropagation()} className="w-full max-w-xl rounded-2xl bg-white border border-[#C59B27]/40 shadow-2xl overflow-hidden">
        <div className="px-5 py-4 bg-[#0B1F3A] text-white flex justify-between items-center">
          <h3 className="font-serif font-bold text-base">Shams Bank &amp; Co. — 24×7 Customer Care Hub</h3>
          <button type="button" aria-label="Close customer care" onClick={() => setCareOpen(false)}>
            <X className="w-5 h-5" />
          </button>
        </div>
        <div className="p-5 grid grid-cols-1 sm:grid-cols-3 gap-3 text-xs">
          <div className="p-3.5 rounded-xl border border-slate-200">
            <strong className="text-emerald-700">24×7 Toll-Free</strong>
            <div className="font-mono text-base font-extrabold text-[#0B1F3A] mt-1">1800-108-7426</div>
          </div>
          <div className="p-3.5 rounded-xl border border-slate-200">
            <strong className="text-rose-700">Emergency Card Block</strong>
            <button
              type="button"
              onClick={() => {
                setCardFrozen(true);
                setCareOpen(false);
                showToast('Card frozen immediately.');
              }}
              className="mt-2 px-3 py-1.5 rounded-lg bg-[#0B1F3A] text-white font-bold"
            >
              Freeze Card
            </button>
          </div>
          <div className="p-3.5 rounded-xl border border-slate-200">
            <strong className="text-[#8B6A12]">Cybercrime Desk</strong>
            <div className="font-mono text-base font-extrabold text-[#0B1F3A] mt-1">1930</div>
          </div>
        </div>
      </div>
    </div>
  )}

  {/* SHAMS AI CONCIERGE FLOATING VOICE + TEXT CHATBOT */}
  <ShamsAiConcierge
    siteLang={siteLang}
    userName={authUser.name}
    savingsPaise={savingsPaise}
    currentPaise={currentPaise}
    fdPaise={fdPaise}
    cardFrozen={cardFrozen}
    onFreezeCard={() => {
      setCardFrozen(true);
      showToast('Card frozen immediately by Shams AI Concierge.');
    }}
    onNavigate={navigateTo}
    onScrollTo={scrollToSection}
    onOpenCare={() => setCareOpen(true)}
    onLockVault={() => setSessionLocked(true)}
    onToast={showToast}
    t={t}
  />

  {/* TOAST STATUS BAR */}
  {toastMsg && (
    <div role="status" aria-live="polite" className="fixed bottom-36 md:bottom-24 right-5 z-50 bg-[#0B1F3A] text-white px-4 py-3 rounded-xl text-xs font-bold shadow-2xl border-l-4 border-[#E5C86F]">
      {toastMsg}
    </div>
  )}
</div>


);
}
SHAMS_EOF

echo ""
echo ""
echo "  SUCCESS! All 11 files & folders created for Shams Bank & Co."
echo ""
echo ""
ls -la
echo ""
echo "--- public/ ---"
ls -la public
echo "--- src/ ---"
ls -la src
echo ""
echo "Next step — push all 11 files cleanly to GitHub:"
echo "  rm -f setup-shams-bank.sh && git add . && git commit -m 'Initial commit: Shams Bank & Co. Vite 8 + React 19 portal' && git push"
echo ""
echo "Optional — verify build right now:"
echo "  npm install && npm run build"
echo "=================================================================="
