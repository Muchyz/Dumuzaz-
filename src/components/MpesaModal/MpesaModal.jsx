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
