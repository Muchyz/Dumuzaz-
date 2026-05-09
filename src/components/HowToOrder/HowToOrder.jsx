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
