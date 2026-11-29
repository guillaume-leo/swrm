// slider_core.js — shared by slider.js and slider_panel.js
//
// Model + drawing + mouse maths ONLY.
// Safety rule: nothing in here touches the patcher (no newdefault / connect /
// remove / hidden helper objects). mgraphics is passed in by the caller.

const COLORS = {
  gap: [0.06, 0.06, 0.06, 1],
  bg: [0.1, 0.1, 0.1, 1],
  fill: [0.3, 0.3, 0.3, 1],
  marker: [0.88, 0.88, 0.88, 1],
  text: [0.88, 0.88, 0.88, 1],
  dim: [0.6, 0.6, 0.6, 1],
};

const FONT = "Arial";
const FONT_SIZE = 10;
const PAD = 6;
const FINE = 0.01; // shift + drag: 100x slower

//------------------------------------ MODEL -----------------------------------

class Slider {
  // id: any symbol/number (kept as a string). label "null" = no label.
  constructor(id, min, max, label) {
    this.id = String(id);
    this.min = 0;
    this.max = 1;
    this.label = "null";
    this.value = 0;
    this.setRange(min === undefined ? 0 : min, max === undefined ? 1 : max);
    this.setLabel(label === undefined ? "null" : label);
    this.value = this.origin();
  }

  setRange(min, max) {
    const a = Number(min);
    const b = Number(max);
    this.min = isFinite(a) ? a : 0;
    this.max = isFinite(b) ? b : 1;
    this.value = this.clampValue(this.value);
  }

  setLabel(label) {
    this.label = String(label);
  }

  hasLabel() {
    return this.label !== "null" && this.label !== "";
  }

  // underscores display as spaces (a label is a single Max symbol)
  labelText() {
    return this.label.replace(/_/g, " ");
  }

  // min and max may be given in any order
  clampValue(v) {
    const lo = Math.min(this.min, this.max);
    const hi = Math.max(this.min, this.max);
    return Math.max(lo, Math.min(hi, v));
  }

  // Start / double-click value: 0 if the range contains 0, else min.
  // The bar is drawn from this point (so -1..1 fills from the middle).
  origin() {
    return this.clampValue(0) === 0 ? 0 : this.min;
  }

  // Returns false (and changes nothing) for anything that is not a finite number
  setValue(v) {
    const n = Number(v);
    if (!isFinite(n)) return false;
    this.value = this.clampValue(n);
    return true;
  }

  toNorm(v) {
    const span = this.max - this.min;
    if (span === 0) return 0;
    return Math.max(0, Math.min(1, (v - this.min) / span));
  }

  fromNorm(t) {
    return this.min + Math.max(0, Math.min(1, t)) * (this.max - this.min);
  }

  formatValue(v) {
    const span = Math.abs(this.max - this.min);
    const decimals = span >= 100 ? 1 : span >= 10 ? 2 : 3;
    return v.toFixed(decimals);
  }
}

//------------------------------------ MOUSE -----------------------------------

function valueAtX(s, x, w) {
  return w > 0 ? s.fromNorm(x / w) : s.value;
}

function valueFine(s, x, last_x, w) {
  return w > 0
    ? s.fromNorm(s.toNorm(s.value) + ((x - last_x) / w) * FINE)
    : s.value;
}

//------------------------------------ DRAWING ---------------------------------

function color(mg, c) {
  mg.set_source_rgba(c[0], c[1], c[2], c[3]);
}

function rect(mg, c, x, y, w, h) {
  color(mg, c);
  mg.rectangle(x, y, w, h);
  mg.fill();
}

function paintSlider(mg, s, x, y, w, h) {
  rect(mg, COLORS.bg, x, y, w, h);

  const t = s.toNorm(s.value);
  const t0 = s.toNorm(s.origin());
  const xa = x + Math.min(t, t0) * w;
  const xb = x + Math.max(t, t0) * w;
  rect(mg, COLORS.fill, xa, y, xb - xa, h);

  const mx = Math.max(x, Math.min(x + w - 2, x + t * w - 1));
  rect(mg, COLORS.marker, mx, y, 2, h);

  mg.select_font_face(FONT);
  mg.set_font_size(FONT_SIZE);
  const base = y + h * 0.5 + FONT_SIZE * 0.35;

  if (s.hasLabel()) {
    color(mg, COLORS.dim);
    mg.move_to(x + PAD, base);
    mg.show_text(s.labelText());
  }

  const txt = s.formatValue(s.value);
  color(mg, COLORS.text);
  mg.move_to(x + w - PAD - mg.text_measure(txt)[0], base);
  mg.show_text(txt);
}

function paintBackground(mg, w, h) {
  rect(mg, COLORS.gap, 0, 0, w, h);
}

function paintHint(mg, h, text) {
  mg.select_font_face(FONT);
  mg.set_font_size(FONT_SIZE);
  color(mg, COLORS.dim);
  mg.move_to(PAD, h * 0.5 + FONT_SIZE * 0.35);
  mg.show_text(text);
}

module.exports = {
  Slider: Slider,
  valueAtX: valueAtX,
  valueFine: valueFine,
  paintSlider: paintSlider,
  paintBackground: paintBackground,
  paintHint: paintHint,
};
