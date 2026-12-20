// Slider for v8ui (mgraphics), built on param_core.js
// Usage : [v8ui @filename param_slider.js @arguments n_cohorts]
//
// Dict fields (all optional): min (0), max (1), is_int (0), interp ("linear")
// Only manipulating the slider itself is clamped to [min, max]; the value zone
// (drag / wheel), typed numbers and external messages are not.
// + common fields: label, send, default (= min), invisible

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

var core = require("param_core.js");

// ---------- settings ----------

var VALUE_W = 80;
var PAD = core.PAD;
var FINE = 0.01;
var WHEEL_STEP = -0.01;
var WHEEL_FINE = 0.1;
var TRACK_H = 5;
var TRACK_RADIUS = 5;
var MAX_DECIMALS = 6;

var INERTIA = true;
var INERTIA_DECAY = 0.85;
var TICK_MS = 16;

// ---------- widget state ----------

// Internal floating-point value: keeps precision during drag, wheel and inertia,
// while ctx.value is the normalized (rounded in int mode) public value.
var rawValue = 0;

var mode = null; // "slider" | "value" | null
var lastX = 0;
var lastY = 0;

var editing = false;
var buf = "";

var vel = 0;
var velBounded = true;
var tickTimer = null;

var ctxRef = null; // set on first hook call

// ---------- helpers ----------

function isTrue(v) {
  return v === 1 || v === true || v === "1";
}

function clampValue(v, cfg) {
  return Math.max(cfg.min, Math.min(cfg.max, v));
}

function trackRect(r) {
  return {
    x: r.x,
    y: r.y + r.h / 2 - TRACK_H / 2,
    w: Math.max(1, r.w - VALUE_W - PAD),
    h: TRACK_H,
  };
}

function inValueZone(x, ctx) {
  return x >= ctx.rect.x + ctx.rect.w - VALUE_W;
}

function fmt(v, cfg) {
  if (cfg.is_int) return String(Math.round(v));

  var t = v.toFixed(MAX_DECIMALS);

  if (t.indexOf(".") !== -1) t = t.replace(/0+$/, "").replace(/\.$/, "");

  return t === "-0" ? "0" : t;
}

// Change from the user: keeps rawValue, then normalizes / outputs through the core.
// bounded: clamp to [min, max] (slider manipulation only).
function userSet(v, ctx, bounded) {
  rawValue = bounded ? clampValue(v, ctx.cfg) : v;
  ctx.set(rawValue);
}

// ---------- inertia ----------

function stopInertia() {
  vel = 0;

  if (tickTimer !== null) {
    clearTimeout(tickTimer);
    tickTimer = null;
  }
}

function applyDelta(dv, bounded, ctx) {
  var v = rawValue + dv;

  if (bounded) {
    var c = clampValue(v, ctx.cfg);

    if (c !== v) vel = 0;

    v = c;
  }

  userSet(v, ctx, bounded);
}

function tick() {
  tickTimer = null;

  var ctx = ctxRef;

  if (!ctx || !ctx.hovered || editing) {
    vel = 0;
    return;
  }

  var step = vel * (1 - INERTIA_DECAY);

  vel -= step;

  applyDelta(step, velBounded, ctx);

  if (Math.abs(vel) > Math.abs(ctx.cfg.max - ctx.cfg.min) * 1e-6) {
    tickTimer = setTimeout(tick, TICK_MS);
  } else {
    vel = 0;
  }
}

// ---------- keyboard edit ----------

function commitEdit(ctx) {
  var v = parseFloat(buf);

  editing = false;
  buf = "";

  if (!isNaN(v)) userSet(v, ctx, false);
  else ctx.redraw();
}

function cancelEdit(ctx) {
  editing = false;
  buf = "";
  ctx.redraw();
}

// ---------- widget ----------

