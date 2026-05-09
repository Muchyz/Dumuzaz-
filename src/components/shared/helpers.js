export function genRef() {
  return "DMF-" + new Date().getFullYear() + "-" + Math.floor(1000 + Math.random() * 9000);
}

export function kes(n) {
  return "KES " + n.toLocaleString();
}

export function wa(msg) {
  window.open("https://wa.me/254785688760?text=" + encodeURIComponent(msg), "_blank");
}
