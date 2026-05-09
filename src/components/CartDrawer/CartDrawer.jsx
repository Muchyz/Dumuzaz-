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
