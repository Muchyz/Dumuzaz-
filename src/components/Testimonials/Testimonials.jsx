import './Testimonials.css';
import { TESTIMONIALS } from '../shared/constants';

function QuoteIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="tcard-quote-ico">
      <path d="M11.192 15.757c0-.88-.23-1.618-.69-2.217-.326-.412-.768-.683-1.327-.812-.55-.128-1.07-.137-1.54-.028-.16-.95.1-1.95.78-3 .53-.81 1.24-1.48 2.13-2.01L9.24 6c-.83.36-1.67.87-2.52 1.53-.86.66-1.6 1.47-2.23 2.43-.63.96-1.05 2.07-1.27 3.33-.22 1.26-.16 2.48.18 3.66.34 1.18.94 2.1 1.8 2.77.86.67 1.87 1 3.03 1 1.05 0 1.92-.32 2.6-.96.68-.64 1.02-1.46 1.02-2.46l.36.46zm9.608 0c0-.88-.23-1.618-.69-2.217-.326-.412-.768-.683-1.327-.812-.55-.128-1.07-.137-1.54-.028-.16-.95.1-1.95.78-3 .53-.81 1.24-1.48 2.13-2.01L18.848 6c-.83.36-1.67.87-2.52 1.53-.86.66-1.6 1.47-2.23 2.43-.63.96-1.05 2.07-1.27 3.33-.22 1.26-.16 2.48.18 3.66.34 1.18.94 2.1 1.8 2.77.86.67 1.87 1 3.03 1 1.05 0 1.92-.32 2.6-.96.68-.64 1.02-1.46 1.02-2.46l.36.46z"/>
    </svg>
  );
}

function StarIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="star-svg">
      <path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/>
    </svg>
  );
}

function VerifiedIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="currentColor" className="verified-ico">
      <path d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"/>
    </svg>
  );
}

export default function Testimonials() {
  return (
    <section className="testi-sec">
      {/* subtle background pattern */}
      <div className="testi-bg" aria-hidden="true" />

      <div className="container">
        <div className="reveal testi-header">
          <div className="sec-label">Customer Reviews</div>
          <h2 className="sec-h2">What Our <em>Clients Say</em></h2>
          <p className="testi-subhead">
            Trusted by homeowners and contractors across Kenya
          </p>
          <div className="testi-summary">
            <div className="testi-rating-big">
              <span className="rating-num">5.0</span>
              <div className="rating-stars-row">
                {[...Array(5)].map((_, i) => <StarIcon key={i} />)}
              </div>
              <span className="rating-count">from 20,000+ customers</span>
            </div>
          </div>
        </div>

        <div className="testi-grid">
          {TESTIMONIALS.map((t, i) => (
            <div
              key={i}
              className="tcard reveal"
              style={{ transitionDelay: `${(i % 3) * 0.1}s` }}
            >
              <div className="tcard-top">
                <QuoteIcon />
                <div className="tcard-stars">
                  {[...Array(5)].map((_, si) => <StarIcon key={si} />)}
                </div>
              </div>

              <p className="tcard-text">{t.text}</p>

              <div className="tcard-footer">
                <div className="tcard-auth">
                  <div className="tcard-avatar">
                    <span className="tcard-init">{t.init}</span>
                  </div>
                  <div className="tcard-info">
                    <div className="tcard-name">{t.name}</div>
                    <div className="tcard-role">{t.role}</div>
                  </div>
                </div>
                <div className="tcard-verified">
                  <VerifiedIcon />
                  <span>Verified</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}