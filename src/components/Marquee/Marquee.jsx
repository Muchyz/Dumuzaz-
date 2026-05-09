import './Marquee.css';
import { MARQUEE_TEXT } from '../shared/constants';

export default function Marquee() {
  return (
    <div className="marquee-strip">
      <div className="marquee-inner">
        <span className="marquee-txt">{MARQUEE_TEXT}{MARQUEE_TEXT}</span>
      </div>
    </div>
  );
}
