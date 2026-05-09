import { useEffect, useState } from 'react';
import './Hero.css';
import { wa } from '../shared/helpers';

const TW_WORDS = ["Box Profile Sheets", "Roman Tile Sheets", "Corrugated Mabati", "Steel Trusses", "Stone Coated Tiles"];

const MABATI = [
  { name: 'Box Profile',       g30: 'G30 @ KES 400', g28: 'G28 @ KES 520' },
  { name: 'Corrugated Mabati', g30: 'G30 @ KES 350', g28: 'G28 @ KES 420' },
  { name: 'Ordinary Mabati',   g30: 'G30 @ KES 300', g28: 'G28 @ KES 400' },
  { name: 'Versatile Mabati',  g30: 'G30 @ KES 550', g28: 'G28 @ KES 650' },
  { name: 'Roman Tile',        g30: 'G30 @ KES 600', g28: 'G28 @ KES 720' },
];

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

      <div className="hero-stripes" aria-hidden="true">
        {[...Array(8)].map((_, i) => <span key={i} />)}
      </div>

      <div className="hero-inner">

        {/* ── LEFT ── */}
        <div className="hero-left">

          <div className="hero-eyebrow">Kenya's No.1 Mabati Supplier</div>

          <h1 className="hero-h1">
            Premium<br />
            <span className="h1-outline">Roofing</span><br />
            <span className="h1-red">Materials.</span>
          </h1>

          <div className="hero-typewriter">
            <span className="tw-label">Now stocking:</span>
            <span className="tw-word">{twTxt}</span>
            <span className="tw-cursor" />
          </div>

          <p className="hero-sub">
            Factory-direct pricing on Box Profile, Corrugated, Roman Tiles &amp; Steel Trusses.
            Trusted by Kenya's contractors and property developers since 1961.
          </p>

          <div className="hero-ctas">
            <button className="btn-primary" onClick={() => onScrollTo('products')}>
              🛒 Shop Products
            </button>
            <button className="btn-wa" onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI need roofing materials.\n📍 My location: [Enter area]\n\nPlease send a quote. Thank you!")}>
              💬 Free WhatsApp Quote
            </button>
          </div>

          <div className="trust-badges">
            {['✓ Since 1961', '✓ M-Pesa Ready', '✓ Nationwide Delivery', '✓ Factory Prices'].map(b => (
              <span key={b} className="tbadge">{b}</span>
            ))}
          </div>

          <div className="hero-stats" ref={statsRef}>
            {[
              { n: ctrs.y + '+', l: 'Years Experience' },
              { n: ctrs.p + '+', l: 'Projects Done' },
              { n: ctrs.pr,      l: 'Product Lines' },
              { n: ctrs.r + '★', l: 'Rating' },
            ].map((s, i) => (
              <div key={i} className={`hstat${statsVis ? ' vis' : ''}`} style={{ transitionDelay: `${i * 0.13}s` }}>
                <span className="hstat-num">{s.n}</span>
                <span className="hstat-lbl">{s.l}</span>
              </div>
            ))}
          </div>
        </div>

        {/* ── RIGHT ── */}
        <div className="hero-right">

          <div className="hero-img-wrap">
            <img
              src="https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=900&q=80"
              alt="Mabati roofing sheets"
              className="hero-img"
            />
            <a href="tel:+254785688760" className="img-phone-badge">
              📞 +254 785 688760
            </a>
          </div>

          <div className="hero-card">
            <div className="hcard-top">
              <div className="hcard-title">All Types of Mabati</div>
              <div className="hcard-badge">BEST<br />PRICE</div>
            </div>

            <div className="hcard-list">
              {MABATI.map((p, i) => (
                <div key={i} className="hcard-row">
                  <span className="hcard-name">{p.name}</span>
                  <div className="hcard-prices">
                    <span className="hcard-g30">{p.g30}</span>
                    <span className="hcard-g28">{p.g28}</span>
                  </div>
                </div>
              ))}

              <div className="hcard-row hcard-row--truss">
                <span className="hcard-name">Steel Trusses</span>
                <span className="hcard-quote">Quote on Request</span>
              </div>
            </div>

            <button className="hcard-cta" onClick={() => onScrollTo('products')}>
              View All Products →
            </button>
          </div>

        </div>
      </div>
    </section>
  );
}