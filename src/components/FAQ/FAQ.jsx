import { useState } from 'react';
import './FAQ.css';
import { FAQS } from '../shared/constants';

export default function FAQ() {
  const [open, setOpen] = useState(null);
  return (
    <section className="faq-sec">
      <div className="container">
        <div className="reveal">
          <div className="sec-label">FAQ</div>
          <h2 className="sec-h2">Frequently Asked <em>Questions</em></h2>
        </div>
        <div className="faq-list">
          {FAQS.map((f, i) => (
            <div key={i} className="faq-item reveal" style={{ transitionDelay: `${i * 0.07}s` }}>
              <button className="faq-q" onClick={() => setOpen(open === i ? null : i)}>
                {f.q}
                <span className={`faq-icon${open === i ? ' open' : ''}`}>+</span>
              </button>
              <div className={`faq-a${open === i ? ' open' : ''}`}>{f.a}</div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
