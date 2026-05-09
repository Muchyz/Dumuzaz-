#!/bin/bash

echo "🚀 Setting up Dumuzaz Mabati component structure..."

# ── CREATE DIRECTORIES ────────────────────────────────────────────
mkdir -p src/styles
mkdir -p src/components/shared
mkdir -p src/components/Navbar
mkdir -p src/components/Hero
mkdir -p src/components/Marquee
mkdir -p src/components/Products
mkdir -p src/components/HowToOrder
mkdir -p src/components/Pricing
mkdir -p src/components/Mpesa
mkdir -p src/components/WhyUs
mkdir -p src/components/Testimonials
mkdir -p src/components/FAQ
mkdir -p src/components/Contact
mkdir -p src/components/Footer
mkdir -p src/components/CartDrawer
mkdir -p src/components/MpesaModal
mkdir -p src/components/Toast

echo "✅ Directories created"

# ── helpers.js ───────────────────────────────────────────────────
cat > src/components/shared/helpers.js << 'EOF'
export function genRef() {
  return "DMF-" + new Date().getFullYear() + "-" + Math.floor(1000 + Math.random() * 9000);
}

export function kes(n) {
  return "KES " + n.toLocaleString();
}

export function wa(msg) {
  window.open("https://wa.me/254785688760?text=" + encodeURIComponent(msg), "_blank");
}
EOF
echo "✅ helpers.js"

# ── constants.jsx ─────────────────────────────────────────────────
cat > src/components/shared/constants.jsx << 'EOF'
export const PRODUCTS = [
  { id: 1, name: "Box Profile", desc: "Heavy-duty box profile iron sheets. Ideal for industrial, commercial and residential roofing.", category: "box", bgCls: "bg-box", ghost: "BP", icon: "🏗️", g30: 400, g28: 520, badge: "BESTSELLER", badgeCls: "red" },
  { id: 2, name: "Corrugated Mabati", desc: "Classic wavy corrugated sheets. Lightweight yet strong. Rust-resistant galvanized coating.", category: "corrugated", bgCls: "bg-corr", ghost: "CG", icon: "〰️", g30: 350, g28: 420, badge: "POPULAR", badgeCls: "red" },
  { id: 3, name: "Ordinary Mabati", desc: "Reliable standard iron sheets suitable for all residential and light commercial applications.", category: "corrugated", bgCls: "bg-corr", ghost: "OM", icon: "🏠", g30: 300, g28: 400, badge: null, badgeCls: "" },
  { id: 4, name: "Versatile Mabati", desc: "Multi-profile versatile sheets for roofing and wall cladding. Compatible with most purlin systems.", category: "box", bgCls: "bg-box", ghost: "VM", icon: "📦", g30: 550, g28: 650, badge: "PREMIUM", badgeCls: "gold" },
  { id: 5, name: "Roman Tile", desc: "Elegant Roman tile profile. The classic tile look with the durability of galvanized steel.", category: "tiles", bgCls: "bg-tile", ghost: "RT", icon: "🏛️", g30: 600, g28: 720, badge: "PREMIUM", badgeCls: "gold" },
  { id: 6, name: "Steel Trusses", desc: "Engineered steel roof trusses for any span. Custom configurations available.", category: "trusses", bgCls: "bg-truss", ghost: "ST", icon: "🔩", g30: null, g28: null, badge: "CUSTOM", badgeCls: "grey" },
];

export const FAQS = [
  { q: "What is the minimum order quantity?", a: "There is no minimum for sheets — order as few as 1. Steel trusses have a minimum based on span and configuration." },
  { q: "Which areas do you deliver to?", a: "We deliver nationwide across Kenya — Nairobi, Mombasa, Kisumu, Nakuru, Eldoret, Thika, and all upcountry locations." },
  { q: "How long does delivery take?", a: "Nairobi and within 50km: same-day or next business day. Upcountry destinations: 2–4 business days." },
  { q: "Can I pay in installments?", a: "For large orders above KES 50,000 we can discuss flexible payment terms. Standard orders require full payment before dispatch." },
  { q: "Do you offer cutting to size?", a: "Yes! We cut sheets to your exact specifications at the factory. Custom lengths available with a small cutting fee." },
  { q: "What's the difference between G28 and G30?", a: "G30 (0.30mm) is standard — lighter and affordable. G28 (0.28mm) is heavy-duty, best for industrial buildings or high-rainfall areas." },
];

export const TESTIMONIALS = [
  { name: "James Kariuki", role: "Contractor, Ruiru", text: "Dumuzaz has been my go-to roofing supplier for 8 years. Best G28 box profile quality on Mombasa Road, fast delivery, and prices that beat everyone else consistently.", init: "JK" },
  { name: "Wanjiku Mwangi", role: "Property Developer, Thika Road", text: "Ordered 600 sheets for a residential estate project. M-Pesa payment was seamless and they delivered within 24 hours. Consistently excellent quality every time.", init: "WM" },
  { name: "Samuel Odhiambo", role: "Building Contractor, Kisumu", text: "Their Roman Tiles give the best finish at factory prices. WhatsApp ordering is easy even when managing multiple sites upcountry.", init: "SO" },
  { name: "Fatuma Hassan", role: "Hardware Owner, Mombasa", text: "We stock Dumuzaz products in our hardware store. Our customers love the quality and the team is always responsive over WhatsApp.", init: "FH" },
];

export const WHY_ITEMS = [
  { title: "60+ Years Experience", desc: "Serving Kenya since 1961. Three generations of roofing expertise and a track record you can trust." },
  { title: "All Gauges Available", desc: "G28 heavy-duty and G30 standard gauge in all profiles. Factory stock — never out of supply." },
  { title: "Nationwide Fast Delivery", desc: "Same-day in Nairobi. 2–4 days upcountry. We deliver to your exact construction site address." },
  { title: "M-Pesa Payments", desc: "Pay via M-Pesa Paybill 247247 in under 60 seconds. STK Push straight to your phone." },
  { title: "Factory-Direct Prices", desc: "No middlemen, no markups. We are the factory, so you get the best price guaranteed." },
  { title: "Expert Technical Advice", desc: "Not sure which gauge or profile? Our experienced team will guide you based on your building needs." },
];

export const MARQUEE_TEXT = "BOX PROFILE FROM KES 400 · CORRUGATED FROM KES 350 · ROMAN TILES FROM KES 600 · STEEL TRUSSES AVAILABLE · NATIONWIDE DELIVERY · M-PESA PAYBILL 247247 · ACCOUNT 0040179069768 · ";

export const WA_SVG = (
  <svg viewBox="0 0 24 24" fill="currentColor">
    <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347z"/>
    <path d="M12 0C5.373 0 0 5.373 0 12c0 2.12.554 4.11 1.523 5.837L.057 23.882a.5.5 0 0 0 .612.612l6.045-1.466A11.953 11.953 0 0 0 12 24c6.627 0 12-5.373 12-12S18.627 0 12 0zm0 22c-1.97 0-3.8-.56-5.35-1.53l-.38-.23-3.94.955.97-3.84-.25-.4A9.96 9.96 0 0 1 2 12C2 6.477 6.477 2 12 2s10 4.477 10 10-4.477 10-10 10z"/>
  </svg>
);

export const PHONE_SVG = (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" width="16" height="16">
    <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.85 12 19.79 19.79 0 0 1 1.8 3.38a2 2 0 0 1 1.99-2.18h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L8.09 9a16 16 0 0 0 6.91 6.91l.94-.94a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z"/>
  </svg>
);

export const CART_SVG = (
  <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
    <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
    <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/>
  </svg>
);

export const PIN_SVG = (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/>
  </svg>
);
EOF
echo "✅ constants.jsx"

# ── globals.css ───────────────────────────────────────────────────
cat > src/styles/globals.css << 'EOF'
@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;0,900;1,400;1,700;1,900&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=DM+Mono:wght@400;500&display=swap');

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
  --white: #FFFFFF;
  --off-white: #FAFAFA;
  --paper: #F7F5F2;
  --paper-2: #F0EDE8;
  --paper-3: #E8E3DC;
  --steel: #1B3A5C;
  --steel-2: #2A527D;
  --steel-3: #3D6E9E;
  --steel-light: #EAF0F7;
  --steel-pale: #F2F6FA;
  --red: #C0392B;
  --red-2: #E74C3C;
  --red-light: #FEF0EE;
  --gold: #B8860B;
  --gold-2: #DAA520;
  --gold-light: #FBF3DC;
  --wa: #25D366;
  --wa-dark: #1DA851;
  --ink: #0D0D0D;
  --ink-2: #1A1A1A;
  --ink-mid: #4A4A4A;
  --ink-light: #888888;
  --ink-ghost: #BBBBBB;
  --border: rgba(0,0,0,0.07);
  --border-mid: rgba(0,0,0,0.12);
  --border-strong: rgba(0,0,0,0.18);
  --shadow-xs: 0 1px 4px rgba(0,0,0,0.06);
  --shadow-sm: 0 2px 12px rgba(0,0,0,0.08);
  --shadow-md: 0 8px 32px rgba(0,0,0,0.10);
  --shadow-lg: 0 24px 64px rgba(0,0,0,0.12);
  --shadow-xl: 0 40px 100px rgba(0,0,0,0.14);
  --font-display: 'Playfair Display', Georgia, serif;
  --font-body: 'DM Sans', sans-serif;
  --font-mono: 'DM Mono', monospace;
  --max-w: 1280px;
  --nav-h: 72px;
  --radius: 16px;
  --radius-sm: 8px;
  --ease: cubic-bezier(0.25, 0.46, 0.45, 0.94);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
}

html { scroll-behavior: smooth; }
body {
  background: var(--white);
  color: var(--ink);
  font-family: var(--font-body);
  font-size: 16px;
  line-height: 1.6;
  overflow-x: hidden;
  cursor: none;
}
@media (max-width: 768px) { body { cursor: auto; } }

.container { max-width: var(--max-w); margin: 0 auto; padding: 0 2rem; }

.sec-label {
  font-family: var(--font-mono); font-size: 0.62rem;
  letter-spacing: 0.25em; text-transform: uppercase;
  color: var(--steel); margin-bottom: 0.6rem;
  display: flex; align-items: center; gap: 0.6rem;
}
.sec-label::before { content:''; display:inline-block; width:20px; height:2px; background:var(--steel); border-radius:2px; }

.sec-h2 {
  font-family: var(--font-display);
  font-size: clamp(1.9rem, 3vw, 2.8rem);
  font-weight: 900; color: var(--ink); line-height: 1.1;
  letter-spacing: -0.02em;
}
.sec-h2 em { color: var(--steel); font-style: italic; }

.reveal { opacity: 0; transform: translateY(24px); transition: all 0.65s var(--ease); }
.reveal.vis { opacity: 1; transform: translateY(0); }

.scroll-bar {
  position: fixed; top: 0; left: 0; height: 2px;
  background: linear-gradient(90deg, var(--steel), var(--steel-3));
  z-index: 9999; transition: width 0.08s linear; pointer-events: none;
}

.cur-dot {
  width: 7px; height: 7px; background: var(--red);
  border-radius: 50%; position: fixed; top: 0; left: 0;
  pointer-events: none; z-index: 99999;
  transform: translate(-50%,-50%);
  transition: transform 0.1s var(--ease);
}
.cur-ring {
  width: 34px; height: 34px;
  border: 1.5px solid var(--steel);
  border-radius: 50%; position: fixed; top: 0; left: 0;
  pointer-events: none; z-index: 99998;
  transform: translate(-50%,-50%);
  opacity: 0.5;
}
@media (max-width: 768px) { .cur-dot, .cur-ring { display: none; } }

.toast-wrap {
  position: fixed; bottom: 2rem; left: 50%; transform: translateX(-50%);
  z-index: 5000; display: flex; flex-direction: column;
  gap: 0.5rem; align-items: center; pointer-events: none;
}
.toast {
  background: var(--white); border: 1.5px solid var(--border);
  border-left: 3px solid var(--wa);
  border-radius: var(--radius-sm); padding: 0.7rem 1.4rem;
  font-family: var(--font-body); font-size: 0.84rem; color: var(--ink);
  display: flex; align-items: center; gap: 0.5rem;
  box-shadow: var(--shadow-md); white-space: nowrap;
  animation: toastIn 0.3s var(--ease) forwards, toastOut 0.3s var(--ease) 2.5s forwards;
}
@keyframes toastIn { from{transform:translateY(12px);opacity:0} to{transform:translateY(0);opacity:1} }
@keyframes toastOut { from{opacity:1} to{opacity:0;transform:translateY(-8px)} }

.float-wa {
  position: fixed; bottom: 2.5rem; right: 2rem;
  background: var(--wa); color: #fff;
  width: 56px; height: 56px; border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  box-shadow: 0 6px 24px rgba(37,211,102,0.4);
  cursor: pointer; z-index: 900; border: none;
  opacity: 0; transform: scale(0.5);
  transition: all 0.35s var(--ease-spring);
}
.float-wa.vis { opacity: 1; transform: scale(1); }
.float-wa:hover { transform: scale(1.12); background: var(--wa-dark); }
.float-wa svg { width: 26px; height: 26px; }
@media (max-width: 768px) { .float-wa { display: none; } }

