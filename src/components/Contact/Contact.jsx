import { useState } from 'react';
import './Contact.css';
import { wa } from '../shared/helpers';

/* ── Icons ───────────────────────────────────────────── */
function PhoneIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
      <path d="M22 16.92v3a2 2 0 01-2.18 2 19.79 19.79 0 01-8.63-3.07A19.5 19.5 0 013.07 10.8 19.79 19.79 0 01.02 2.18 2 2 0 012 0h3a2 2 0 012 1.72c.127.96.361 1.903.7 2.81a2 2 0 01-.45 2.11L6.09 7.91a16 16 0 006 6l1.27-1.27a2 2 0 012.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0122 14.92z"/>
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
function EmailIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
      <rect x="2" y="4" width="20" height="16" rx="2"/>
      <path d="M22 7l-8.97 5.7a1.94 1.94 0 01-2.06 0L2 7"/>
    </svg>
  );
}
function LocationIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
      <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7z"/>
      <circle cx="12" cy="9" r="2.5"/>
    </svg>
  );
}
function MapPinIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round">
      <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7z"/>
      <circle cx="12" cy="9" r="2.5"/>
    </svg>
  );
}
function ArrowIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" style={{width:14,height:14}}>
      <path d="M7 17L17 7M7 7h10v10"/>
    </svg>
  );
}
function QuoteIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" style={{width:26,height:26,flexShrink:0,color:'var(--brand)'}}>
      <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/>
      <polyline points="14 2 14 8 20 8"/>
      <line x1="16" y1="13" x2="8" y2="13"/>
      <line x1="16" y1="17" x2="8" y2="17"/>
      <polyline points="10 9 9 9 8 9"/>
    </svg>
  );
}
function SendIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" style={{width:15,height:15}}>
      <line x1="22" y1="2" x2="11" y2="13"/>
      <polygon points="22 2 15 22 11 13 2 9 22 2"/>
    </svg>
  );
}
function LockIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" style={{width:12,height:12,display:'inline',marginRight:4,verticalAlign:'middle'}}>
      <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
      <path d="M7 11V7a5 5 0 0110 0v4"/>
    </svg>
  );
}
function ClockIcon() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" style={{width:13,height:13}}>
      <circle cx="12" cy="12" r="10"/>
      <polyline points="12 6 12 12 16 14"/>
    </svg>
  );
}

/* ── Data ────────────────────────────────────────────── */
const CONTACT_ITEMS = [
  { Icon: PhoneIcon,    lbl: 'Phone',    val: '0785 688 760',                      href: 'tel:0785688760',                    color: '#2563eb' },
  { Icon: WhatsAppIcon, lbl: 'WhatsApp', val: '+254 785 688 760',                  href: 'https://wa.me/254785688760',        color: '#16a34a' },
  { Icon: EmailIcon,    lbl: 'Email',    val: 'mabatifactoryltd@gmail.com',        href: 'mailto:mabatifactoryltd@gmail.com', color: '#dc2626' },
  { Icon: LocationIcon, lbl: 'Location', val: 'Athi River, Mombasa Road, Nairobi', href: null,                               color: '#d97706' },
];

const JOTFORM_URL = ''; // ← paste your Jotform URL here when ready

const PLACEHOLDER_FIELDS = [
  { label: 'Full Name',             placeholder: 'Your full name',              type: 'input'    },
  { label: 'WhatsApp Phone Number', placeholder: '(254) 712 345 678',           type: 'input'    },
  { label: 'Location',              placeholder: 'e.g. Ruiru, Kiambu',          type: 'input'    },
  { label: 'Message',               placeholder: 'Your requirements or questions...', type: 'textarea' },
];

/* ── Component ───────────────────────────────────────── */
export default function Contact() {
  return (
    <section className="contact-sec" id="contact">
      <div className="container">

        <div className="reveal">
          <div className="sec-label">Get in Touch</div>
          <h2 className="sec-h2">Contact <em>Us</em></h2>
        </div>

        <div className="contact-grid">

          {/* ── LEFT — info ── */}
          <div className="contact-left">
            <p className="contact-intro">
              We're based in Nairobi and ready to help with quotes, delivery, and product advice.
            </p>

            <div className="contact-items">
              {CONTACT_ITEMS.map(({ Icon, lbl, val, href, color }) => {
                const inner = (
                  <>
                    <div className="contact-ico" style={{ '--ico-color': color }}>
                      <Icon />
                    </div>
                    <div className="contact-text">
                      <div className="contact-lbl">{lbl}</div>
                      <div className="contact-val">{val}</div>
                    </div>
                    {href && <span className="contact-arrow"><ArrowIcon /></span>}
                  </>
                );
                return href
                  ? <a key={lbl} className="contact-row contact-row--link" href={href} target="_blank" rel="noreferrer">{inner}</a>
                  : <div key={lbl} className="contact-row">{inner}</div>;
              })}
            </div>

            <button
              className="map-box"
              onClick={() => window.open('https://maps.google.com/?q=Athi+River+Mombasa+Road+Nairobi', '_blank')}
              aria-label="Open location in Google Maps"
            >
              <div className="map-pin-ring"><MapPinIcon /></div>
              <div className="map-box-text">
                <strong>Dumuzaz Mabati Factory Ltd</strong>
                <span>Athi River, Mombasa Road, Nairobi</span>
              </div>
              <div className="map-box-cta"><ArrowIcon /> Open in Google Maps</div>
            </button>
          </div>

          {/* ── RIGHT — quote form ── */}
          <div className="contact-right">
            <div className="quote-card">

              <div className="quote-card-header">
                <QuoteIcon />
                <div>
                  <h3 className="quote-title">Get My Roofing Quote</h3>
                  <p className="quote-sub">We'll respond within minutes via WhatsApp</p>
                </div>
              </div>

              {/* Swap to real iframe once URL is ready */}
              {JOTFORM_URL ? (
                <iframe
                  className="jotform-frame"
                  src={JOTFORM_URL}
                  title="Get a Roofing Quote"
                  allowTransparency={true}
                  allow="geolocation; microphone; camera"
                  scrolling="yes"
                  frameBorder="0"
                />
              ) : (
                <div className="jotform-placeholder">
                  <div className="jf-fields">
                    {PLACEHOLDER_FIELDS.map(({ label, placeholder, type }) => (
                      <div key={label} className="jf-field">
                        <label className="jf-label">
                          {label} <span className="jf-req">*</span>
                        </label>
                        {type === 'textarea'
                          ? <textarea className="jf-input jf-ta" placeholder={placeholder} disabled />
                          : <input    className="jf-input"       placeholder={placeholder} disabled />
                        }
                      </div>
                    ))}
                    <button className="jf-submit-btn" disabled>
                      <SendIcon /> Send a message
                    </button>
                  </div>
                  <div className="jf-coming-soon">
                    <ClockIcon />
                    <span>Form link will be connected soon</span>
                  </div>
                </div>
              )}

              <p className="quote-note">
                <LockIcon /> Your information is private and secure
              </p>

            </div>
          </div>

        </div>
      </div>
    </section>
  );
}