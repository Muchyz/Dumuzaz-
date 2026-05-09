import { useState, useEffect, useRef, useCallback, useMemo } from 'react';
import './styles/globals.css';

import Navbar from './components/Navbar/Navbar';
import Hero from './components/Hero/Hero';
import Marquee from './components/Marquee/Marquee';
import Products from './components/Products/Products';
import HowToOrder from './components/HowToOrder/HowToOrder';
import Pricing from './components/Pricing/Pricing';
import Mpesa from './components/Mpesa/Mpesa';
import WhyUs from './components/WhyUs/WhyUs';
import Testimonials from './components/Testimonials/Testimonials';
import FAQ from './components/FAQ/FAQ';
import Contact from './components/Contact/Contact';
import Footer from './components/Footer/Footer';
import CartDrawer from './components/CartDrawer/CartDrawer';
import MpesaModal from './components/MpesaModal/MpesaModal';
import Toast from './components/Toast/Toast';

import { WA_SVG } from './components/shared/constants';
import { genRef, kes, wa } from './components/shared/helpers';

export default function App() {
  const [cart, setCart] = useState([]);
  const [cartOpen, setCartOpen] = useState(false);
  const [badgePulse, setBadgePulse] = useState(false);
  const [toasts, setToasts] = useState([]);
  const [scrollPct, setScrollPct] = useState(0);
  const [floatVis, setFloatVis] = useState(false);
  const [menuOpen, setMenuOpen] = useState(false);
  const [cursor, setCursor] = useState({ x: -100, y: -100 });
  const [ring, setRing] = useState({ x: -100, y: -100 });
  const [statsVis, setStatsVis] = useState(false);
  const [ctrs, setCtrs] = useState({ y: 0, p: 0, pr: 0, r: 0 });
  const [ctrsDone, setCtrsDone] = useState(false);
  const [mpesaOpen, setMpesaOpen] = useState(false);
  const statsRef = useRef(null);
  const ringRef = useRef({ x: -100, y: -100 });
  const rafRef = useRef(null);
  const orderRef = useMemo(() => genRef(), []);

  // Cursor
  useEffect(() => {
    const mv = (e) => {
      setCursor({ x: e.clientX, y: e.clientY });
      const anim = () => {
        ringRef.current.x += (e.clientX - ringRef.current.x) * 0.14;
        ringRef.current.y += (e.clientY - ringRef.current.y) * 0.14;
        setRing({ x: ringRef.current.x, y: ringRef.current.y });
      };
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
      rafRef.current = requestAnimationFrame(anim);
    };
    window.addEventListener('mousemove', mv);
    return () => window.removeEventListener('mousemove', mv);
  }, []);

  // Scroll
  useEffect(() => {
    const onScroll = () => {
      const st = window.scrollY;
      const dh = document.documentElement.scrollHeight - window.innerHeight;
      setScrollPct((st / dh) * 100);
      setFloatVis(st > 400);
    };
    window.addEventListener('scroll', onScroll);
    return () => window.removeEventListener('scroll', onScroll);
  }, []);

  // Counters
  useEffect(() => {
    const obs = new IntersectionObserver(([e]) => {
      if (e.isIntersecting && !ctrsDone) {
        setCtrsDone(true); setStatsVis(true);
        const tgt = { y: 60, p: 500, pr: 6, r: 5 };
        const dur = 1800; const start = performance.now();
        const tick = (now) => {
          const prog = Math.min((now - start) / dur, 1);
          const ease = 1 - Math.pow(1 - prog, 3);
          setCtrs({ y: Math.floor(ease * tgt.y), p: Math.floor(ease * tgt.p), pr: Math.floor(ease * tgt.pr), r: Math.min(5, parseFloat((ease * 5).toFixed(1))) });
          if (prog < 1) requestAnimationFrame(tick);
        };
        requestAnimationFrame(tick);
      }
    }, { threshold: 0.3 });
    if (statsRef.current) obs.observe(statsRef.current);
    return () => obs.disconnect();
  }, [ctrsDone]);

  // Reveal
  useEffect(() => {
    const obs = new IntersectionObserver((entries) => entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('vis'); }), { threshold: 0.1 });
    document.querySelectorAll('.reveal').forEach(el => obs.observe(el));
    return () => obs.disconnect();
  }, []);

  const toast = useCallback((msg) => {
    const id = Date.now();
    setToasts(t => [...t, { id, msg }]);
    setTimeout(() => setToasts(t => t.filter(x => x.id !== id)), 3100);
  }, []);

  const addToCart = useCallback((p, gauge, qty = 1) => {
    const price = gauge === 'G30' ? p.g30 : p.g28;
    setCart(prev => {
      const ex = prev.find(i => i.id === p.id && i.gauge === gauge);
      if (ex) return prev.map(i => i.id === p.id && i.gauge === gauge ? { ...i, quantity: i.quantity + qty } : i);
      return [...prev, { id: p.id, name: p.name, gauge, pricePerSheet: price, quantity: qty }];
    });
    setBadgePulse(true); setTimeout(() => setBadgePulse(false), 500);
    toast(`✅ ${p.name} (${gauge}) added to cart`);
  }, [toast]);

  const removeFromCart = (id, gauge) => setCart(p => p.filter(i => !(i.id === id && i.gauge === gauge)));
  const updateQty = (id, gauge, d) => setCart(p => p.map(i => i.id === id && i.gauge === gauge ? { ...i, quantity: Math.max(1, i.quantity + d) } : i));

  const total = useMemo(() => cart.reduce((s, i) => s + i.pricePerSheet * i.quantity, 0), [cart]);
  const count = useMemo(() => cart.reduce((s, i) => s + i.quantity, 0), [cart]);

  const scrollTo = (id) => { document.getElementById(id)?.scrollIntoView({ behavior: 'smooth' }); setMenuOpen(false); };

  const orderMsg = (dloc) => {
    let m = `Hi Dumuzaz Mabati Factory 👋\n\nNEW ORDER\n\n`;
    cart.forEach(i => { m += `▪ ${i.name} (${i.gauge}) × ${i.quantity} sheets — ${kes(i.pricePerSheet * i.quantity)}\n`; });
    m += `\n💰 Total: ${kes(total)}\n`;
    if (dloc) m += `📍 Delivery: ${dloc}\n`;
    m += `\nPaying via M-Pesa Paybill 247247\nAccount 0040179069768\n\nPlease confirm! 🙏`;
    return m;
  };

  return (
    <>
      <div className="cur-dot" style={{ left: cursor.x, top: cursor.y }} />
      <div className="cur-ring" style={{ left: ring.x, top: ring.y }} />
      <div className="scroll-bar" style={{ width: `${scrollPct}%` }} />

      <Navbar
        count={count} badgePulse={badgePulse}
        onCartOpen={() => setCartOpen(true)}
        onScrollTo={scrollTo}
        menuOpen={menuOpen} setMenuOpen={setMenuOpen}
      />

      <Hero onScrollTo={scrollTo} statsVis={statsVis} ctrs={ctrs} statsRef={statsRef} />
      <Marquee />
      <Products onAddToCart={addToCart} />
      <HowToOrder />
      <Pricing onAddToCart={addToCart} />
      <Mpesa onScrollTo={scrollTo} />
      <WhyUs />
      <Testimonials />
      <FAQ />
      <Contact />
      <Footer onScrollTo={scrollTo} onAddToCart={addToCart} />

      <CartDrawer
        cart={cart} open={cartOpen} onClose={() => setCartOpen(false)}
        onRemove={removeFromCart} onUpdateQty={updateQty}
        total={total} count={count}
        onPayMpesa={() => setMpesaOpen(true)}
        onPayWa={(dloc) => wa(orderMsg(dloc))}
      />

      <MpesaModal
        open={mpesaOpen} onClose={() => setMpesaOpen(false)}
        cart={cart} total={total} orderRef={orderRef}
        onFinish={() => setCart([])}
        onToast={toast}
      />

      <button className={`float-wa${floatVis ? ' vis' : ''}`} onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI'd like to order roofing materials.\n📍 My location: [Enter area]\n\nThank you!")}>
        {WA_SVG}
      </button>

      <div className="mob-bar">
        <button className="mob-btn" onClick={() => setCartOpen(true)}>
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
            <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/>
          </svg>
          Cart {count > 0 && `(${count})`}
        </button>
        <button className="mob-btn wa" onClick={() => wa("Hi Dumuzaz Mabati Factory 👋\n\nI'd like to place an order.")}>
          {WA_SVG} WhatsApp
        </button>
        <button className="mob-btn" onClick={() => window.open('tel:0785688760')}>
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
            <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.85 12 19.79 19.79 0 0 1 1.8 3.38a2 2 0 0 1 1.99-2.18h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L8.09 9a16 16 0 0 0 6.91 6.91l.94-.94a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z"/>
          </svg>
          Call Now
        </button>
      </div>

      <Toast toasts={toasts} />
    </>
  );
}
