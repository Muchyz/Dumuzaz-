import { useState, useEffect, useRef } from 'react';
import './Navbar.css';
import { CART_SVG, PHONE_SVG, WA_SVG } from '../shared/constants';
import { wa } from '../shared/helpers';

const NAV = [
  ['products', 'Products'],
  ['pricing', 'Pricing'],
  ['how-to-order', 'How to Order'],
  ['why-us', 'Why Us'],
  ['testimonials', 'Reviews'],
  ['faq', 'FAQ'],
  ['contact', 'Contact'],
];

export default function Navbar({ count, badgePulse, onCartOpen, onScrollTo, menuOpen, setMenuOpen }) {
  const [scrolled, setScrolled] = useState(false);
  const [active, setActive]     = useState('');
  const [hovered, setHovered]   = useState(null);
  const [inkStyle, setInkStyle] = useState({});
  const linkRefs                = useRef({});

  useEffect(() => {
    const fn = () => setScrolled(window.scrollY > 24);
    window.addEventListener('scroll', fn, { passive: true });
    return () => window.removeEventListener('scroll', fn);
  }, []);

  useEffect(() => {
    const key = hovered ?? active;
    const el  = linkRefs.current[key];
    if (!el) { setInkStyle({ opacity: 0 }); return; }
    setInkStyle({ left: el.offsetLeft, width: el.offsetWidth, opacity: 1 });
  }, [hovered, active]);

  const go = (id) => { setActive(id); onScrollTo(id); setMenuOpen(false); };

  return (
    <>
      <header className={`nav${scrolled ? ' nav--solid' : ''}`}>
        <div className="nav__wrap">

          {/* Logo */}
          <button className="logo" onClick={() => go('hero')}>
            <div className="logo__mark">
              <svg viewBox="0 0 24 24" fill="none" stroke="#fff" strokeWidth="2.5"
                strokeLinecap="round" strokeLinejoin="round" width="18" height="18">
                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
                <polyline points="9 22 9 12 15 12 15 22"/>
              </svg>
            </div>
            <div className="logo__text">
              <span className="logo__name">DUMUZAZ</span>
              <span className="logo__sub">Mabati Factory Ltd</span>
            </div>
          </button>

          {/* Desktop links */}
          <nav className="nav__links" onMouseLeave={() => setHovered(null)}>
            <span className="nav__ink" style={inkStyle} />
            {NAV.map(([id, label]) => (
              <button
                key={id}
                ref={el => linkRefs.current[id] = el}
                className={`nav__link${active === id ? ' nav__link--on' : ''}`}
                onMouseEnter={() => setHovered(id)}
                onClick={() => go(id)}
              >
                {label}
              </button>
            ))}
          </nav>

          {/* Right actions */}
          <div className="nav__actions">
            <a className="btn-call" href="tel:0785688760">
              {PHONE_SVG}
              <span>0785 688 760</span>
            </a>

            <button className="btn-wa"
              onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI need roofing materials.\n📍 My location: [Enter area]\n\nThank you!")}>
              <span className="btn-wa__shine" />
              {WA_SVG}
              <span>WhatsApp</span>
            </button>

            <button className="cart-btn" onClick={onCartOpen}>
              {CART_SVG}
              {count > 0 && (
                <span className={`cart-badge${badgePulse ? ' cart-badge--pop' : ''}`}>
                  {count > 9 ? '9+' : count}
                </span>
              )}
            </button>

            <button
              className={`burger${menuOpen ? ' burger--x' : ''}`}
              onClick={() => setMenuOpen(!menuOpen)}
              aria-label="Menu"
            >
              <span /><span /><span />
            </button>
          </div>
        </div>
      </header>

      {/* Scrim */}
      <div className={`scrim${menuOpen ? ' scrim--on' : ''}`} onClick={() => setMenuOpen(false)} />

      {/* Drawer */}
      <aside className={`drawer${menuOpen ? ' drawer--open' : ''}`}>

        {/* Drawer header — blue strip */}
        <div className="drawer__head">
          <div className="logo">
            <div className="logo__mark">
              <svg viewBox="0 0 24 24" fill="none" stroke="#fff" strokeWidth="2.5"
                strokeLinecap="round" strokeLinejoin="round" width="18" height="18">
                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
                <polyline points="9 22 9 12 15 12 15 22"/>
              </svg>
            </div>
            <div className="logo__text">
              <span className="logo__name">DUMUZAZ</span>
              <span className="logo__sub">Mabati Factory Ltd</span>
            </div>
          </div>
          <button className="drawer__x" onClick={() => setMenuOpen(false)}>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
              strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"
              width="18" height="18">
              <line x1="18" y1="6" x2="6" y2="18"/>
              <line x1="6" y1="6" x2="18" y2="18"/>
            </svg>
          </button>
        </div>

        {/* All sections */}
        <nav className="drawer__nav">
          {NAV.map(([id, label], i) => (
            <button
              key={id}
              className="drawer__link"
              style={{ '--i': i }}
              onClick={() => go(id)}
            >
              <span className="drawer__num">0{i + 1}</span>
              <span className="drawer__label">{label}</span>
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"
                strokeLinecap="round" strokeLinejoin="round" width="16" height="16">
                <path d="M5 12h14M12 5l7 7-7 7"/>
              </svg>
            </button>
          ))}
        </nav>

        <div className="drawer__line" />

        {/* CTAs */}
        <div className="drawer__ctas">
          <button className="btn-wa btn-wa--full"
            onClick={() => { setMenuOpen(false); wa("Hi! I'd like a quote from Dumuzaz Mabati Factory."); }}>
            <span className="btn-wa__shine" />
            {WA_SVG}
            <span>WhatsApp Us</span>
          </button>
          <a className="btn-call btn-call--full" href="tel:0785688760">
            {PHONE_SVG}
            <span>0785 688 760</span>
          </a>
          <button className="btn-cart btn-cart--full"
            onClick={() => { setMenuOpen(false); onCartOpen(); }}>
            {CART_SVG}
            <span>View Cart {count > 0 && `(${count})`}</span>
          </button>
        </div>

        <p className="drawer__since">Kenya's Trusted Roofing Specialists · Est. 1961</p>
      </aside>
    </>
  );
}