.mob-bar {
  display: none; position: fixed; bottom: 0; left: 0; right: 0;
  background: var(--white); border-top: 1px solid var(--border);
  z-index: 800; grid-template-columns: 1fr 1fr 1fr;
  box-shadow: 0 -4px 20px rgba(0,0,0,0.06);
}
.mob-btn {
  display: flex; flex-direction: column; align-items: center;
  justify-content: center; padding: 0.7rem 0.5rem; gap: 0.2rem;
  background: none; border: none; cursor: pointer;
  font-family: var(--font-mono); font-size: 0.58rem;
  letter-spacing: 0.08em; text-transform: uppercase;
  font-weight: 500; color: var(--ink-light); transition: color 0.2s;
}
.mob-btn.wa { color: var(--wa); }
.mob-btn svg { width: 22px; height: 22px; }
@media (max-width: 768px) { .mob-bar { display: grid; } }

::-webkit-scrollbar { width: 5px; }
::-webkit-scrollbar-track { background: var(--paper); }
::-webkit-scrollbar-thumb { background: var(--border-mid); border-radius: 3px; }
::-webkit-scrollbar-thumb:hover { background: var(--steel-3); }
EOF
echo "✅ globals.css"

# ── Navbar ────────────────────────────────────────────────────────
cat > src/components/Navbar/Navbar.jsx << 'EOF'
import './Navbar.css';
import { CART_SVG, PHONE_SVG, WA_SVG } from '../shared/constants';
import { wa } from '../shared/helpers';

export default function Navbar({ count, badgePulse, onCartOpen, onScrollTo, menuOpen, setMenuOpen }) {
  return (
    <>
      <nav className="nav">
        <div className="nav-inner">
          <div className="logo" onClick={() => onScrollTo('hero')}>
            <div className="logo-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/>
              </svg>
            </div>
            <div className="logo-text">
              <span className="logo-main">DUMUZAZ</span>
              <span className="logo-sub">Mabati Factory Ltd</span>
            </div>
          </div>
          <div className="nav-links">
            {[['products','Products'],['pricing','Pricing'],['how-to-order','How to Order'],['contact','Contact']].map(([id,label]) => (
              <button key={id} className="nav-link" onClick={() => onScrollTo(id)}>{label}</button>
            ))}
          </div>
          <div className="nav-actions">
            <button className="btn-nav-call" onClick={() => window.open('tel:0785688760')}>
              {PHONE_SVG} 0785 688 760
            </button>
            <button className="btn-nav-wa" onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI need roofing materials urgently.\n📍 My location: [Enter area]\n\nThank you!")}>
              💬 WhatsApp
            </button>
            <button className="cart-btn" onClick={onCartOpen}>
              {CART_SVG}
              {count > 0 && <span className={`cart-badge${badgePulse ? ' pulse' : ''}`}>{count}</span>}
            </button>
            <button className={`hamburger${menuOpen ? ' open' : ''}`} onClick={() => setMenuOpen(!menuOpen)}>
              <span/><span/><span/>
            </button>
          </div>
        </div>
      </nav>
      <div className={`mobile-menu${menuOpen ? ' open' : ''}`}>
        {[['products','Products'],['pricing','Pricing'],['how-to-order','How to Order'],['contact','Contact']].map(([id,label]) => (
          <button key={id} className="nav-link" style={{ fontSize: '1.4rem' }} onClick={() => onScrollTo(id)}>{label}</button>
        ))}
        <button className="btn-wa-pill" style={{ marginTop: '1rem' }} onClick={() => { setMenuOpen(false); wa("Hi! I'd like to get a quote from Dumuzaz Mabati Factory."); }}>💬 WhatsApp Us</button>
        <button className="btn-nav-call" onClick={() => window.open('tel:0785688760')}>📞 Call Now</button>
      </div>
    </>
  );
}
EOF

cat > src/components/Navbar/Navbar.css << 'EOF'
.nav {
  position: fixed; top: 0; left: 0; right: 0; z-index: 1000;
  height: var(--nav-h); background: var(--white);
  border-bottom: 1px solid var(--border); box-shadow: var(--shadow-xs);
  display: flex; align-items: center; padding: 0 2rem;
}
.nav-inner {
  max-width: var(--max-w); margin: 0 auto; width: 100%;
  display: flex; align-items: center; justify-content: space-between;
}
.logo { display: flex; align-items: center; gap: 0.75rem; cursor: pointer; text-decoration: none; }
.logo-icon {
  width: 38px; height: 38px; border-radius: 8px;
  background: linear-gradient(135deg, var(--steel), var(--steel-2));
  display: flex; align-items: center; justify-content: center; flex-shrink: 0;
}
.logo-icon svg { width: 20px; height: 20px; }
.logo-text { display: flex; flex-direction: column; line-height: 1.1; }
.logo-main { font-family: var(--font-display); font-weight: 700; font-size: 1.15rem; color: var(--steel); letter-spacing: -0.01em; }
.logo-sub { font-family: var(--font-mono); font-size: 0.48rem; letter-spacing: 0.2em; text-transform: uppercase; color: var(--ink-light); }
.nav-links { display: flex; gap: 2rem; align-items: center; }
.nav-link {
  font-family: var(--font-body); font-weight: 600; font-size: 0.78rem;
  letter-spacing: 0.08em; text-transform: uppercase;
  color: var(--ink-mid); background: none; border: none;
  cursor: pointer; padding: 0.3rem 0; position: relative; transition: color 0.2s;
}
.nav-link::after {
  content: ''; position: absolute; bottom: -2px; left: 0;
  width: 0; height: 2px; background: var(--steel);
  transition: width 0.25s var(--ease); border-radius: 2px;
}
.nav-link:hover { color: var(--steel); }
.nav-link:hover::after { width: 100%; }
.nav-actions { display: flex; align-items: center; gap: 0.6rem; }
.btn-nav-call {
  background: var(--white); color: var(--ink);
  font-family: var(--font-body); font-weight: 600; font-size: 0.78rem;
  padding: 0.5rem 1rem; border-radius: 50px; border: 1.5px solid var(--border-strong);
  cursor: pointer; display: flex; align-items: center; gap: 0.4rem;
  transition: all 0.2s; white-space: nowrap;
}
.btn-nav-call:hover { border-color: var(--steel); color: var(--steel); }
.btn-nav-wa {
  background: var(--wa); color: #fff;
  font-family: var(--font-body); font-weight: 700; font-size: 0.78rem;
  padding: 0.5rem 1rem; border-radius: 50px; border: none;
  cursor: pointer; display: flex; align-items: center; gap: 0.4rem;
  transition: all 0.2s; white-space: nowrap;
}
.btn-nav-wa:hover { background: var(--wa-dark); transform: translateY(-1px); }
.cart-btn {
  position: relative; background: none; border: none; cursor: pointer;
  padding: 0.5rem; color: var(--ink-mid); width: 40px; height: 40px;
  display: flex; align-items: center; justify-content: center;
  border-radius: 50%; transition: background 0.2s;
}
.cart-btn:hover { background: var(--paper); color: var(--steel); }
.cart-badge {
  position: absolute; top: 2px; right: 2px; background: var(--red); color: #fff;
  font-family: var(--font-mono); font-size: 0.58rem; width: 16px; height: 16px;
  border-radius: 50%; display: flex; align-items: center; justify-content: center;
  font-weight: 500; border: 2px solid var(--white);
}
.cart-badge.pulse { animation: badgepulse 0.4s var(--ease-spring); }
@keyframes badgepulse { 0%,100%{transform:scale(1)} 50%{transform:scale(1.7)} }
.hamburger { display: none; flex-direction: column; gap: 5px; background: none; border: none; cursor: pointer; padding: 0.5rem; }
.hamburger span { display: block; width: 22px; height: 2px; background: var(--ink); border-radius: 2px; transition: all 0.3s; }
.hamburger.open span:nth-child(1) { transform: translateY(7px) rotate(45deg); }
.hamburger.open span:nth-child(2) { opacity: 0; }
.hamburger.open span:nth-child(3) { transform: translateY(-7px) rotate(-45deg); }
.mobile-menu {
  position: fixed; inset: 0; background: var(--white); z-index: 999;
  display: flex; flex-direction: column; align-items: center; justify-content: center;
  gap: 2rem; opacity: 0; pointer-events: none; transition: opacity 0.3s; padding: 2rem;
}
.mobile-menu.open { opacity: 1; pointer-events: all; }
.btn-wa-pill {
  background: var(--wa); color: #fff;
  font-family: var(--font-body); font-weight: 700; font-size: 0.9rem;
  padding: 0.85rem 2rem; border-radius: 50px; border: none;
  cursor: pointer; transition: all 0.25s; display: flex; align-items: center; gap: 0.45rem;
}
.btn-wa-pill:hover { background: var(--wa-dark); transform: translateY(-2px); }
@media (max-width: 768px) {
  .nav { padding: 0 1rem; }
  .nav-links, .btn-nav-wa, .btn-nav-call { display: none; }
  .hamburger { display: flex; }
}
EOF
echo "✅ Navbar"

# ── Hero ──────────────────────────────────────────────────────────
cat > src/components/Hero/Hero.jsx << 'EOF'
import { useEffect, useRef, useState } from 'react';
import './Hero.css';
import { PRODUCTS } from '../shared/constants';
import { kes, wa } from '../shared/helpers';

const TW_WORDS = ["Box Profile Sheets", "Roman Tile Sheets", "Corrugated Mabati", "Steel Trusses"];