core.install(
  {
    name: "slider",
    layout: "stacked",
    defaults: { min: 0, max: 1, is_int: 0, interp: "linear" },

    fixConfig: function (c) {
      c.min = Number(c.min);
      if (isNaN(c.min)) c.min = 0;

      c.max = Number(c.max);
      if (isNaN(c.max)) c.max = 1;

      // protects against a zero or negative range
      if (!(c.max > c.min)) c.max = c.min + 1;

      c.is_int = isTrue(c.is_int) ? 1 : 0;

      if (c.default === undefined) c.default = c.min;
    },

    normalize: function (v, cfg) {
      v = Number(v);

      if (isNaN(v)) v = cfg.min;
      if (cfg.is_int) v = Math.round(v);

      return v;
    },

    // Value coming from outside (patch, pattr, config): resync the raw value.
    onValue: function (v) {
      rawValue = v;
    },

    drawControl: function (g, r, ctx) {
      ctxRef = ctx;

      var cfg = ctx.cfg;
      var a = ctx.hover;
      var t = trackRect(r);
      var norm = Math.max(0, Math.min(1, (ctx.value - cfg.min) / (cfg.max - cfg.min)));

      // track
      core.draw.setCol(ctx.col("track"));
      core.draw.roundedRect(t.x, t.y, t.w, t.h, TRACK_RADIUS);
      g.fill();

      // fill
      core.draw.setCol(core.draw.mixCol(ctx.col("muted"), ctx.col("ink"), a));
      core.draw.roundedRect(t.x, t.y, t.w * norm, t.h, TRACK_RADIUS);
      g.fill();

      // value
      var txt = editing ? buf + "_" : fmt(ctx.value, cfg);
      var color = editing
        ? ctx.col("edit")
        : core.draw.mixCol(ctx.col("muted"), ctx.col("ink"), a);

      core.draw.text(txt, r.x + r.w - VALUE_W, r, color);
    },

    // ---------- interactions ----------

    onClick: function (x, y, ctx) {
      ctxRef = ctx;
      stopInertia();

      if (editing && !inValueZone(x, ctx)) commitEdit(ctx);

      lastX = x;
      lastY = y;

      mode = inValueZone(x, ctx) ? "value" : "slider";

      ctx.redraw();
    },

    onDrag: function (x, y, ctx, e) {
      if (!e.button) {
        mode = null;
        return;
      }

      var dx = x - lastX;
      var dy = y - lastY;

      lastX = x;
      lastY = y;

      if (editing) return;

      var cfg = ctx.cfg;
      var range = cfg.max - cfg.min;
      var k = e.shift ? FINE : 1;

      if (mode === "slider") {
        // relative, bounded
        var t = trackRect(ctx.rect);

        userSet(rawValue + (dx / t.w) * range * k, ctx, true);
      } else if (mode === "value") {
        // relative and UNBOUNDED
        userSet(rawValue + (-dy / 200) * range * k, ctx, false);
      }
    },

    onWheel: function (x, y, ctx, e) {
      ctxRef = ctx;

      if (!ctx.hovered || editing) return;

      var d = e.dy !== 0 ? e.dy : e.dx;

      if (!d) return;

      var k = e.shift ? WHEEL_FINE : 1;
      var dv = d * WHEEL_STEP * (ctx.cfg.max - ctx.cfg.min) * k;
      var bounded = !inValueZone(x, ctx);

      if (!INERTIA) {
        applyDelta(dv, bounded, ctx);
        return;
      }

      velBounded = bounded;
      vel += dv;

      if (tickTimer === null) tickTimer = setTimeout(tick, TICK_MS);
    },

    onLeave: function () {
      mode = null;
      stopInertia();
    },

    onBlur: function (ctx) {
      stopInertia();

      if (editing) commitEdit(ctx);

      mode = null;
    },

    onKey: function (keycode, textcharacter, ctx) {
      ctxRef = ctx;

      if (!ctx.hovered) return 0;

      var c = textcharacter > 0 ? String.fromCharCode(textcharacter) : "";
      var isNumChar = c !== "" && "0123456789.-".indexOf(c) !== -1;

      if (!editing) {
        // typing a numeric character starts the edit
        if (isNumChar) {
          editing = true;
          buf = c;
          ctx.redraw();
          return 1;
        }

        return 0;
      }

      if (keycode === 13 || textcharacter === 13 || textcharacter === 10) {
        commitEdit(ctx);
        return 1;
      }

      if (keycode === 27 || textcharacter === 27) {
        cancelEdit(ctx);
        return 1;
      }

      if (keycode === 8 || textcharacter === 8 || textcharacter === 127) {
        buf = buf.slice(0, -1);

        if (buf === "") editing = false;

        ctx.redraw();
        return 1;
      }

      if (isNumChar) {
        buf += c;
        ctx.redraw();
      }

      return 1;
    },
  },
  this,
);
