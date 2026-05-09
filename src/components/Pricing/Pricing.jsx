import './Pricing.css';
import { wa } from '../shared/helpers';

function CartIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
      <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
      <path d="M1 1h4l2.68 13.39a2 2 0 002 1.61h9.72a2 2 0 002-1.61L23 6H6"/>
    </svg>
  );
}
function WhatsAppIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor">
      <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
    </svg>
  );
}
function InfoIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
      <circle cx="12" cy="12" r="10"/>
      <line x1="12" y1="16" x2="12" y2="12"/>
      <line x1="12" y1="8" x2="12.01" y2="8"/>
    </svg>
  );
}
function TagIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
      <path d="M20.59 13.41l-7.17 7.17a2 2 0 01-2.83 0L2 12V2h10l8.59 8.59a2 2 0 010 2.82z"/>
      <line x1="7" y1="7" x2="7.01" y2="7"/>
    </svg>
  );
}
function TrussIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
      <path d="M3 18L12 4l9 14H3z"/>
      <line x1="3" y1="18" x2="21" y2="18"/>
      <line x1="12" y1="4" x2="7.5" y2="11"/>
      <line x1="12" y1="4" x2="16.5" y2="11"/>
      <line x1="7.5" y1="11" x2="16.5" y2="11"/>
    </svg>
  );
}

const kes = n => `KES ${n.toLocaleString()}`;

const PRODUCTS = [
  { id: 1, name: 'Box Profile',      g30: 400, g28: 520, category: 'sheets' },
  { id: 2, name: 'Corrugated Mabati',g30: 350, g28: 420, category: 'sheets' },
  { id: 3, name: 'Ordinary Mabati',  g30: 300, g28: 400, category: 'sheets' },
  { id: 4, name: 'Versatile Mabati', g30: 550, g28: 650, category: 'sheets' },
  { id: 5, name: 'Roman Tile',        g30: 600, g28: 720, category: 'sheets' },
  { id: 6, name: 'Steel Trusses',     g30: null, g28: null, category: 'trusses' },
];

export default function Pricing({ onAddToCart }) {
  return (
    <section className="pricing-sec" id="pricing">
      <div className="pricing-bg" aria-hidden="true">
        <div className="pricing-orb pricing-orb--1" />
        <div className="pricing-orb pricing-orb--2" />
        <div className="pricing-grid-lines" />
      </div>

      <div className="container">
        <div className="reveal pricing-header">
          <div className="sec-label">Transparent Pricing</div>
          <h2 className="sec-h2">Factory Direct Prices, <em>No Middlemen</em></h2>
          <p className="pricing-subhead">
            All prices per sheet — no hidden fees, no agent markups.
          </p>
        </div>

        {/* Gauge legend */}
        <div className="gauge-legend">
          <div className="gauge-badge gauge-badge--g30">
            <span className="gauge-dot gauge-dot--g30" />
            G30 <span className="gauge-desc">Standard</span>
          </div>
          <div className="gauge-badge gauge-badge--g28">
            <span className="gauge-dot gauge-dot--g28" />
            G28 <span className="gauge-desc">Heavy Duty</span>
          </div>
        </div>

        {/* Desktop table */}
        <div className="table-wrap">
          <table className="price-table">
            <thead>
              <tr>
                <th>Product</th>
                <th><span className="th-gauge th-gauge--g30">G30</span> Standard</th>
                <th><span className="th-gauge th-gauge--g28">G28</span> Heavy Duty</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {PRODUCTS.map((p, i) => (
                <tr key={p.id} style={{ '--row-i': i }}>
                  <td>
                    <div className="product-cell">
                      {p.category === 'trusses'
                        ? <span className="product-icon"><TrussIcon /></span>
                        : <span className="product-dot" />}
                      <span className="product-name">{p.name}</span>
                      {p.category === 'trusses' && <span className="custom-badge">Custom</span>}
                    </div>
                  </td>
                  <td>
                    {p.g30
                      ? <span className="price-chip price-chip--g30">{kes(p.g30)}</span>
                      : <span className="price-na">—</span>}
                  </td>
                  <td>
                    {p.g28
                      ? <span className="price-chip price-chip--g28">{kes(p.g28)}</span>
                      : <span className="price-na">—</span>}
                  </td>
                  <td>
                    {p.category === 'trusses' ? (
                      <button className="btn-ptable btn-ptable--wa"
                        onClick={() => wa('Hi! I need a custom Steel Trusses quote from Dumuzaz Mabati Factory.')}>
                        <WhatsAppIcon /> Get Quote
                      </button>
                    ) : (
                      <button className="btn-ptable btn-ptable--cart"
                        onClick={() => onAddToCart && onAddToCart(p, 'G30', 1)}>
                        <CartIcon /> Add to Cart
                      </button>
                    )}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>

        {/* Mobile cards */}
        <div className="price-cards">
          {PRODUCTS.map((p, i) => (
            <div key={p.id} className="price-card" style={{ '--row-i': i }}>
              <div className="price-card-header">
                {p.category === 'trusses'
                  ? <span className="product-icon product-icon--sm"><TrussIcon /></span>
                  : <span className="product-dot" />}
                <span className="product-name">{p.name}</span>
                {p.category === 'trusses' && <span className="custom-badge">Custom</span>}
                <TagIcon />
              </div>
              {p.category !== 'trusses' && (
                <div className="price-card-body">
                  <div className="price-card-row">
                    <span className="price-card-label">
                      <span className="gauge-dot gauge-dot--g30" /> G30 Standard
                    </span>
                    <span className="price-chip price-chip--g30">{kes(p.g30)}</span>
                  </div>
                  <div className="price-card-row">
                    <span className="price-card-label">
                      <span className="gauge-dot gauge-dot--g28" /> G28 Heavy Duty
                    </span>
                    <span className="price-chip price-chip--g28">{kes(p.g28)}</span>
                  </div>
                </div>
              )}
              {p.category === 'trusses' && (
                <div className="price-card-body">
                  <p className="trusses-note">
                    Custom fabricated to your roof dimensions. Contact us for a tailored quote.
                  </p>
                </div>
              )}
              <div className="price-card-footer">
                {p.category === 'trusses' ? (
                  <button className="btn-ptable btn-ptable--wa btn-ptable--full"
                    onClick={() => wa('Hi! I need a custom Steel Trusses quote from Dumuzaz Mabati Factory.')}>
                    <WhatsAppIcon /> Get Quote on WhatsApp
                  </button>
                ) : (
                  <button className="btn-ptable btn-ptable--cart btn-ptable--full"
                    onClick={() => onAddToCart && onAddToCart(p, 'G30', 1)}>
                    <CartIcon /> Add to Cart
                  </button>
                )}
              </div>
            </div>
          ))}
        </div>

        {/* Note */}
        <div className="price-note">
          <span className="price-note-icon"><InfoIcon /></span>
          <span>All prices per sheet. Delivery fees vary by location and volume. Contact us for bulk discounts on orders above 100 sheets.</span>
        </div>
      </div>
    </section>
  );
}