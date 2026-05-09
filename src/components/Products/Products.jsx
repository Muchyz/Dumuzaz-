import { useState, useMemo, useEffect, useRef } from 'react';
import './Products.css';
import { PRODUCTS } from '../shared/constants';
import { kes, wa } from '../shared/helpers';

const IMG_MAP = {
  box:        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80',
  corrugated: 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=600&q=80',
  tiles:      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600&q=80',
  trusses:    'https://images.unsplash.com/photo-1486325212027-8081e485255e?w=600&q=80',
};

const FALLBACK_IMG = 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=600&q=80';

const FILTERS = [
  ['all',        'All Products'],
  ['box',        'Box Profile'],
  ['corrugated', 'Corrugated'],
  ['tiles',      'Tiles'],
  ['trusses',    'Trusses'],
];

export default function Products({ onAddToCart }) {
  const [filter, setFilter] = useState('all');
  const [gauges, setGauges] = useState({});
  const [qtys,   setQtys]   = useState({});
  const gridRef = useRef(null);

  const filtered = useMemo(() => {
    if (filter === 'all') return PRODUCTS;
    return PRODUCTS.filter(p => p.category === filter);
  }, [filter]);

  // Re-trigger reveal every time filtered list changes
  useEffect(() => {
    if (!gridRef.current) return;
    const cards = gridRef.current.querySelectorAll('.pcard');
    // Reset first
    cards.forEach(c => c.classList.remove('visible'));

    const io = new IntersectionObserver(
      entries => entries.forEach(e => {
        if (e.isIntersecting) {
          e.target.classList.add('visible');
          io.unobserve(e.target);
        }
      }),
      { threshold: 0.05 }
    );
    cards.forEach(c => io.observe(c));
    return () => io.disconnect();
  }, [filtered]);

  function setGauge(id, val) { setGauges(prev => ({ ...prev, [id]: val })); }
  function setQty(id, val)   { setQtys(prev  => ({ ...prev, [id]: Math.max(1, val) })); }

  return (
    <section className="products-sec" id="products">
      <div className="container">

        {/* ── Header ── */}
        <div className="products-header">
          <div className="sec-label">Our Products</div>
          <h2 className="sec-h2">Premium Roofing <em>Materials</em></h2>
          <p className="sec-sub">
            Factory-direct pricing. All gauges in stock. Nationwide delivery available.
          </p>
          <div className="filter-row">
            {FILTERS.map(([v, l]) => (
              <button
                key={v}
                className={`ftab${filter === v ? ' active' : ''}`}
                onClick={() => setFilter(v)}
              >
                {l}
              </button>
            ))}
          </div>
        </div>

        {/* ── Grid ── */}
        <div className="products-grid" ref={gridRef}>

          {filtered.length === 0 && (
            <div className="products-empty">No products found.</div>
          )}

          {filtered.map((p, i) => {
            const g       = gauges[p.id] || 'G30';
            const qty     = qtys[p.id]   || 1;
            const price   = g === 'G30'  ? p.g30 : p.g28;
            const isTruss = p.category === 'trusses';
            const imgSrc  = IMG_MAP[p.category] || FALLBACK_IMG;

            return (
              <div
                key={p.id}
                className="pcard"
                style={{ transitionDelay: `${(i % 3) * 0.08}s` }}
              >
                {/* ── Image ── */}
                <div className="pcard-img-wrap">
                  <img
                    src={imgSrc}
                    alt={p.name}
                    className="pcard-img"
                    loading="lazy"
                    onError={e => { e.target.src = FALLBACK_IMG; }}
                  />
                  <div className="pcard-img-overlay" />
                  {p.badge && (
                    <span className={`pcard-badge ${p.badgeCls}`}>{p.badge}</span>
                  )}
                  <span className="pcard-cat-pill">{p.name}</span>
                </div>

                {/* ── Body ── */}
                <div className="pcard-body">
                  <div className="pcard-top-row">
                    <div className="pcard-name">{p.name}</div>
                    <div className="pcard-icon">{p.icon}</div>
                  </div>
                  <div className="pcard-desc">{p.desc}</div>

                  {/* Sheet products */}
                  {p.g30 && !isTruss && (
                    <>
                      <div className="gauge-row">
                        {[['G30','G30 Standard'], ['G28','G28 Heavy']].map(([gv, gl]) => (
                          <button
                            key={gv}
                            className={`gbtn${g === gv ? ' active' : ''}`}
                            onClick={() => setGauge(p.id, gv)}
                          >
                            {gl}
                          </button>
                        ))}
                      </div>

                      <div className="price-qty-row">
                        <div className="price-block">
                          <div className="pcard-price">{kes(price)}</div>
                          <div className="pcard-per">per sheet · {g}</div>
                        </div>
                        <div className="qty-row">
                          <button className="qbtn" onClick={() => setQty(p.id, qty - 1)}>−</button>
                          <input
                            className="qnum"
                            type="number"
                            min="1"
                            value={qty}
                            onChange={e => setQty(p.id, parseInt(e.target.value) || 1)}
                          />
                          <button className="qbtn" onClick={() => setQty(p.id, qty + 1)}>+</button>
                        </div>
                      </div>

                      <div className="pcard-total">
                        Total: <strong>{kes(price * qty)}</strong>
                        <span className="pcard-total-sheets"> · {qty} sheet{qty > 1 ? 's' : ''}</span>
                      </div>

                      <div className="pcard-actions">
                        <button
                          className="btn-add-cart"
                          onClick={() => onAddToCart(p, g, qty)}
                        >
                          🛒 Add to Cart
                        </button>
                        <button
                          className="btn-wa-outline"
                          onClick={() => wa(
                            `Hi Dumuzaz Mabati Factory 👋\n\nI'm interested in *${p.name}*\n📐 Gauge: ${g}\n🔢 Quantity: ${qty} sheets\n💰 Total: ${kes(price * qty)}\n\nReady to order!`
                          )}
                        >
                          💬 WhatsApp Quote
                        </button>
                      </div>
                    </>
                  )}

                  {/* Steel Trusses */}
                  {isTruss && (
                    <div className="truss-cta">
                      <div className="truss-note">
                        Custom fabricated to your roof specs. Share dimensions for an instant quote.
                      </div>
                      <button
                        className="btn-wa-solid"
                        onClick={() => wa(
                          "Hi Dumuzaz Mabati Factory 👋\n\nI need a custom quote for *Steel Trusses*.\n📐 Roof span: [Enter metres]\n🏠 Building type: [Enter details]\n\nPlease advise on pricing."
                        )}
                      >
                        💬 Get Custom Quote
                      </button>
                    </div>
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