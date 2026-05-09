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
