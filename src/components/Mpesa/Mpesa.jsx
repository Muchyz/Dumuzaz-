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
