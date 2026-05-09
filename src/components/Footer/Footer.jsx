import './Footer.css';
import { PRODUCTS } from '../shared/constants';
import { wa } from '../shared/helpers';

function HomeIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="white" className="logo-home-ico">
      <path d="M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z"/>
    </svg>
  );
}
function PhoneIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="flink-ico">
      <path d="M6.62 10.79c1.44 2.83 3.76 5.14 6.59 6.59l2.2-2.2c.27-.27.67-.36 1.02-.24 1.12.37 2.33.57 3.57.57.55 0 1 .45 1 1V20c0 .55-.45 1-1 1-9.39 0-17-7.61-17-17 0-.55.45-1 1-1h3.5c.55 0 1 .45 1 1 0 1.25.2 2.45.57 3.57.11.35.03.74-.25 1.02l-2.2 2.2z"/>
    </svg>
  );
}
function WhatsAppIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="flink-ico">
      <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
    </svg>
  );
}
function EmailIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="flink-ico">
      <path d="M20 4H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
    </svg>
  );
}
function LocationIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="flink-ico">
      <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z"/>
    </svg>
  );
}
function ChevronIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round" className="flink-chevron">
      <polyline points="9 18 15 12 9 6"/>
    </svg>
  );
}
function MpesaIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="fbadge-ico">
      <path d="M11 2a9 9 0 100 18A9 9 0 0011 2zm1 13H10v-5h2v5zm0-7H10V6h2v2z"/>
    </svg>
  );
}
function ShieldIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="fbadge-ico">
      <path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4zm-2 16l-4-4 1.41-1.41L10 14.17l6.59-6.59L18 9l-8 8z"/>
    </svg>
  );
}
function PaybillIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="fbadge-ico">
      <path d="M20 4H4c-1.11 0-2 .89-2 2v12c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V6c0-1.11-.89-2-2-2zm0 14H4v-6h16v6zm0-10H4V6h16v2z"/>
    </svg>
  );
}
function ArrowUpIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
      <line x1="12" y1="19" x2="12" y2="5"/><polyline points="5 12 12 5 19 12"/>
    </svg>
  );
}

const NAV_LINKS = [
  ['products',      'Products'],
  ['pricing',       'Pricing'],
  ['how-to-order',  'How to Order'],
  ['contact',       'Contact'],
];

export default function Footer({ onScrollTo, onAddToCart }) {
  return (
    <footer className="footer">
      {/* top accent line */}
      <div className="footer-accent-bar" />

      <div className="container">
        <div className="footer-grid">

          {/* ── Brand col ── */}
          <div className="footer-brand-col">
            <div className="footer-logo-row">
              <div className="logo-icon">
                <HomeIcon />
              </div>
              <div>
                <div className="footer-logo-main">DUMUZAZ</div>
                <div className="footer-logo-sub">Mabati Factory Ltd</div>
              </div>
            </div>

            <p className="footer-tagline">Kenya's Trusted Roofing Specialists Since 1961</p>
            <p className="footer-desc">
              Factory-direct pricing on Box Profile, Corrugated, Roman Tiles and Steel Trusses.
              Serving Kenya's contractors and homeowners nationwide.
            </p>

            <div className="footer-badges">
              <div className="fbadge">
                <MpesaIcon /> M-PESA
              </div>
              <div className="fbadge">
                <ShieldIcon /> ABSA BANK
              </div>
              <div className="fbadge">
                <PaybillIcon /> PAYBILL
              </div>
            </div>
          </div>

          {/* ── Quick links ── */}
          <div className="footer-col">
            <div className="ftitle">Quick Links</div>
            <nav className="flink-list">
              {NAV_LINKS.map(([id, label]) => (
                <button key={id} className="flink" onClick={() => onScrollTo(id)}>
                  <ChevronIcon />
                  {label}
                </button>
              ))}
            </nav>
          </div>

          {/* ── Products ── */}
          <div className="footer-col">
            <div className="ftitle">Products</div>
            <nav className="flink-list">
              {PRODUCTS.map(p => (
                <button
                  key={p.id}
                  className="flink"
                  onClick={() =>
                    p.category === 'trusses'
                      ? wa(`Hi! I need a quote for ${p.name} from Dumuzaz Mabati Factory.`)
                      : onAddToCart(p, 'G30', 1)
                  }
                >
                  <ChevronIcon />
                  {p.name}
                </button>
              ))}
            </nav>
          </div>

          {/* ── Contact ── */}
          <div className="footer-col">
            <div className="ftitle">Get in Touch</div>
            <nav className="flink-list">
              <button className="flink" onClick={() => window.open('tel:0785688760')}>
                <PhoneIcon /> 0785 688 760
              </button>
              <button className="flink flink--wa" onClick={() => wa('Hi! I need information from Dumuzaz Mabati Factory Ltd.')}>
                <WhatsAppIcon /> WhatsApp Us
              </button>
              <button className="flink" onClick={() => window.open('mailto:mabatifactoryltd@gmail.com')}>
                <EmailIcon /> mabatifactoryltd@gmail.com
              </button>
              <div className="flink flink--static">
                <LocationIcon /> Athi River, Mombasa Road, Nairobi
              </div>
            </nav>

            <div className="footer-hours">
              <div className="hours-label">Working Hours</div>
              <div className="hours-row">
                <span>Mon – Sat</span><span>7:00 AM – 6:00 PM</span>
              </div>
              <div className="hours-row">
                <span>Sunday</span><span>8:00 AM – 2:00 PM</span>
              </div>
            </div>
          </div>
        </div>

        {/* ── Bottom bar ── */}
        <div className="footer-bottom">
          <span className="fcopy">© {new Date().getFullYear()} Dumuzaz Mabati Factory Ltd. All rights reserved.</span>
          <span className="fcopy fcopy--mid">Kenya's Trusted Roofing Specialists Since 1961</span>
          <button className="back-top" onClick={() => window.scrollTo({ top: 0, behavior: 'smooth' })} aria-label="Back to top">
            <ArrowUpIcon />
          </button>
        </div>
      </div>
    </footer>
  );
}