export default function Hero({ onScrollTo, statsVis, ctrs, statsRef }) {
  const [twIdx, setTwIdx] = useState(0);
  const [twTxt, setTwTxt] = useState('');
  const [twDel, setTwDel] = useState(false);

  useEffect(() => {
    const word = TW_WORDS[twIdx];
    let t;
    if (!twDel) {
      if (twTxt.length < word.length) t = setTimeout(() => setTwTxt(word.slice(0, twTxt.length + 1)), 75);
      else t = setTimeout(() => setTwDel(true), 2200);
    } else {
      if (twTxt.length > 0) t = setTimeout(() => setTwTxt(twTxt.slice(0, -1)), 40);
      else { setTwDel(false); setTwIdx((twIdx + 1) % TW_WORDS.length); }
    }
    return () => clearTimeout(t);
  }, [twTxt, twDel, twIdx]);

  return (
    <section className="hero" id="hero">
      <div className="hero-inner">
        <div>
          <div className="hero-eyebrow">Kenya's No.1 Roofing Supplier</div>
          <h1 className="hero-h1">
            Premium Roofing<br/>Materials,
            <span className="red-it">Delivered.</span>
          </h1>
          <div className="hero-typewriter">
            <span>Now stocking:&nbsp;</span>
            <span style={{ color: 'var(--steel-2)', fontStyle: 'italic' }}>{twTxt}</span>
            <span className="tw-cursor" />
          </div>
          <p className="hero-sub">
            Factory-direct pricing on Box Profile, Corrugated, Roman Tiles &amp; Steel Trusses.
            Trusted by Kenya's contractors and property developers since 1961.
          </p>
          <div className="hero-ctas">
            <button className="btn-red" onClick={() => onScrollTo('products')}>🛒 Shop Now</button>
            <button className="btn-wa-pill" onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI need roofing materials urgently.\n📍 My location: [Enter area]\n\nThank you!")}>💬 Get Free Quote</button>
          </div>
          <div className="trust-badges">
            {['✓ Since 1961','✓ M-Pesa Ready','✓ Nationwide Delivery','✓ Factory Prices'].map(b => (
              <span key={b} className="tbadge">{b}</span>
            ))}
          </div>
          <div className="hero-stats" ref={statsRef}>
            {[
              { n: ctrs.y + '+', l: 'Years Experience' },
              { n: ctrs.p + '+', l: 'Projects Done' },
              { n: ctrs.pr, l: 'Products' },
              { n: ctrs.r + '★', l: 'Rating' },
            ].map((s, i) => (
              <div key={i} className={`hstat${statsVis ? ' vis' : ''}`} style={{ transitionDelay: `${i * 0.12}s` }}>
                <span className="hstat-num">{s.n}</span>
                <span className="hstat-lbl">{s.l}</span>
              </div>
            ))}
          </div>
        </div>
        <div className="hero-card">
          <div className="hcard-inner">
            <div className="hcard-from">Starting From</div>
            <div className="hcard-price">KES 300</div>
            <div className="hcard-price-sub">per sheet · factory direct</div>
            <div className="hcard-list">
              {PRODUCTS.filter(p => p.g30).map(p => (
                <div key={p.id} className="hcard-row">
                  <span className="hcard-name">{p.name}</span>
                  <span className="hcard-p">{kes(p.g30)}</span>
                </div>
              ))}
            </div>
            <button className="hcard-cta" onClick={() => onScrollTo('products')}>View All Products →</button>
          </div>
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/Hero/Hero.css << 'EOF'
.hero {
  min-height: 100vh; background: var(--white);
  padding-top: var(--nav-h); display: flex; align-items: center;
  position: relative; overflow: hidden;
}
.hero-inner {
  max-width: var(--max-w); margin: 0 auto; width: 100%;
  padding: 5rem 2rem 4rem;
  display: grid; grid-template-columns: 1.1fr 0.9fr; gap: 5rem; align-items: center;
}
.hero-eyebrow {
  font-family: var(--font-mono); font-size: 0.65rem;
  letter-spacing: 0.25em; text-transform: uppercase;
  color: var(--steel); margin-bottom: 1.5rem;
  display: flex; align-items: center; gap: 0.75rem;
}
.hero-eyebrow::before { content: '—'; }
.hero-h1 {
  font-family: var(--font-display); font-size: clamp(2.8rem, 5vw, 5rem);
  font-weight: 900; line-height: 1.0; color: var(--steel);
  letter-spacing: -0.02em; margin-bottom: 1.25rem;
}
.hero-h1 .red-it { color: var(--red); font-style: italic; display: block; }
.hero-typewriter {
  font-family: var(--font-display); font-style: italic;
  font-size: clamp(1rem, 1.8vw, 1.4rem); color: var(--steel-2);
  font-weight: 400; min-height: 2em; margin-bottom: 1.25rem;
  display: flex; align-items: center; gap: 0.4rem; flex-wrap: wrap;
}
.tw-cursor {
  display: inline-block; width: 2px; height: 1.1em;
  background: var(--steel); animation: blink 0.8s step-end infinite; vertical-align: middle;
}
@keyframes blink { 0%,100%{opacity:1} 50%{opacity:0} }
.hero-sub { font-family: var(--font-body); font-size: 1rem; color: var(--ink-mid); line-height: 1.8; max-width: 500px; margin-bottom: 2rem; }
.hero-ctas { display: flex; gap: 0.75rem; flex-wrap: wrap; margin-bottom: 2.5rem; }
.btn-red {
  background: var(--red); color: #fff; font-family: var(--font-body); font-weight: 700;
  font-size: 0.9rem; padding: 0.85rem 2rem; border-radius: 50px; border: none;
  cursor: pointer; transition: all 0.25s; display: flex; align-items: center; gap: 0.45rem;
  box-shadow: 0 4px 20px rgba(192,57,43,0.3);
}
.btn-red:hover { background: var(--red-2); transform: translateY(-2px); box-shadow: 0 8px 28px rgba(192,57,43,0.35); }
.btn-wa-pill {
  background: var(--wa); color: #fff; font-family: var(--font-body); font-weight: 700;
  font-size: 0.9rem; padding: 0.85rem 2rem; border-radius: 50px; border: none;
  cursor: pointer; transition: all 0.25s; display: flex; align-items: center; gap: 0.45rem;
}
.btn-wa-pill:hover { background: var(--wa-dark); transform: translateY(-2px); }
.trust-badges { display: flex; gap: 0.5rem; flex-wrap: wrap; }
.tbadge {
  font-family: var(--font-body); font-size: 0.75rem; font-weight: 500;
  padding: 0.35rem 0.85rem; border-radius: 50px;
  background: var(--paper-2); border: 1px solid var(--border-mid); color: var(--ink-mid); white-space: nowrap;
}
.hero-stats {
  display: grid; grid-template-columns: repeat(4,1fr);
  margin-top: 3.5rem; border-top: 1px solid var(--border-mid); padding-top: 2.5rem;
}
.hstat { padding: 0 1.5rem; border-right: 1px solid var(--border-mid); opacity: 0; transform: translateY(16px); transition: all 0.6s var(--ease); }
.hstat:first-child { padding-left: 0; }
.hstat:last-child { border-right: none; }
.hstat.vis { opacity: 1; transform: translateY(0); }
.hstat-num { font-family: var(--font-display); font-size: 2.2rem; font-weight: 900; color: var(--steel); line-height: 1; display: block; }
.hstat-lbl { font-family: var(--font-mono); font-size: 0.62rem; color: var(--ink-light); display: block; margin-top: 0.25rem; letter-spacing: 0.08em; }
.hero-card {
  background: var(--white); border-radius: 20px; box-shadow: var(--shadow-xl);
  border-top: 4px solid; border-image: linear-gradient(90deg, var(--steel), var(--steel-3)) 1;
  position: relative; overflow: hidden;
}
.hcard-inner { padding: 2rem; }
.hcard-from { font-family: var(--font-mono); font-size: 0.6rem; letter-spacing: 0.2em; text-transform: uppercase; color: var(--gold); margin-bottom: 0.5rem; }
.hcard-price { font-family: var(--font-display); font-size: 3rem; font-weight: 900; color: var(--steel); line-height: 1; margin-bottom: 0.2rem; }
.hcard-price-sub { font-family: var(--font-mono); font-size: 0.7rem; color: var(--ink-ghost); margin-bottom: 1.5rem; }
.hcard-list { display: flex; flex-direction: column; gap: 0.4rem; margin-bottom: 1.5rem; }
.hcard-row { display: flex; justify-content: space-between; align-items: center; padding: 0.6rem 0.75rem; border-radius: var(--radius-sm); }
.hcard-row:nth-child(odd) { background: var(--paper); }
.hcard-name { font-family: var(--font-body); font-weight: 600; font-size: 0.83rem; color: var(--ink-mid); }
.hcard-p { font-family: var(--font-mono); font-size: 0.78rem; color: var(--steel); font-weight: 500; }
.hcard-cta {
  width: 100%; background: var(--steel); color: #fff; font-family: var(--font-body);
  font-weight: 700; font-size: 0.85rem; padding: 0.85rem; border: none;
  border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s;
  display: flex; align-items: center; justify-content: center; gap: 0.4rem;
}
.hcard-cta:hover { background: var(--steel-2); transform: translateY(-1px); }
@media (max-width: 1024px) {
  .hero-inner { grid-template-columns: 1fr; }
  .hero-card { display: none; }
  .hero-stats { grid-template-columns: repeat(2,1fr); gap: 1.5rem; }
  .hstat { border-right: none; padding: 0; }
}
@media (max-width: 768px) {
  .hero-stats { padding-bottom: 80px; }
  .hero-inner { padding-bottom: 6rem; }
}
EOF
echo "✅ Hero"

# ── Marquee ───────────────────────────────────────────────────────
cat > src/components/Marquee/Marquee.jsx << 'EOF'
import './Marquee.css';
import { MARQUEE_TEXT } from '../shared/constants';

export default function Marquee() {
  return (
    <div className="marquee-strip">
      <div className="marquee-inner">
        <span className="marquee-txt">{MARQUEE_TEXT}{MARQUEE_TEXT}</span>
      </div>
    </div>
  );
}
EOF

cat > src/components/Marquee/Marquee.css << 'EOF'
.marquee-strip { height: 48px; background: var(--steel); overflow: hidden; display: flex; align-items: center; }
.marquee-inner { display: flex; white-space: nowrap; animation: marquee 30s linear infinite; }
.marquee-txt { font-family: var(--font-mono); font-size: 0.7rem; font-weight: 400; letter-spacing: 0.15em; color: rgba(255,255,255,0.8); }
@keyframes marquee { 0%{transform:translateX(0)} 100%{transform:translateX(-50%)} }
EOF
echo "✅ Marquee"

# ── Products ──────────────────────────────────────────────────────
cat > src/components/Products/Products.jsx << 'EOF'
import { useState, useMemo } from 'react';
import './Products.css';
import { PRODUCTS } from '../shared/constants';
import { kes, wa } from '../shared/helpers';

export default function Products({ onAddToCart }) {
  const [filter, setFilter] = useState('all');
  const [gauges, setGauges] = useState({});
  const [qtys, setQtys] = useState({});

  const filtered = useMemo(() => filter === 'all' ? PRODUCTS : PRODUCTS.filter(p => p.category === filter), [filter]);

  return (
    <section className="products-sec" id="products">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">Our Products</div>
          <h2 className="sec-h2">Premium Roofing <em>Materials</em></h2>
          <div className="filter-row">
            {[['all','All Products'],['box','Box Profile'],['corrugated','Corrugated'],['tiles','Tiles'],['trusses','Trusses']].map(([v,l]) => (
              <button key={v} className={`ftab${filter === v ? ' active' : ''}`} onClick={() => setFilter(v)}>{l}</button>
            ))}
          </div>
        </div>
        <div className="products-grid">
          {filtered.map((p, i) => {
            const g = gauges[p.id] || 'G30';
            const qty = qtys[p.id] || 1;
            const price = g === 'G30' ? p.g30 : p.g28;
            return (
              <div key={p.id} className="pcard reveal" style={{ transitionDelay: `${(i % 3) * 0.1}s` }}>
                <div className={`pcard-img ${p.bgCls}`}>
                  <div className="pcard-ghost">{p.ghost}</div>
                  <div className="pcard-icon-wrap">{p.icon}</div>
                  <div className="pcard-img-name">{p.name}</div>
                  {p.badge && <span className={`pcard-badge ${p.badgeCls}`}>{p.badge}</span>}
                </div>
                <div className="pcard-body">
                  <div className="pcard-name">{p.name}</div>
                  <div className="pcard-desc">{p.desc}</div>
                  {p.g30 && (
                    <>
                      <div className="gauge-row">
                        {[['G30','G30 Standard'],['G28','G28 Heavy Duty']].map(([gv,gl]) => (
                          <button key={gv} className={`gbtn${g === gv ? ' active' : ''}`}
                            onClick={() => setGauges(prev => ({ ...prev, [p.id]: gv }))}>
                            {gl}
                          </button>
                        ))}
                      </div>
                      <div className="pcard-price">{kes(price)}</div>
                      <div className="pcard-per">per sheet · {g}</div>
                      <div className="qty-row">
                        <button className="qbtn" onClick={() => setQtys(p2 => ({ ...p2, [p.id]: Math.max(1, (p2[p.id] || 1) - 1) }))}>−</button>
                        <input className="qnum" type="number" min="1" value={qty}
                          onChange={e => setQtys(p2 => ({ ...p2, [p.id]: Math.max(1, parseInt(e.target.value) || 1) }))} />
                        <button className="qbtn" onClick={() => setQtys(p2 => ({ ...p2, [p.id]: (p2[p.id] || 1) + 1 }))}>+</button>
                      </div>
                      <button className="btn-add-cart" onClick={() => onAddToCart(p, g, qty)}>🛒 Add to Cart</button>
                      <button className="btn-wa-outline" onClick={() => wa(`Hi Dumuzaz Mabati Factory 👋\n\nI'm interested in *${p.name}*\n📐 Gauge: ${g}\n🔢 Quantity: ${qty} sheets\n\nReady to order!`)}>
                        💬 WhatsApp Quote
                      </button>
                    </>
                  )}
                  {p.category === 'trusses' && (
                    <button className="btn-wa-solid" onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI need a custom quote for Steel Trusses.\n\nPlease advise on availability and pricing.")}>
                      💬 Get Custom Quote
                    </button>
                  )}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/Products/Products.css << 'EOF'
.products-sec { padding: 6rem 0; background: var(--white); }
.filter-row { display: flex; gap: 0.5rem; flex-wrap: wrap; margin-top: 1.75rem; }
.ftab {
  font-family: var(--font-body); font-weight: 600; font-size: 0.78rem;
  letter-spacing: 0.04em; text-transform: uppercase; padding: 0.45rem 1.2rem;
  border-radius: 50px; border: 1.5px solid var(--border-mid);
  background: var(--white); color: var(--ink-mid); cursor: pointer; transition: all 0.2s;
}
.ftab:hover { border-color: var(--steel); color: var(--steel); }
.ftab.active { background: var(--steel); color: #fff; border-color: var(--steel); }
.products-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 1.5rem; margin-top: 2.5rem; }
.pcard {
  background: var(--white); border: 1.5px solid var(--border); border-radius: var(--radius);
  overflow: hidden; transition: all 0.3s var(--ease); display: flex; flex-direction: column; box-shadow: var(--shadow-sm);
}
.pcard:hover { border-color: var(--steel-light); transform: translateY(-6px); box-shadow: var(--shadow-md); }
.pcard-img {
  height: 210px; position: relative; overflow: hidden;
  display: flex; align-items: center; justify-content: center; flex-direction: column; gap: 0.75rem;
}
.pcard-img::after {
  content: ''; position: absolute; inset: 0; pointer-events: none;
  background-image: repeating-linear-gradient(0deg, transparent, transparent 10px, rgba(0,0,0,0.03) 10px, rgba(0,0,0,0.03) 11px);
}
.pcard-img.bg-box { background: linear-gradient(135deg, #EAF0F7, #C8DDF0); }
.pcard-img.bg-corr { background: linear-gradient(135deg, #EAF2EC, #C8DEC8); }
.pcard-img.bg-tile { background: linear-gradient(135deg, #F5EEE8, #ECDDD0); }
.pcard-img.bg-truss { background: linear-gradient(135deg, #F0F0EC, #E0E0D8); }
.pcard-ghost { font-family: var(--font-display); font-size: 5rem; font-weight: 900; color: rgba(27,58,92,0.07); line-height: 1; user-select: none; pointer-events: none; position: absolute; }
.pcard-icon-wrap { width: 64px; height: 64px; border-radius: 50%; background: rgba(255,255,255,0.7); backdrop-filter: blur(4px); display: flex; align-items: center; justify-content: center; font-size: 1.8rem; z-index: 1; box-shadow: 0 4px 16px rgba(0,0,0,0.08); }
.pcard-img-name { font-family: var(--font-mono); font-size: 0.6rem; letter-spacing: 0.18em; text-transform: uppercase; color: var(--steel-2); z-index: 1; font-weight: 500; }
.pcard-badge { position: absolute; top: 0.75rem; left: 0.75rem; font-family: var(--font-body); font-weight: 700; font-size: 0.62rem; letter-spacing: 0.08em; text-transform: uppercase; padding: 0.22rem 0.6rem; border-radius: 50px; z-index: 2; }
.pcard-badge.red { background: var(--red); color: #fff; }
.pcard-badge.gold { background: var(--gold); color: #fff; }
.pcard-badge.grey { background: var(--ink-mid); color: #fff; }
.pcard-body { padding: 1.5rem; flex: 1; display: flex; flex-direction: column; }
.pcard-name { font-family: var(--font-display); font-weight: 700; font-size: 1.1rem; color: var(--ink); margin-bottom: 0.35rem; }
.pcard-desc { font-family: var(--font-body); font-size: 0.82rem; color: var(--ink-light); line-height: 1.6; margin-bottom: 1rem; flex: 1; }
.gauge-row { display: flex; gap: 0.4rem; margin-bottom: 0.85rem; }
.gbtn { flex: 1; padding: 0.42rem 0.5rem; font-family: var(--font-mono); font-size: 0.66rem; font-weight: 500; border: 1.5px solid var(--border-mid); background: var(--paper); color: var(--ink-mid); border-radius: var(--radius-sm); cursor: pointer; transition: all 0.15s; }
.gbtn.active { background: var(--steel); color: #fff; border-color: var(--steel); }
.gbtn:not(.active):hover { border-color: var(--steel); color: var(--steel); }
.pcard-price { font-family: var(--font-display); font-size: 2rem; font-weight: 900; color: var(--steel); line-height: 1; }
.pcard-per { font-family: var(--font-mono); font-size: 0.68rem; color: var(--ink-ghost); margin-bottom: 0.85rem; margin-top: 0.2rem; }
.qty-row { display: flex; align-items: center; border: 1.5px solid var(--border-mid); border-radius: var(--radius-sm); overflow: hidden; width: fit-content; margin-bottom: 0.85rem; }
.qbtn { width: 36px; height: 36px; background: var(--paper); border: none; color: var(--ink-mid); font-size: 1.1rem; cursor: pointer; transition: all 0.15s; font-weight: 700; }
.qbtn:hover { background: var(--steel); color: #fff; }
.qnum { width: 46px; height: 36px; text-align: center; border: none; font-family: var(--font-mono); font-size: 0.88rem; font-weight: 500; color: var(--ink); background: var(--white); outline: none; }
.btn-add-cart { width: 100%; background: var(--red); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.83rem; padding: 0.72rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; margin-bottom: 0.5rem; display: flex; align-items: center; justify-content: center; gap: 0.4rem; }
.btn-add-cart:hover { background: var(--red-2); }
.btn-wa-outline { width: 100%; background: transparent; color: var(--wa-dark); font-family: var(--font-body); font-weight: 600; font-size: 0.78rem; padding: 0.58rem; border: 1.5px solid rgba(37,211,102,0.4); border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.4rem; }
.btn-wa-outline:hover { background: rgba(37,211,102,0.06); border-color: var(--wa); }
.btn-wa-solid { width: 100%; background: var(--wa); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.83rem; padding: 0.72rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.4rem; }
.btn-wa-solid:hover { background: var(--wa-dark); }
@media (max-width: 1024px) { .products-grid { grid-template-columns: repeat(2,1fr); } }
@media (max-width: 768px) { .products-grid { grid-template-columns: 1fr; } }
EOF
echo "✅ Products"

# ── HowToOrder ────────────────────────────────────────────────────
cat > src/components/HowToOrder/HowToOrder.jsx << 'EOF'
import './HowToOrder.css';

const STEPS = [
  { n:'01', icon:'🛒', title:'Browse & Add to Cart', desc:'Browse our range. Select your gauge (G28 or G30), set your quantity, and click Add to Cart. Your cart stays visible in the top bar as you shop.' },
  { n:'02', icon:'📱', title:'Pay via M-Pesa STK Push', desc:'Fill in your name, phone and delivery location. We send an STK Push to your phone — just enter your PIN. Payment confirmed instantly, no queues.' },
  { n:'03', icon:'🚛', title:'We Deliver to Your Site', desc:'Payment confirmed, we call you within 30 minutes to arrange delivery. Same-day in Nairobi. 2–4 business days upcountry. Right to your site.' },
];

export default function HowToOrder() {
  return (
    <section className="how-sec" id="how-to-order">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">Simple Process</div>
          <h2 className="sec-h2">How to <em>Order</em></h2>
        </div>
        <div className="steps-grid">
          {STEPS.map((s, i) => (
            <div key={i} className="step-card reveal" style={{ transitionDelay: `${i * 0.15}s` }}>
              <div className="step-big">{s.n}</div>
              <div className="step-icon-circle">{s.icon}</div>
              <div className="step-title">{s.title}</div>
              <p className="step-desc">{s.desc}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/HowToOrder/HowToOrder.css << 'EOF'
.how-sec { padding: 6rem 0; background: var(--paper); }
.steps-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 1.5rem; margin-top: 3rem; }
.step-card { background: var(--white); border: 1px solid var(--border); border-left: 4px solid var(--steel); border-radius: var(--radius-sm); padding: 2.5rem 2rem; position: relative; overflow: hidden; box-shadow: var(--shadow-sm); transition: all 0.3s; }
.step-card:hover { transform: translateY(-4px); box-shadow: var(--shadow-md); }
.step-big { font-family: var(--font-display); font-size: 5.5rem; font-weight: 900; color: var(--paper-3); line-height: 1; position: absolute; top: 0.25rem; right: 1.25rem; user-select: none; }
.step-icon-circle { width: 52px; height: 52px; border-radius: 50%; background: var(--steel-light); display: flex; align-items: center; justify-content: center; font-size: 1.5rem; margin-bottom: 1.25rem; }
.step-title { font-family: var(--font-display); font-size: 1.1rem; font-weight: 700; color: var(--ink); margin-bottom: 0.6rem; }
.step-desc { font-family: var(--font-body); font-size: 0.83rem; color: var(--ink-mid); line-height: 1.7; }
@media (max-width: 768px) { .steps-grid { grid-template-columns: 1fr; } }
EOF
echo "✅ HowToOrder"

# ── Pricing ───────────────────────────────────────────────────────
cat > src/components/Pricing/Pricing.jsx << 'EOF'
import './Pricing.css';
import { PRODUCTS } from '../shared/constants';
import { kes, wa } from '../shared/helpers';

export default function Pricing({ onAddToCart }) {
  return (
    <section className="pricing-sec" id="pricing">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">Transparent Pricing</div>
          <h2 className="sec-h2">Factory Direct Prices, <em>No Middlemen</em></h2>
        </div>
        <table className="price-table">
          <thead>
            <tr>
              <th>Product</th>
              <th>G30 — Standard</th>
              <th>G28 — Heavy Duty</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            {PRODUCTS.map(p => (
              <tr key={p.id}>
                <td style={{ fontWeight: 700 }}>{p.name}</td>
                <td className="price-mono">{p.g30 ? kes(p.g30) : '—'}</td>
                <td className="price-mono">{p.g28 ? kes(p.g28) : '—'}</td>
                <td>
                  {p.category === 'trusses' ? (
                    <button className="btn-ptable-wa" onClick={() => wa('Hi! I need a custom Steel Trusses quote from Dumuzaz Mabati Factory.')}>Get Quote</button>
                  ) : (
                    <button className="btn-ptable-red" onClick={() => onAddToCart(p, 'G30', 1)}>Add to Cart</button>
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
        <div className="price-note">💡 All prices per sheet. Delivery fees vary by location and volume. Contact us for bulk discounts on orders above 100 sheets.</div>
      </div>
    </section>
  );
}
EOF

cat > src/components/Pricing/Pricing.css << 'EOF'
.pricing-sec { padding: 6rem 0; background: var(--steel); }
.pricing-sec .sec-label { color: var(--gold-2); }
.pricing-sec .sec-label::before { background: var(--gold-2); }
.pricing-sec .sec-h2 { color: #fff; }
.pricing-sec .sec-h2 em { color: var(--gold-2); }
.price-table { width: 100%; border-collapse: collapse; margin-top: 2.5rem; border-radius: var(--radius); overflow: hidden; }
.price-table th { background: var(--steel-2); font-family: var(--font-body); font-weight: 700; font-size: 0.72rem; letter-spacing: 0.12em; text-transform: uppercase; color: var(--gold-2); padding: 1.1rem 1.5rem; text-align: left; }
.price-table td { padding: 0.9rem 1.5rem; font-family: var(--font-body); font-size: 0.88rem; color: rgba(255,255,255,0.85); border-bottom: 1px solid rgba(255,255,255,0.06); }
.price-table tr:last-child td { border-bottom: none; }
.price-table tbody tr { background: rgba(255,255,255,0.03); }
.price-table tbody tr:hover td { background: rgba(255,255,255,0.05); }
.price-mono { font-family: var(--font-mono); font-size: 0.85rem; color: var(--gold-2); font-weight: 500; }
.btn-ptable-red { background: var(--red); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.72rem; letter-spacing: 0.06em; text-transform: uppercase; padding: 0.4rem 0.9rem; border: none; border-radius: 50px; cursor: pointer; transition: all 0.15s; }
.btn-ptable-red:hover { background: var(--red-2); }
.btn-ptable-wa { background: var(--wa); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.72rem; letter-spacing: 0.06em; text-transform: uppercase; padding: 0.4rem 0.9rem; border: none; border-radius: 50px; cursor: pointer; transition: all 0.15s; }
.btn-ptable-wa:hover { background: var(--wa-dark); }
.price-note { margin-top: 1.25rem; padding: 1rem 1.5rem; background: rgba(218,165,32,0.08); border-left: 3px solid var(--gold-2); border-radius: 4px; font-family: var(--font-body); font-size: 0.82rem; color: rgba(255,255,255,0.6); line-height: 1.65; }
@media (max-width: 768px) { .pricing-sec { overflow-x: auto; } }
EOF
echo "✅ Pricing"

# ── Mpesa ─────────────────────────────────────────────────────────
cat > src/components/Mpesa/Mpesa.jsx << 'EOF'
import './Mpesa.css';

export default function Mpesa({ onScrollTo }) {
  return (
    <section className="mpesa-sec">
      <div className="container">
        <div className="mpesa-card reveal">
          <div>
            <div className="sec-label">Easy Payment</div>
            <h2 className="mpesa-h2">Pay via M-Pesa<br/>in 60 Seconds</h2>
            <p className="mpesa-sub">Direct from your phone — no queues, no middlemen.</p>
            <div className="mpesa-steps-list">
              {["Go to M-Pesa","Select Lipa na M-Pesa","Select Pay Bill","Business No: 247247","Account No: 0040179069768","Enter the Amount","Enter your M-Pesa PIN","✅ Done — we call you shortly!"].map((s, i) => (
                <div key={i} className="mpesa-step-row">
                  <span className="mpesa-n">{i + 1}</span> {s}
                </div>
              ))}
            </div>
          </div>
          <div className="mpesa-cards-col">
            <div className="mpesa-info-card">
              <div className="mpesa-info-lbl">Paybill Number</div>
              <div className="mpesa-info-val">247247</div>
            </div>
            <div className="mpesa-info-card">
              <div className="mpesa-info-lbl">Account Number</div>
              <div className="mpesa-info-mono">0040179069768</div>
            </div>
            <div className="mpesa-bank-note">Also accepts: <strong>ABSA Bank Transfer</strong> — bank details shared on request.</div>
            <button className="btn-steel" onClick={() => onScrollTo('products')}>Start Shopping →</button>
          </div>
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/Mpesa/Mpesa.css << 'EOF'
.mpesa-sec { padding: 6rem 0; background: var(--paper); }
.mpesa-card { background: var(--white); border-radius: 24px; box-shadow: var(--shadow-lg); padding: 4rem; display: grid; grid-template-columns: 1.1fr 1fr; gap: 4rem; align-items: center; }
.mpesa-h2 { font-family: var(--font-display); font-size: 2.2rem; font-weight: 900; color: var(--ink); margin-bottom: 0.5rem; }
.mpesa-sub { font-family: var(--font-body); font-size: 0.9rem; color: var(--ink-light); margin-bottom: 2rem; }
.mpesa-steps-list { display: flex; flex-direction: column; gap: 0.55rem; }
.mpesa-step-row { display: flex; align-items: center; gap: 0.85rem; padding: 0.6rem 0.85rem; font-family: var(--font-body); font-size: 0.83rem; color: var(--ink-mid); }
.mpesa-n { width: 24px; height: 24px; background: var(--red); color: #fff; border-radius: 50%; font-family: var(--font-mono); font-size: 0.6rem; display: flex; align-items: center; justify-content: center; flex-shrink: 0; font-weight: 500; }
.mpesa-cards-col { display: flex; flex-direction: column; gap: 1rem; }
.mpesa-info-card { background: var(--paper); border: 1.5px solid var(--border); border-radius: var(--radius); padding: 1.5rem; text-align: center; }
.mpesa-info-lbl { font-family: var(--font-mono); font-size: 0.58rem; letter-spacing: 0.2em; text-transform: uppercase; color: var(--ink-light); margin-bottom: 0.4rem; }
.mpesa-info-val { font-family: var(--font-display); font-size: 1.8rem; font-weight: 900; color: var(--steel); }
.mpesa-info-mono { font-family: var(--font-mono); font-size: 1.1rem; font-weight: 500; color: var(--steel-2); }
.mpesa-bank-note { background: var(--gold-light); border-radius: var(--radius-sm); padding: 0.9rem 1rem; font-family: var(--font-body); font-size: 0.78rem; color: var(--ink-mid); }
.mpesa-bank-note strong { color: var(--gold); }
.btn-steel { background: var(--steel); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.85rem; padding: 0.8rem 1.75rem; border: none; border-radius: 50px; cursor: pointer; transition: all 0.2s; display: inline-flex; align-items: center; gap: 0.4rem; }
.btn-steel:hover { background: var(--steel-2); transform: translateY(-1px); }
@media (max-width: 1024px) { .mpesa-card { grid-template-columns: 1fr; gap: 2rem; } }
@media (max-width: 768px) { .mpesa-card { padding: 2rem 1.25rem; } }
EOF
echo "✅ Mpesa"

# ── WhyUs ─────────────────────────────────────────────────────────
cat > src/components/WhyUs/WhyUs.jsx << 'EOF'
import './WhyUs.css';
import { WHY_ITEMS } from '../shared/constants';

const ICONS = [
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8"><path d="M12 2L2 7l10 5 10-5-10-5z"/><path d="M2 17l10 5 10-5M2 12l10 5 10-5"/></svg>,
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8"><rect x="3" y="3" width="18" height="18" rx="2"/><path d="M3 9h18M3 15h18M9 3v18"/></svg>,
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8"><path d="M1 3h15v13H1zM16 8h4l3 4v5h-7V8z"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>,
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8"><rect x="5" y="2" width="14" height="20" rx="2"/><path d="M12 18h.01"/></svg>,
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>,
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3M12 17h.01"/></svg>,
];

export default function WhyUs() {
  return (
    <section className="why-sec">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">Why Dumuzaz</div>
          <h2 className="sec-h2">Kenya's Trusted <em>Roofing Partner</em></h2>
        </div>
        <div className="why-grid">
          {WHY_ITEMS.map((w, i) => (
            <div key={i} className="why-card reveal" style={{ transitionDelay: `${(i % 3) * 0.1}s` }}>
              <div className="why-icon-circle">{ICONS[i]}</div>
              <div className="why-underline" />
              <div className="why-title">{w.title}</div>
              <p className="why-desc">{w.desc}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/WhyUs/WhyUs.css << 'EOF'
.why-sec { padding: 6rem 0; background: var(--white); }
.why-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 1.25rem; margin-top: 2.5rem; }
.why-card { background: var(--white); border: 1.5px solid var(--border); border-radius: var(--radius); padding: 2rem; box-shadow: var(--shadow-xs); transition: all 0.3s; position: relative; overflow: hidden; }
.why-card:hover { border-color: var(--steel-light); transform: translateY(-4px); box-shadow: var(--shadow-md); }
.why-card:hover .why-underline { width: 32px; }
.why-icon-circle { width: 56px; height: 56px; border-radius: 50%; background: var(--steel-pale); display: flex; align-items: center; justify-content: center; margin-bottom: 1rem; }
.why-icon-circle svg { width: 24px; height: 24px; color: var(--steel); }
.why-underline { width: 0; height: 3px; background: var(--red); border-radius: 2px; margin-bottom: 0.85rem; transition: width 0.3s var(--ease); }
.why-title { font-family: var(--font-display); font-weight: 700; font-size: 1rem; color: var(--ink); margin-bottom: 0.4rem; }
.why-desc { font-family: var(--font-body); font-size: 0.82rem; color: var(--ink-light); line-height: 1.65; }
@media (max-width: 1024px) { .why-grid { grid-template-columns: repeat(2,1fr); } }
@media (max-width: 768px) { .why-grid { grid-template-columns: 1fr; } }
EOF
echo "✅ WhyUs"

# ── Testimonials ──────────────────────────────────────────────────
cat > src/components/Testimonials/Testimonials.jsx << 'EOF'
import './Testimonials.css';
import { TESTIMONIALS } from '../shared/constants';

export default function Testimonials() {
  return (
    <section className="testi-sec">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">Customer Reviews</div>
          <h2 className="sec-h2">What Our <em>Clients Say</em></h2>
        </div>
        <div className="testi-grid">
          {TESTIMONIALS.map((t, i) => (
            <div key={i} className="tcard reveal" style={{ transitionDelay: `${(i % 2) * 0.12}s` }}>
              <div className="tcard-stars">★★★★★</div>
              <p className="tcard-text">"{t.text}"</p>
              <div className="tcard-auth">
                <div className="tcard-avatar">{t.init}</div>
                <div>
                  <div className="tcard-name">{t.name}</div>
                  <div className="tcard-role">{t.role}</div>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/Testimonials/Testimonials.css << 'EOF'
.testi-sec { padding: 6rem 0; background: var(--paper); }
.testi-grid { display: grid; grid-template-columns: repeat(2,1fr); gap: 1.25rem; margin-top: 2.5rem; }
.tcard { background: var(--white); border: 1.5px solid var(--border); border-radius: var(--radius); padding: 2rem; box-shadow: var(--shadow-sm); transition: all 0.3s; }
.tcard:hover { transform: translateY(-3px); box-shadow: var(--shadow-md); }
.tcard-stars { color: var(--gold-2); font-size: 0.85rem; letter-spacing: 3px; margin-bottom: 1rem; }
.tcard-text { font-family: var(--font-display); font-style: italic; font-size: 0.95rem; color: var(--ink-mid); line-height: 1.8; margin-bottom: 1.5rem; }
.tcard-auth { display: flex; align-items: center; gap: 0.75rem; }
.tcard-avatar { width: 44px; height: 44px; border-radius: 50%; background: var(--steel-light); border: 2px solid var(--steel-light); display: flex; align-items: center; justify-content: center; font-family: var(--font-display); font-size: 1rem; font-weight: 700; color: var(--steel); flex-shrink: 0; }
.tcard-name { font-family: var(--font-body); font-weight: 700; font-size: 0.88rem; color: var(--ink); }
.tcard-role { font-family: var(--font-mono); font-size: 0.68rem; color: var(--ink-light); letter-spacing: 0.06em; }
@media (max-width: 768px) { .testi-grid { grid-template-columns: 1fr; } }
EOF
echo "✅ Testimonials"

# ── FAQ ───────────────────────────────────────────────────────────
cat > src/components/FAQ/FAQ.jsx << 'EOF'
import { useState } from 'react';
import './FAQ.css';
import { FAQS } from '../shared/constants';

export default function FAQ() {
  const [open, setOpen] = useState(null);
  return (
    <section className="faq-sec">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">FAQ</div>
          <h2 className="sec-h2">Frequently Asked <em>Questions</em></h2>
        </div>
        <div className="faq-list">
          {FAQS.map((f, i) => (
            <div key={i} className="faq-item reveal" style={{ transitionDelay: `${i * 0.07}s` }}>
              <button className="faq-q" onClick={() => setOpen(open === i ? null : i)}>
                {f.q}
                <span className={`faq-icon${open === i ? ' open' : ''}`}>+</span>
              </button>
              <div className={`faq-a${open === i ? ' open' : ''}`}>{f.a}</div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/FAQ/FAQ.css << 'EOF'
.faq-sec { padding: 6rem 0; background: var(--white); }
.faq-list { margin-top: 2.5rem; max-width: 740px; }
.faq-item { border-bottom: 1.5px solid var(--border); }
.faq-q { width: 100%; background: none; border: none; display: flex; justify-content: space-between; align-items: center; padding: 1.25rem 0; font-family: var(--font-body); font-weight: 600; font-size: 0.95rem; color: var(--ink); cursor: pointer; text-align: left; transition: color 0.2s; gap: 1rem; }
.faq-q:hover { color: var(--steel); }
.faq-icon { color: var(--steel); font-size: 1.2rem; transition: transform 0.3s; flex-shrink: 0; font-family: var(--font-mono); line-height: 1; }
.faq-icon.open { transform: rotate(45deg); }
.faq-a { font-family: var(--font-body); font-size: 0.87rem; color: var(--ink-mid); line-height: 1.8; max-height: 0; overflow: hidden; transition: max-height 0.35s var(--ease), padding 0.3s; }
.faq-a.open { max-height: 300px; padding-bottom: 1.25rem; }
EOF
echo "✅ FAQ"

# ── Contact ───────────────────────────────────────────────────────
cat > src/components/Contact/Contact.jsx << 'EOF'
import { useState } from 'react';
import './Contact.css';
import { PIN_SVG } from '../shared/constants';
import { wa } from '../shared/helpers';

export default function Contact() {
  const [form, setForm] = useState({ name: '', phone: '', location: '', msg: '' });
  return (
    <section className="contact-sec" id="contact">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">Get in Touch</div>
          <h2 className="sec-h2">Contact <em>Us</em></h2>
        </div>
        <div className="contact-grid">
          <div>
            <div className="contact-items">
              {[
                { ico: '📞', lbl: 'Phone', val: '0785 688 760' },
                { ico: '💬', lbl: 'WhatsApp', val: '+254 785 688 760' },
                { ico: '✉️', lbl: 'Email', val: 'mabatifactoryltd@gmail.com' },
                { ico: '📍', lbl: 'Location', val: 'Athi River, Mombasa Road, Nairobi' },
              ].map(({ ico, lbl, val }) => (
                <div key={lbl} className="contact-row">
                  <div className="contact-ico">{ico}</div>
                  <div>
                    <div className="contact-lbl">{lbl}</div>
                    <div className="contact-val">{val}</div>
                  </div>
                </div>
              ))}
            </div>
            <div className="map-box" onClick={() => window.open('https://maps.google.com/?q=Athi+River+Mombasa+Road+Nairobi','_blank')}>
              {PIN_SVG}
              <div style={{ fontFamily: 'var(--font-body)', fontSize: '0.85rem', color: 'var(--ink-light)', textAlign: 'center', lineHeight: 1.6 }}>
                Dumuzaz Mabati Factory Ltd<br/>Athi River, Mombasa Road, Nairobi
              </div>
              <span style={{ fontFamily: 'var(--font-mono)', fontSize: '0.62rem', color: 'var(--steel)', letterSpacing: '0.1em' }}>Open in Google Maps →</span>
            </div>
          </div>
          <div>
            <p style={{ fontFamily: 'var(--font-body)', color: 'var(--ink-light)', marginBottom: '1.5rem', fontSize: '0.87rem', lineHeight: 1.75 }}>
              Have a question or need a custom quote? Fill in your details and we'll respond via WhatsApp.
            </p>
            <div className="contact-form">
              {[['Full Name *','name','e.g. James Mwangi'],['Phone Number *','phone','e.g. 0712 345 678'],['Location *','location','e.g. Ruiru, Kiambu']].map(([ph,k,placeholder]) => (
                <div key={k}>
                  <label className="cinput-label">{ph}</label>
                  <input className="cinput" placeholder={placeholder} value={form[k]} onChange={e => setForm(f => ({ ...f, [k]: e.target.value }))} />
                </div>
              ))}
              <div>
                <label className="cinput-label">Message</label>
                <textarea className="cinput ta" placeholder="Your requirements or questions..." value={form.msg} onChange={e => setForm(f => ({ ...f, msg: e.target.value }))} />
              </div>
              <button className="btn-wa-solid" onClick={() => wa(`Hi Dumuzaz Mabati Factory 👋\n\nName: ${form.name || '[Name]'}\nPhone: ${form.phone}\nLocation: ${form.location}\n\n${form.msg || "I'd like to enquire about your roofing products."}`)}>
                💬 Send via WhatsApp
              </button>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
EOF

cat > src/components/Contact/Contact.css << 'EOF'
.contact-sec { padding: 6rem 0; background: var(--paper); }
.contact-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 4rem; margin-top: 2.5rem; }
.contact-items { display: flex; flex-direction: column; gap: 1.25rem; margin-bottom: 1.5rem; }
.contact-row { display: flex; align-items: flex-start; gap: 1rem; }
.contact-ico { width: 44px; height: 44px; border-radius: 50%; background: var(--steel-light); display: flex; align-items: center; justify-content: center; font-size: 1rem; flex-shrink: 0; }
.contact-lbl { font-family: var(--font-mono); font-size: 0.58rem; letter-spacing: 0.18em; text-transform: uppercase; color: var(--steel); margin-bottom: 0.15rem; }
.contact-val { font-family: var(--font-body); font-weight: 600; font-size: 0.92rem; color: var(--ink); }
.map-box { background: var(--paper-2); border: 1.5px solid var(--border); border-radius: var(--radius); height: 260px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 0.85rem; cursor: pointer; transition: all 0.2s; }
.map-box:hover { border-color: var(--steel-light); background: var(--steel-pale); }
.map-box svg { width: 36px; height: 36px; color: var(--steel); }
.contact-form { display: flex; flex-direction: column; gap: 0.85rem; }
.cinput { background: var(--white); border: 1.5px solid var(--border); border-radius: var(--radius-sm); padding: 0.85rem 1rem; font-family: var(--font-body); font-size: 0.9rem; color: var(--ink); outline: none; width: 100%; transition: border-color 0.2s; }
.cinput:focus { border-color: var(--steel); box-shadow: 0 0 0 3px rgba(27,58,92,0.06); }
.cinput::placeholder { color: var(--ink-ghost); }
.cinput.ta { resize: vertical; min-height: 100px; }
.cinput-label { font-family: var(--font-mono); font-size: 0.6rem; letter-spacing: 0.18em; text-transform: uppercase; color: var(--steel); margin-bottom: 0.3rem; display: block; }
.btn-wa-solid { width: 100%; background: var(--wa); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.83rem; padding: 0.72rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.4rem; }
.btn-wa-solid:hover { background: var(--wa-dark); }
@media (max-width: 768px) { .contact-grid { grid-template-columns: 1fr; } }
EOF
echo "✅ Contact"

# ── Footer ────────────────────────────────────────────────────────
cat > src/components/Footer/Footer.jsx << 'EOF'
import './Footer.css';
import { PRODUCTS } from '../shared/constants';
import { wa } from '../shared/helpers';

export default function Footer({ onScrollTo, onAddToCart }) {
  return (
    <footer className="footer">
      <div className="container">
        <div className="footer-grid">
          <div>
            <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '0.75rem' }}>
              <div className="logo-icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                  <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/>
                </svg>
              </div>
              <div>
                <div className="footer-logo-main">DUMUZAZ</div>
                <div className="footer-logo-sub">Mabati Factory Ltd</div>
              </div>
            </div>
            <p className="footer-tagline">Kenya's Trusted Roofing Specialists Since 1961</p>
            <p className="footer-desc">Factory-direct pricing on Box Profile, Corrugated, Roman Tiles and Steel Trusses. Serving Kenya's contractors and homeowners nationwide.</p>
            <div className="footer-badges">
              <span className="fbadge">M-PESA</span>
              <span className="fbadge">ABSA BANK</span>
              <span className="fbadge">PAYBILL 247247</span>
            </div>
          </div>
          <div>
            <div className="ftitle">Quick Links</div>
            {[['products','Products'],['pricing','Pricing'],['how-to-order','How to Order'],['contact','Contact']].map(([id,l]) => (
              <button key={id} className="flink" onClick={() => onScrollTo(id)}>{l}</button>
            ))}
          </div>
          <div>
            <div className="ftitle">Products</div>
            {PRODUCTS.map(p => (
              <button key={p.id} className="flink" onClick={() => p.category === 'trusses' ? wa(`Hi! I need a quote for ${p.name} from Dumuzaz Mabati Factory.`) : onAddToCart(p, 'G30', 1)}>{p.name}</button>
            ))}
          </div>
          <div>
            <div className="ftitle">Contact</div>
            <button className="flink" onClick={() => window.open('tel:0785688760')}>📞 0785 688 760</button>
            <button className="flink" onClick={() => wa('Hi! I need information from Dumuzaz Mabati Factory Ltd.')}>💬 WhatsApp Us</button>
            <button className="flink" onClick={() => window.open('mailto:mabatifactoryltd@gmail.com')}>✉️ mabatifactoryltd@gmail.com</button>
            <div className="flink" style={{ cursor: 'default' }}>📍 Athi River, Mombasa Road</div>
          </div>
        </div>
        <div className="footer-bottom">
          <span className="fcopy">© {new Date().getFullYear()} DUMUZAZ MABATI FACTORY LTD. ALL RIGHTS RESERVED.</span>
          <span className="fcopy">KENYA'S TRUSTED ROOFING SPECIALISTS SINCE 1961</span>
        </div>
      </div>
    </footer>
  );
}
EOF

cat > src/components/Footer/Footer.css << 'EOF'
.footer { background: var(--ink); padding: 4.5rem 0 2rem; }
.footer-grid { display: grid; grid-template-columns: 2fr 1fr 1fr 1.5fr; gap: 3rem; margin-bottom: 3rem; }
.logo-icon { width: 38px; height: 38px; border-radius: 8px; background: linear-gradient(135deg, var(--steel), var(--steel-2)); display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
.footer-logo-main { font-family: var(--font-display); font-weight: 700; font-size: 1.25rem; color: #fff; }
.footer-logo-sub { font-family: var(--font-mono); font-size: 0.48rem; letter-spacing: 0.2em; text-transform: uppercase; color: rgba(255,255,255,0.35); }
.footer-tagline { font-family: var(--font-body); font-size: 0.8rem; color: rgba(255,255,255,0.45); margin: 0.75rem 0; line-height: 1.7; }
.footer-desc { font-family: var(--font-body); font-size: 0.78rem; color: rgba(255,255,255,0.3); line-height: 1.75; margin-bottom: 1.25rem; }
.footer-badges { display: flex; gap: 0.5rem; flex-wrap: wrap; }
.fbadge { background: rgba(255,255,255,0.06); border: 1px solid rgba(255,255,255,0.1); border-radius: 50px; padding: 0.28rem 0.7rem; font-family: var(--font-mono); font-size: 0.58rem; color: var(--gold-2); letter-spacing: 0.1em; }
.ftitle { font-family: var(--font-body); font-weight: 700; font-size: 0.72rem; letter-spacing: 0.15em; text-transform: uppercase; color: rgba(255,255,255,0.3); margin-bottom: 1.25rem; }
.flink { display: block; font-family: var(--font-body); font-size: 0.82rem; color: rgba(255,255,255,0.5); margin-bottom: 0.55rem; cursor: pointer; background: none; border: none; text-align: left; transition: color 0.2s; padding: 0; }
.flink:hover { color: rgba(255,255,255,0.9); }
.footer-bottom { border-top: 1px solid rgba(255,255,255,0.06); padding-top: 1.75rem; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem; }
.fcopy { font-family: var(--font-mono); font-size: 0.58rem; color: rgba(255,255,255,0.22); letter-spacing: 0.08em; }
@media (max-width: 1024px) { .footer-grid { grid-template-columns: 1fr 1fr; gap: 2rem; } }
@media (max-width: 768px) { .footer-grid { grid-template-columns: 1fr; } }
EOF
echo "✅ Footer"

# ── CartDrawer ────────────────────────────────────────────────────
cat > src/components/CartDrawer/CartDrawer.jsx << 'EOF'
import { useState } from 'react';
import './CartDrawer.css';
import { CART_SVG } from '../shared/constants';
import { kes } from '../shared/helpers';

export default function CartDrawer({ cart, open, onClose, onRemove, onUpdateQty, total, count, onPayMpesa, onPayWa }) {
  const [dloc, setDloc] = useState('');
  return (
    <>
      <div className={`cart-overlay${open ? ' open' : ''}`} onClick={onClose} />
      <div className={`cart-drawer${open ? ' open' : ''}`}>
        <div className="cart-head">
          <div className="cart-head-title">
            {CART_SVG} Your Cart
            {count > 0 && <span className="cart-chip">{count} items</span>}
          </div>
          <button className="cart-x" onClick={onClose}>✕</button>
        </div>
        <div className="cart-body">
          {cart.length === 0 ? (
            <div className="cart-empty-st">
              <div className="cart-empty-icon">🛒</div>
              <div style={{ fontFamily: 'var(--font-body)', fontSize: '0.88rem', color: 'var(--ink-light)' }}>Your cart is empty</div>
            </div>
          ) : cart.map(item => (
            <div key={`${item.id}-${item.gauge}`} className="ci">
              <div className="ci-top">
                <div>
                  <div className="ci-name">{item.name}</div>
                  <span className="ci-gauge">{item.gauge}</span>
                </div>
                <button className="ci-rm" onClick={() => onRemove(item.id, item.gauge)}>✕ Remove</button>
              </div>
              <div className="ci-bot">
                <div className="ci-unit">{kes(item.pricePerSheet)} × {item.quantity}</div>
                <div className="ci-qty">
                  <button className="ci-qbtn" onClick={() => onUpdateQty(item.id, item.gauge, -1)}>−</button>
                  <div className="ci-qnum">{item.quantity}</div>
                  <button className="ci-qbtn" onClick={() => onUpdateQty(item.id, item.gauge, 1)}>+</button>
                </div>
                <div className="ci-total">{kes(item.pricePerSheet * item.quantity)}</div>
              </div>
            </div>
          ))}
        </div>
        {cart.length > 0 && (
          <div className="cart-foot">
            <input className="cart-dloc" placeholder="📍 Delivery location..." value={dloc} onChange={e => setDloc(e.target.value)} />
            <div className="cart-dnote">Delivery fee confirmed on order</div>
            <div className="cart-totals">
              <div className="cart-trow"><span className="cart-tlbl">Subtotal</span><span className="cart-tval">{kes(total)}</span></div>
              <div className="cart-grand-row">
                <span className="cart-grand-lbl">Total</span>
                <span className="cart-grand-val">{kes(total)}</span>
              </div>
            </div>
            <div className="cart-acts">
              <button className="btn-pay-mpesa" onClick={() => { onClose(); onPayMpesa(); }}>📱 Pay via M-Pesa</button>
              <button className="btn-pay-wa" onClick={() => onPayWa(dloc)}>💬 Order via WhatsApp</button>
            </div>
          </div>
        )}
      </div>
    </>
  );
}
EOF

cat > src/components/CartDrawer/CartDrawer.css << 'EOF'
.cart-overlay { position: fixed; inset: 0; background: rgba(0,0,0,0.4); z-index: 2000; opacity: 0; pointer-events: none; transition: opacity 0.3s; }
.cart-overlay.open { opacity: 1; pointer-events: all; }
.cart-drawer { position: fixed; top: 0; right: 0; bottom: 0; width: 420px; max-width: 100vw; background: var(--white); z-index: 2001; transform: translateX(100%); transition: transform 0.35s var(--ease); display: flex; flex-direction: column; border-left: 1px solid var(--border); box-shadow: -8px 0 40px rgba(0,0,0,0.1); }
.cart-drawer.open { transform: translateX(0); }
.cart-head { padding: 1.5rem; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid var(--border); }
.cart-head-title { font-family: var(--font-display); font-size: 1.2rem; font-weight: 700; color: var(--ink); display: flex; align-items: center; gap: 0.6rem; }
.cart-chip { background: var(--red); color: #fff; font-family: var(--font-mono); font-size: 0.62rem; padding: 0.2rem 0.55rem; border-radius: 50px; font-weight: 500; }
.cart-x { background: none; border: none; color: var(--ink-light); font-size: 1.2rem; cursor: pointer; transition: color 0.2s; line-height: 1; padding: 0.3rem; }
.cart-x:hover { color: var(--red); }
.cart-body { flex: 1; overflow-y: auto; padding: 1rem 1.5rem; }
.cart-empty-st { display: flex; flex-direction: column; align-items: center; justify-content: center; height: 220px; color: var(--ink-light); gap: 0.75rem; }
.cart-empty-icon { font-size: 2.5rem; opacity: 0.25; }
.ci { border-bottom: 1px solid var(--border); padding: 1.1rem 0; display: flex; flex-direction: column; gap: 0.65rem; }
.ci-top { display: flex; justify-content: space-between; align-items: flex-start; }
.ci-name { font-family: var(--font-body); font-weight: 700; font-size: 0.88rem; color: var(--ink); }
.ci-gauge { font-family: var(--font-mono); font-size: 0.6rem; color: var(--steel); background: var(--steel-light); padding: 0.15rem 0.45rem; border-radius: 50px; display: inline-block; margin-top: 0.2rem; }
.ci-rm { background: none; border: none; color: var(--ink-ghost); cursor: pointer; font-size: 0.72rem; font-family: var(--font-body); transition: color 0.15s; }
.ci-rm:hover { color: var(--red); }
.ci-bot { display: flex; justify-content: space-between; align-items: center; }
.ci-unit { font-family: var(--font-mono); font-size: 0.72rem; color: var(--ink-light); }
.ci-total { font-family: var(--font-display); font-weight: 700; font-size: 1rem; color: var(--steel); }
.ci-qty { display: flex; align-items: center; border: 1.5px solid var(--border-mid); border-radius: var(--radius-sm); overflow: hidden; }
.ci-qbtn { width: 28px; height: 28px; background: var(--paper); border: none; color: var(--ink-mid); cursor: pointer; font-size: 1rem; transition: all 0.15s; font-weight: 700; }
.ci-qbtn:hover { background: var(--steel); color: #fff; }
.ci-qnum { width: 34px; height: 28px; background: var(--white); display: flex; align-items: center; justify-content: center; font-family: var(--font-mono); font-size: 0.8rem; font-weight: 500; color: var(--ink); }
.cart-foot { padding: 1.25rem 1.5rem; border-top: 1px solid var(--border); }
.cart-dloc { width: 100%; background: var(--paper); border: 1.5px solid var(--border); border-radius: var(--radius-sm); padding: 0.65rem 0.9rem; font-family: var(--font-body); font-size: 0.82rem; color: var(--ink); outline: none; margin-bottom: 0.35rem; transition: border-color 0.2s; }
.cart-dloc:focus { border-color: var(--steel); }
.cart-dloc::placeholder { color: var(--ink-ghost); }
.cart-dnote { font-family: var(--font-mono); font-size: 0.62rem; color: var(--ink-ghost); margin-bottom: 1.25rem; letter-spacing: 0.04em; }
.cart-totals { margin-bottom: 1.25rem; }
.cart-trow { display: flex; justify-content: space-between; align-items: center; padding: 0.3rem 0; }
.cart-tlbl { font-family: var(--font-body); font-size: 0.82rem; color: var(--ink-light); }
.cart-tval { font-family: var(--font-mono); font-size: 0.82rem; color: var(--ink); }
.cart-grand-row { display: flex; justify-content: space-between; align-items: center; border-top: 1.5px solid var(--border-mid); padding-top: 0.85rem; margin-top: 0.35rem; }
.cart-grand-lbl { font-family: var(--font-body); font-weight: 700; font-size: 0.92rem; color: var(--ink); }
.cart-grand-val { font-family: var(--font-display); font-size: 1.5rem; font-weight: 900; color: var(--steel); }
.cart-acts { display: flex; flex-direction: column; gap: 0.6rem; }
.btn-pay-mpesa { background: var(--red); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.88rem; padding: 0.9rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.5rem; }
.btn-pay-mpesa:hover { background: var(--red-2); }
.btn-pay-wa { background: var(--wa); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.85rem; padding: 0.8rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.5rem; }
.btn-pay-wa:hover { background: var(--wa-dark); }
EOF
echo "✅ CartDrawer"

# ── MpesaModal ────────────────────────────────────────────────────
cat > src/components/MpesaModal/MpesaModal.jsx << 'EOF'
import { useState } from 'react';
import './MpesaModal.css';
import { kes } from '../shared/helpers';
import { wa } from '../shared/helpers';

export default function MpesaModal({ open, onClose, cart, total, orderRef, onFinish, onToast }) {
  const [step, setStep] = useState(1);
  const [form, setForm] = useState({ name: '', phone: '', location: '', notes: '' });
  const [stkDone, setStkDone] = useState(false);

  const reset = () => { onClose(); setStep(1); setStkDone(false); setForm({ name: '', phone: '', location: '', notes: '' }); };

  const doStkPush = () => {
    if (!form.name || !form.phone || !form.location) { onToast('⚠️ Please fill all required fields'); return; }
    setStep(2); setStkDone(false);
    setTimeout(() => setStkDone(true), 2600);
  };

  const finish = () => { onFinish(); reset(); onToast('🎉 Order placed! We\'ll call you shortly.'); };

  return (
    <div className={`modal-bg${open ? ' open' : ''}`} onClick={e => { if (e.target === e.currentTarget && step !== 3) reset(); }}>
      <div className="modal-box">
        <div className="modal-head">
          <div className="modal-title">
            {step === 1 && '📋 Complete Your Order'}
            {step === 2 && '📱 M-Pesa Payment'}
            {step === 3 && '🎉 Order Confirmed!'}
          </div>
          <div style={{ display: 'flex', alignItems: 'center', gap: '1rem' }}>
            <div className="modal-dots">
              {[1,2,3].map(s => <div key={s} className={`mdot${step === s ? ' active' : ''}${step > s ? ' done' : ''}`} />)}
            </div>
            {step !== 3 && <button className="modal-close-btn" onClick={reset}>✕</button>}
          </div>
        </div>
        <div className="modal-body">
          {step === 1 && (
            <div className="modal-grid">
              <div>
                {[['Full Name *','name','e.g. James Kariuki','text'],['Phone Number (M-Pesa) *','phone','e.g. 0712 345 678','tel'],['Delivery Location *','location','e.g. Ruiru, Kiambu Road','text']].map(([l,k,ph,type]) => (
                  <div key={k} className="mfg">
                    <label className="mfl">{l}</label>
                    <input className="minput" type={type} placeholder={ph} value={form[k]} onChange={e => setForm(f => ({ ...f, [k]: e.target.value }))} />
                  </div>
                ))}
                <div className="mfg">
                  <label className="mfl">Notes (optional)</label>
                  <textarea className="minput ta" placeholder="Any special instructions..." value={form.notes} onChange={e => setForm(f => ({ ...f, notes: e.target.value }))} />
                </div>
                <button className="btn-pay-mpesa" onClick={doStkPush}>📱 Send STK Push →</button>
              </div>
              <div className="order-panel">
                <div className="opanel-title">Order Summary</div>
                {cart.map(item => (
                  <div key={`${item.id}-${item.gauge}`} className="opanel-row">
                    <span>{item.name} ({item.gauge}) ×{item.quantity}</span>
                    <span className="opanel-price">{kes(item.pricePerSheet * item.quantity)}</span>
                  </div>
                ))}
                <div className="opanel-total">
                  <span className="opanel-total-lbl">Total</span>
                  <span className="opanel-total-val">{kes(total)}</span>
                </div>
                <p className="opanel-note">⚠️ Delivery fee communicated when we call to confirm.</p>
              </div>
            </div>
          )}
          {step === 2 && (
            <div className="stk-screen">
              {!stkDone ? (
                <>
                  <div className="stk-phone">{form.phone}</div>
                  <div className="stk-txt">Sending M-Pesa STK Push to your phone...</div>
                  <div className="stk-spinner" />
                  <p style={{ fontFamily: 'var(--font-body)', color: 'var(--ink-ghost)', fontSize: '0.82rem' }}>Please wait. Do not close this screen.</p>
                </>
              ) : (
                <>
                  <div className="stk-success-box">
                    <div className="stk-ok-icon">✅</div>
                    <div className="stk-ok-title">Check Your Phone!</div>
                    <div className="stk-ok-msg">An M-Pesa prompt has been sent to <strong>{form.phone}</strong>.<br/>Enter your M-Pesa PIN to complete payment.</div>
                  </div>
                  <div className="stk-det">
                    {[['Amount',kes(total)],['Paybill','247247'],['Account','0040179069768'],['Reference',orderRef]].map(([l,v]) => (
                      <div key={l} className="stk-di">
                        <div className="stk-dl">{l}</div>
                        <div className="stk-dv" style={{ fontSize: v.length > 10 ? '0.82rem' : '1.05rem' }}>{v}</div>
                      </div>
                    ))}
                  </div>
                  <div className="stk-fallback">
                    <strong>Or pay manually:</strong> Lipa na M-Pesa → Pay Bill → Business No: <strong>247247</strong> → Account No: <strong>0040179069768</strong> → Amount: <strong>{kes(total)}</strong>
                  </div>
                  <button className="btn-pay-mpesa" style={{ width: '100%', marginTop: '1.5rem' }} onClick={() => setStep(3)}>
                    ✅ I've Completed Payment →
                  </button>
                </>
              )}
            </div>
          )}
          {step === 3 && (
            <div className="confirm-screen">
              <div className="confirm-icon">🎉</div>
              <div className="confirm-title">Order Received!</div>
              <div className="confirm-ref">REF: {orderRef}</div>
              <p className="confirm-msg">Thank you, <strong>{form.name}</strong>! Your order is confirmed.<br/>Our team will call you within <strong>30 minutes</strong> to arrange delivery to <strong>{form.location}</strong>.</p>
              <div className="confirm-items">
                <div className="opanel-title">Order Summary</div>
                {cart.map(item => (
                  <div key={`${item.id}-${item.gauge}`} className="opanel-row">
                    <span>{item.name} ({item.gauge}) ×{item.quantity} sheets</span>
                    <span className="opanel-price">{kes(item.pricePerSheet * item.quantity)}</span>
                  </div>
                ))}
                <div className="opanel-total">
                  <span className="opanel-total-lbl">Total Paid</span>
                  <span className="opanel-total-val">{kes(total)}</span>
                </div>
              </div>
              <div className="confirm-acts">
                <button className="btn-pay-wa" onClick={() => wa(`*ORDER CONFIRMATION — DUMUZAZ MABATI*\n\n📋 Ref: ${orderRef}\n👤 Name: ${form.name}\n📱 Phone: ${form.phone}\n📍 Delivery: ${form.location}\n\n*ITEMS:*\n` + cart.map(i => `▪ ${i.name} (${i.gauge}) × ${i.quantity} — ${kes(i.pricePerSheet * i.quantity)}`).join('\n') + `\n\n💰 *TOTAL: ${kes(total)}*\nPaid via M-Pesa Paybill 247247`)}>
                  💬 Share on WhatsApp
                </button>
                <button className="btn-ghost" onClick={() => {
                  const txt = `ORDER — DUMUZAZ MABATI\nRef: ${orderRef}\nName: ${form.name} | Phone: ${form.phone}\nDelivery: ${form.location}\n\n` + cart.map(i => `${i.name} (${i.gauge}) ×${i.quantity} — ${kes(i.pricePerSheet * i.quantity)}`).join('\n') + `\n\nTotal: ${kes(total)}`;
                  navigator.clipboard?.writeText(txt).then(() => onToast('📋 Order summary copied!'));
                }}>📋 Copy Order Summary</button>
                <button className="btn-pay-mpesa" onClick={finish}>Done — Continue Shopping</button>
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
EOF

cat > src/components/MpesaModal/MpesaModal.css << 'EOF'
.modal-bg { position: fixed; inset: 0; background: rgba(0,0,0,0.6); z-index: 3000; display: flex; align-items: center; justify-content: center; opacity: 0; pointer-events: none; transition: opacity 0.3s; padding: 1rem; }
.modal-bg.open { opacity: 1; pointer-events: all; }
.modal-box { background: var(--white); border-radius: 24px; width: 100%; max-width: 700px; max-height: 92vh; overflow-y: auto; transform: scale(0.96) translateY(8px); transition: transform 0.3s var(--ease); box-shadow: var(--shadow-xl); }
.modal-bg.open .modal-box { transform: scale(1) translateY(0); }
.modal-head { padding: 1.5rem 2rem; border-bottom: 1px solid var(--border); display: flex; justify-content: space-between; align-items: center; background: var(--paper); border-radius: 24px 24px 0 0; }
.modal-title { font-family: var(--font-display); font-size: 1.25rem; font-weight: 700; color: var(--ink); }
.modal-dots { display: flex; gap: 0.45rem; align-items: center; }
.mdot { width: 8px; height: 8px; border-radius: 50%; background: var(--border-mid); transition: all 0.3s; }
.mdot.active { background: var(--steel); transform: scale(1.2); }
.mdot.done { background: var(--wa); }
.modal-close-btn { background: none; border: none; color: var(--ink-light); font-size: 1.15rem; cursor: pointer; transition: color 0.2s; padding: 0.3rem; line-height: 1; }
.modal-close-btn:hover { color: var(--red); }
.modal-body { padding: 2rem; }
.modal-grid { display: grid; grid-template-columns: 1fr 240px; gap: 2rem; }
.mfg { margin-bottom: 1rem; }
.mfl { font-family: var(--font-mono); font-weight: 500; font-size: 0.62rem; letter-spacing: 0.15em; text-transform: uppercase; color: var(--steel); margin-bottom: 0.4rem; display: block; }
.minput { width: 100%; background: var(--white); border: 1.5px solid var(--border); border-radius: var(--radius-sm); padding: 0.82rem 1rem; font-family: var(--font-body); font-size: 0.9rem; color: var(--ink); outline: none; transition: border-color 0.2s; }
.minput:focus { border-color: var(--steel); box-shadow: 0 0 0 3px rgba(27,58,92,0.07); }
.minput::placeholder { color: var(--ink-ghost); }
.minput.ta { resize: vertical; min-height: 80px; }
.order-panel { background: var(--paper); border: 1.5px solid var(--border); border-radius: var(--radius); padding: 1.25rem; }
.opanel-title { font-family: var(--font-mono); font-size: 0.6rem; letter-spacing: 0.2em; text-transform: uppercase; color: var(--steel); margin-bottom: 1rem; }
.opanel-row { display: flex; justify-content: space-between; font-family: var(--font-body); font-size: 0.78rem; padding: 0.4rem 0; border-bottom: 1px solid var(--border); color: var(--ink-mid); gap: 1rem; }
.opanel-row:last-of-type { border-bottom: none; }
.opanel-price { color: var(--steel); font-family: var(--font-mono); font-size: 0.74rem; flex-shrink: 0; }
.opanel-total { display: flex; justify-content: space-between; align-items: center; border-top: 1.5px solid var(--border-mid); margin-top: 0.75rem; padding-top: 0.75rem; }
.opanel-total-lbl { font-family: var(--font-body); font-weight: 700; font-size: 0.85rem; color: var(--ink); }
.opanel-total-val { font-family: var(--font-display); font-weight: 900; font-size: 1.25rem; color: var(--steel); }
.opanel-note { font-family: var(--font-body); font-size: 0.7rem; color: var(--ink-ghost); margin-top: 0.75rem; line-height: 1.55; }
.stk-screen { text-align: center; padding: 1rem 0; }
.stk-phone { font-family: var(--font-display); font-size: 1.5rem; font-weight: 700; color: var(--steel); margin-bottom: 0.4rem; }
.stk-txt { font-family: var(--font-body); color: var(--ink-light); margin-bottom: 2rem; font-size: 0.9rem; }
.stk-spinner { width: 52px; height: 52px; border-radius: 50%; border: 3px solid var(--paper-3); border-top-color: var(--steel); animation: spin 0.8s linear infinite; margin: 0 auto 2rem; }
@keyframes spin { to { transform: rotate(360deg); } }
.stk-success-box { background: #F0FDF4; border: 1.5px solid rgba(34,197,94,0.25); border-radius: var(--radius); padding: 1.75rem 2rem; margin-bottom: 1.5rem; }
.stk-ok-icon { font-size: 2.5rem; margin-bottom: 0.5rem; }
.stk-ok-title { font-family: var(--font-display); font-size: 1.25rem; font-weight: 700; color: #16A34A; margin-bottom: 0.5rem; }
.stk-ok-msg { font-family: var(--font-body); font-size: 0.87rem; color: var(--ink-mid); line-height: 1.65; }
.stk-det { display: grid; grid-template-columns: 1fr 1fr; gap: 0.75rem; margin: 1.5rem 0; }
.stk-di { background: var(--paper); border: 1.5px solid var(--border); border-radius: var(--radius-sm); padding: 1rem; text-align: center; }
.stk-dl { font-family: var(--font-mono); font-size: 0.58rem; letter-spacing: 0.15em; text-transform: uppercase; color: var(--ink-light); margin-bottom: 0.3rem; }
.stk-dv { font-family: var(--font-display); font-size: 1.1rem; font-weight: 700; color: var(--steel); }
.stk-fallback { background: var(--gold-light); border-left: 3px solid var(--gold-2); border-radius: 4px; padding: 1rem 1.25rem; font-family: var(--font-body); font-size: 0.8rem; color: var(--ink-mid); line-height: 1.7; }
.stk-fallback strong { color: var(--gold); }
.confirm-screen { text-align: center; padding: 1rem 0; }
.confirm-icon { font-size: 3.5rem; margin-bottom: 1rem; }
.confirm-title { font-family: var(--font-display); font-size: 2rem; font-weight: 900; color: var(--ink); margin-bottom: 0.5rem; }
.confirm-ref { font-family: var(--font-mono); font-size: 0.72rem; letter-spacing: 0.2em; color: var(--steel); background: var(--steel-light); padding: 0.4rem 1rem; border-radius: 50px; display: inline-block; margin-bottom: 1.5rem; }
.confirm-msg { font-family: var(--font-body); font-size: 0.9rem; color: var(--ink-light); line-height: 1.75; margin-bottom: 2rem; }
.confirm-items { background: var(--paper); border: 1.5px solid var(--border); border-radius: var(--radius); padding: 1.25rem; margin-bottom: 1.75rem; text-align: left; }
.confirm-acts { display: flex; flex-direction: column; gap: 0.75rem; }
.btn-ghost { width: 100%; background: transparent; color: var(--ink); font-family: var(--font-body); font-weight: 600; font-size: 0.85rem; padding: 0.75rem; border: 1.5px solid var(--border-mid); border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; }
.btn-ghost:hover { border-color: var(--steel); color: var(--steel); }
.btn-pay-mpesa { background: var(--red); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.88rem; padding: 0.9rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.5rem; }
.btn-pay-mpesa:hover { background: var(--red-2); }
.btn-pay-wa { width: 100%; background: var(--wa); color: #fff; font-family: var(--font-body); font-weight: 700; font-size: 0.85rem; padding: 0.8rem; border: none; border-radius: var(--radius-sm); cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 0.5rem; }
.btn-pay-wa:hover { background: var(--wa-dark); }
@media (max-width: 1024px) { .modal-grid { grid-template-columns: 1fr; } .order-panel { display: none; } }
@media (max-width: 768px) { .stk-det { grid-template-columns: 1fr; } }
EOF
echo "✅ MpesaModal"

# ── Toast ─────────────────────────────────────────────────────────
cat > src/components/Toast/Toast.jsx << 'EOF'
export default function Toast({ toasts }) {
  return (
    <div className="toast-wrap">
      {toasts.map(t => <div key={t.id} className="toast">{t.msg}</div>)}
    </div>
  );
}
EOF
echo "✅ Toast"

# ── App.jsx ───────────────────────────────────────────────────────
cat > src/App.jsx << 'EOF'
import { useState, useEffect, useRef, useCallback, useMemo } from 'react';
import './styles/globals.css';

import Navbar from './components/Navbar/Navbar';
import Hero from './components/Hero/Hero';
import Marquee from './components/Marquee/Marquee';
import Products from './components/Products/Products';
import HowToOrder from './components/HowToOrder/HowToOrder';
import Pricing from './components/Pricing/Pricing';
import Mpesa from './components/Mpesa/Mpesa';
import WhyUs from './components/WhyUs/WhyUs';
import Testimonials from './components/Testimonials/Testimonials';
import FAQ from './components/FAQ/FAQ';
import Contact from './components/Contact/Contact';
import Footer from './components/Footer/Footer';
import CartDrawer from './components/CartDrawer/CartDrawer';
import MpesaModal from './components/MpesaModal/MpesaModal';
import Toast from './components/Toast/Toast';

import { WA_SVG } from './components/shared/constants';
import { genRef, kes, wa } from './components/shared/helpers';

export default function App() {
  const [cart, setCart] = useState([]);
  const [cartOpen, setCartOpen] = useState(false);
  const [badgePulse, setBadgePulse] = useState(false);
  const [toasts, setToasts] = useState([]);
  const [scrollPct, setScrollPct] = useState(0);
  const [floatVis, setFloatVis] = useState(false);
  const [menuOpen, setMenuOpen] = useState(false);
  const [cursor, setCursor] = useState({ x: -100, y: -100 });
  const [ring, setRing] = useState({ x: -100, y: -100 });
  const [statsVis, setStatsVis] = useState(false);
  const [ctrs, setCtrs] = useState({ y: 0, p: 0, pr: 0, r: 0 });
  const [ctrsDone, setCtrsDone] = useState(false);
  const [mpesaOpen, setMpesaOpen] = useState(false);
  const statsRef = useRef(null);
  const ringRef = useRef({ x: -100, y: -100 });
  const rafRef = useRef(null);
  const orderRef = useMemo(() => genRef(), []);

  // Cursor
  useEffect(() => {
    const mv = (e) => {
      setCursor({ x: e.clientX, y: e.clientY });
      const anim = () => {
        ringRef.current.x += (e.clientX - ringRef.current.x) * 0.14;
        ringRef.current.y += (e.clientY - ringRef.current.y) * 0.14;
        setRing({ x: ringRef.current.x, y: ringRef.current.y });
      };
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
      rafRef.current = requestAnimationFrame(anim);
    };
    window.addEventListener('mousemove', mv);
    return () => window.removeEventListener('mousemove', mv);
  }, []);

  // Scroll
  useEffect(() => {
    const onScroll = () => {
      const st = window.scrollY;
      const dh = document.documentElement.scrollHeight - window.innerHeight;
      setScrollPct((st / dh) * 100);
      setFloatVis(st > 400);
    };
    window.addEventListener('scroll', onScroll);
    return () => window.removeEventListener('scroll', onScroll);
  }, []);

  // Counters
  useEffect(() => {
    const obs = new IntersectionObserver(([e]) => {
      if (e.isIntersecting && !ctrsDone) {
        setCtrsDone(true); setStatsVis(true);
        const tgt = { y: 60, p: 500, pr: 6, r: 5 };
        const dur = 1800; const start = performance.now();
        const tick = (now) => {
          const prog = Math.min((now - start) / dur, 1);
          const ease = 1 - Math.pow(1 - prog, 3);
          setCtrs({ y: Math.floor(ease * tgt.y), p: Math.floor(ease * tgt.p), pr: Math.floor(ease * tgt.pr), r: Math.min(5, parseFloat((ease * 5).toFixed(1))) });
          if (prog < 1) requestAnimationFrame(tick);
        };
        requestAnimationFrame(tick);
      }
    }, { threshold: 0.3 });
    if (statsRef.current) obs.observe(statsRef.current);
    return () => obs.disconnect();
  }, [ctrsDone]);

  // Reveal
  useEffect(() => {
    const obs = new IntersectionObserver((entries) => entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('vis'); }), { threshold: 0.1 });
    document.querySelectorAll('.reveal').forEach(el => obs.observe(el));
    return () => obs.disconnect();
  }, []);

  const toast = useCallback((msg) => {
    const id = Date.now();
    setToasts(t => [...t, { id, msg }]);
    setTimeout(() => setToasts(t => t.filter(x => x.id !== id)), 3100);
  }, []);

  const addToCart = useCallback((p, gauge, qty = 1) => {
    const price = gauge === 'G30' ? p.g30 : p.g28;
    setCart(prev => {
      const ex = prev.find(i => i.id === p.id && i.gauge === gauge);
      if (ex) return prev.map(i => i.id === p.id && i.gauge === gauge ? { ...i, quantity: i.quantity + qty } : i);
      return [...prev, { id: p.id, name: p.name, gauge, pricePerSheet: price, quantity: qty }];
    });
    setBadgePulse(true); setTimeout(() => setBadgePulse(false), 500);
    toast(`✅ ${p.name} (${gauge}) added to cart`);
  }, [toast]);

  const removeFromCart = (id, gauge) => setCart(p => p.filter(i => !(i.id === id && i.gauge === gauge)));
  const updateQty = (id, gauge, d) => setCart(p => p.map(i => i.id === id && i.gauge === gauge ? { ...i, quantity: Math.max(1, i.quantity + d) } : i));

  const total = useMemo(() => cart.reduce((s, i) => s + i.pricePerSheet * i.quantity, 0), [cart]);
  const count = useMemo(() => cart.reduce((s, i) => s + i.quantity, 0), [cart]);

  const scrollTo = (id) => { document.getElementById(id)?.scrollIntoView({ behavior: 'smooth' }); setMenuOpen(false); };

  const orderMsg = (dloc) => {
    let m = `Hi Dumuzaz Mabati Factory 👋\n\nNEW ORDER\n\n`;
    cart.forEach(i => { m += `▪ ${i.name} (${i.gauge}) × ${i.quantity} sheets — ${kes(i.pricePerSheet * i.quantity)}\n`; });
    m += `\n💰 Total: ${kes(total)}\n`;
    if (dloc) m += `📍 Delivery: ${dloc}\n`;
    m += `\nPaying via M-Pesa Paybill 247247\nAccount 0040179069768\n\nPlease confirm! 🙏`;
    return m;
  };

  return (
    <>
      <div className="cur-dot" style={{ left: cursor.x, top: cursor.y }} />
      <div className="cur-ring" style={{ left: ring.x, top: ring.y }} />
      <div className="scroll-bar" style={{ width: `${scrollPct}%` }} />

      <Navbar
        count={count} badgePulse={badgePulse}
        onCartOpen={() => setCartOpen(true)}
        onScrollTo={scrollTo}
        menuOpen={menuOpen} setMenuOpen={setMenuOpen}
      />

      <Hero onScrollTo={scrollTo} statsVis={statsVis} ctrs={ctrs} statsRef={statsRef} />
      <Marquee />
      <Products onAddToCart={addToCart} />
      <HowToOrder />
      <Pricing onAddToCart={addToCart} />
      <Mpesa onScrollTo={scrollTo} />
      <WhyUs />
      <Testimonials />
      <FAQ />
      <Contact />
      <Footer onScrollTo={scrollTo} onAddToCart={addToCart} />

      <CartDrawer
        cart={cart} open={cartOpen} onClose={() => setCartOpen(false)}
        onRemove={removeFromCart} onUpdateQty={updateQty}
        total={total} count={count}
        onPayMpesa={() => setMpesaOpen(true)}
        onPayWa={(dloc) => wa(orderMsg(dloc))}
      />

      <MpesaModal
        open={mpesaOpen} onClose={() => setMpesaOpen(false)}
        cart={cart} total={total} orderRef={orderRef}
        onFinish={() => setCart([])}
        onToast={toast}
      />

      <button className={`float-wa${floatVis ? ' vis' : ''}`} onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI'd like to order roofing materials.\n📍 My location: [Enter area]\n\nThank you!")}>
        {WA_SVG}
      </button>

      <div className="mob-bar">
        <button className="mob-btn" onClick={() => setCartOpen(true)}>
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
            <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/>
          </svg>
          Cart {count > 0 && `(${count})`}
        </button>
        <button className="mob-btn wa" onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI'd like to place an order.")}>
          {WA_SVG} WhatsApp
        </button>
        <button className="mob-btn" onClick={() => window.open('tel:0785688760')}>
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
            <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.85 12 19.79 19.79 0 0 1 1.8 3.38a2 2 0 0 1 1.99-2.18h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L8.09 9a16 16 0 0 0 6.91 6.91l.94-.94a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z"/>
          </svg>
          Call Now
        </button>
      </div>

      <Toast toasts={toasts} />
    </>
  );
}
EOF
echo "✅ App.jsx"

# ── main.jsx ──────────────────────────────────────────────────────
cat > src/main.jsx << 'EOF'
import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import App from './App.jsx'

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>,
)
EOF
echo "✅ main.jsx"

echo ""
echo "🎉 All done! Now run: npm run dev -- --host"

