// param_core.js : shared core for v8ui widgets (mgraphics)
//
// Usage, at the end of a widget file:
//   var core = require("param_core.js");
//   core.install(def, this);
//
// pattrstorage interpolation: each widget declares an interpolation mode (dict field
// "interp", or the widget default). It is sent directly to the pattrstorage object
// (found by scripting name in the widget's patcher, see STORAGE_NAME) as
//   interp <id> <mode> [arg]
//
// All per-widget state lives inside install() (closure), nothing is stored at
// module level, so two instances can never share state even if the module is cached.

// ---------- constants ----------

var CONFIG_DICT = "params";
var FONT = "Fira Mono Bold";
var FONT_SIZE = 13;

var PAD = 6;
var LABEL_H = 20; // label zone height in "stacked" layout
var TEXT_GAP = 7; // gap label <-> control in "inline" layout
var CORNER_LEN = 10;

var HOVER_DURATION = 150;
var HOVER_FPS = 30;
var REDRAW_MS = 30;

// pattrstorage interpolation (message "interp", see the pattrstorage reference)
var STORAGE_NAME = "pattrstorage"; // scripting name of the pattrstorage, in the widget's patcher
var INTERP_MODES = ["off", "linear", "thresh", "ithresh", "pow", "table"];
// The interp message is sent at these delays (ms) after the config is loaded: the
// pattrstorage may not exist / know the client yet, or may restore a saved preset
// file (autorestore) afterwards. Sending it several times is harmless.
var INTERP_DELAYS = [0, 500, 2000];

var CURSOR_DEFAULT = 1;
var CURSOR_HAND = 4;

// ---------- theme ----------

var theme = {
  bg: [0, 0, 0, 0],
  ink: [0.1, 0.1, 0.1, 1.0], // selected / active
  muted: [0.4, 0.4, 0.4, 1.0], // unselected / inactive
  track: [0.88, 0.88, 0.86, 1],
  white: [1, 1, 1, 1],
  edit: [0, 0, 0, 1],
};

function setCol(c) {
  mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]);
}

function mixCol(a, b, t) {
  return [
    a[0] + (b[0] - a[0]) * t,
    a[1] + (b[1] - a[1]) * t,
    a[2] + (b[2] - a[2]) * t,
    a[3] + (b[3] - a[3]) * t,
  ];
}

// ---------- drawing helpers (font must already be selected by the caller) ----------

function roundedRect(x, y, rw, rh, radius) {
  if (rw <= 0 || rh <= 0) return;

  var r = Math.min(radius, rh / 2, rw / 2);

  mgraphics.rectangle_rounded(x, y, rw, rh, r * 2, r * 2);
}

// Baseline that vertically centers the current font inside rect.
function baselineIn(rect) {
  var fe = mgraphics.font_extents(); // [ascent, descent, height]

  return rect.y + (rect.h - fe[0] - fe[1]) / 2 + fe[0];
}

// Left-aligned text at x, vertically centered in rect.
function drawText(txt, x, rect, color) {
  setCol(color);
  mgraphics.move_to(x, baselineIn(rect));
  mgraphics.show_text(String(txt));
}

// Text centered both ways in rect.
function drawTextCentered(txt, rect, color) {
  txt = String(txt);

  var tw = mgraphics.text_measure(txt)[0];

  drawText(txt, rect.x + (rect.w - tw) / 2, rect, color);
}

// Truncate with "..." only when needed.
function truncate(txt, maxW) {
  txt = String(txt);

  if (mgraphics.text_measure(txt)[0] <= maxW) return txt;

  var ell = "...";
  var ellW = mgraphics.text_measure(ell)[0];

  if (maxW < ellW) return "";

  while (txt.length > 0 && mgraphics.text_measure(txt)[0] + ellW > maxW) {
    txt = txt.substring(0, txt.length - 1);
  }

  return txt + ell;
}

// ---------- normalizers (plain functions, usable as def.normalize) ----------

var norm = {
  bool: function (v) {
    return Number(v) >= 0.5 ? 1 : 0;
  },
  clamp: function (v, min, max) {
    v = Number(v);
    if (isNaN(v)) v = min;
    return Math.max(min, Math.min(max, v));
  },
  int: function (v, min, max) {
    v = Math.round(Number(v));
    if (isNaN(v)) v = min;
    return Math.max(min, Math.min(max, v));
  },
};

function defaultNormalize(v) {
  v = Number(v);
  return isNaN(v) ? 0 : v;
}

// ---------- interpolation spec ----------

// Accepts "linear", "thresh 0.5", ["thresh", 0.5], "table mycurve".
// Returns { args: [mode, arg?] | null, error: string | null }.
function parseInterp(v) {
  if (v === undefined || v === null || v === "") return { args: null, error: null };

  var a = Array.isArray(v) ? v.slice() : String(v).split(/\s+/);

  a = a.filter(function (x) {
    return String(x) !== "";
  });

  if (a.length === 0) return { args: null, error: null };

  var mode = String(a[0]).toLowerCase();

  if (INTERP_MODES.indexOf(mode) === -1) {
    return {
      args: null,
      error: "unknown interp mode '" + a[0] + "' (" + INTERP_MODES.join(", ") + ")",
    };
  }

  var out = [mode];

  for (var i = 1; i < a.length && i < 3; i++) {
    var n = Number(a[i]);

    out.push(isNaN(n) ? String(a[i]) : n);
  }

  return { args: out, error: null };
}

// ---------- install ----------

function install(def, host) {
  if (!def || typeof def.drawControl !== "function") {
    error("core: def.drawControl is required\n");
    return null;
  }

  var name = def.name || "widget";
  var layoutMode = def.layout === "inline" ? "inline" : "stacked";

  if (layoutMode === "inline" && typeof def.controlWidth !== "function") {
    error(name + ": layout 'inline' requires def.controlWidth\n");
    return null;
  }

  var G = globalThis;

  function callHost(fnName) {
    var args = Array.prototype.slice.call(arguments, 1);
    var f = host && host[fnName];

    if (typeof f !== "function") f = G[fnName];

    if (typeof f === "function") {
      try {
        return f.apply(host, args);
      } catch (e) {}
    }
  }

  // ---------- state ----------

  var ID = jsarguments.length > 1 ? String(jsarguments[1]) : null;

  var cfg = null;
  var configured = false;

  var value = 0;
  var hasValue = false;

  // Value received before the config was loaded (pattr / set / int): applied when
  // the config arrives, because normalize may depend on it (items, min, max...).
  var pendingValue = null;
  var pendingSend = false;

  var hoverAnim = 0;
  var hoverTarget = 0;
  var hoverTimer = null;
  var hovered = false;

  var w = 100;
  var h = 40;
  var rect = { x: PAD, y: 0, w: 100 - PAD * 2, h: 40 };
  var labelRect = null;

  // ---------- redraw (throttled) ----------

  var redrawPending = false;

  function requestRedraw() {
    if (redrawPending) return;

    redrawPending = true;

    setTimeout(function () {
      redrawPending = false;
      mgraphics.redraw();
    }, REDRAW_MS);
  }

  // ---------- hover animation ----------

  function setHover(state) {
    var target = state ? 1 : 0;

    if (hoverTarget === target) return;

    hoverTarget = target;
    animateHover();
  }

  function animateHover() {
    if (hoverTimer !== null) {
      clearTimeout(hoverTimer);
      hoverTimer = null;
    }

    var start = hoverAnim;
    var target = hoverTarget;
    var startTime = new Date().getTime();

    function step() {
      var elapsed = new Date().getTime() - startTime;
      var t = Math.min(1, elapsed / HOVER_DURATION);
      var ease = 1 - Math.pow(1 - t, 3); // ease out cubic

      hoverAnim = start + (target - start) * ease;
      requestRedraw();

      if (t < 1) {
        hoverTimer = setTimeout(step, 1000 / HOVER_FPS);
      } else {
        hoverAnim = target;
        hoverTimer = null;
        requestRedraw();
      }
    }

    step();
  }

  // ---------- config ----------

  function isTrue(v) {
    return v === 1 || v === true || v === "1";
  }

  // Cascade: core defaults < widget defaults < dict entry.
  function buildConfig(entry) {
    var c = { send: null, invisible: 0 };
    var k;

    if (def.defaults) {
      for (k in def.defaults) c[k] = def.defaults[k];
    }

    if (entry) {
      for (k in entry) {
        if (entry[k] !== undefined) c[k] = entry[k];
      }
    }

    c.id = ID;

    // "absent" -> id, "" -> no label
    c.label = c.label !== undefined ? String(c.label) : ID !== null ? ID : name;

    c.invisible = isTrue(c.invisible) ? 1 : 0;

    // send: [receiver, arg1, ...] ; a lone string is accepted
    if (typeof c.send === "string") c.send = [c.send];
    if (!Array.isArray(c.send) || c.send.length === 0) c.send = null;

    if (def.fixConfig) def.fixConfig(c);

    if (c.default === undefined) c.default = 0;

    // pattrstorage interpolation: dict > widget default > none (pattrstorage default)
    var ip = parseInterp(c.interp);

    if (ip.error) error(name + ": " + ip.error + "\n");

    c.interp = ip.args;

    return c;
  }

  function normalize(v) {
    return def.normalize ? def.normalize(v, cfg) : defaultNormalize(v);
  }

  var varnameSet = false;

  // Scripting name = id, or empty when invisible (so pattr/pattrstorage skip it).
  function ensureVarname() {
    if (varnameSet || ID === null || !configured) return;

    try {
      host.box.varname = cfg.invisible ? "" : ID;
      varnameSet = true;
    } catch (e) {
      // object not ready yet, retried on next paint
    }
  }

  // Tells the pattrstorage how to interpolate this parameter. Invisible widgets
  // (empty varname) are not pattr clients, so there is nothing to configure.
  // strict: report a missing pattrstorage (only for the explicit "interp" message,
  // at load time it may simply not exist yet).
  function sendInterp(strict) {
    if (!configured || ID === null || !cfg.interp || cfg.invisible) return;

    var storage = null;

    try {
      storage = host.patcher.getnamed(STORAGE_NAME);
    } catch (e) {}

    if (!storage) {
      if (strict === true) {
        error(name + ": pattrstorage '" + STORAGE_NAME + "' not found in this patcher\n");
      }
      return;
    }

    storage.message.apply(storage, ["interp", ID].concat(cfg.interp));
  }

  function applyConfig(entry) {
    cfg = buildConfig(entry);

    if (pendingValue !== null) {
      value = pendingValue;
    } else if (!hasValue) {
      value = cfg.default;
    }

    value = normalize(value);
    hasValue = true;
    configured = true;

    varnameSet = false;
    ensureVarname();

    if (cfg.interp) {
      INTERP_DELAYS.forEach(function (ms) {
        if (ms <= 0) sendInterp();
        else setTimeout(sendInterp, ms);
      });
    }

    if (def.onValue) def.onValue(value, "config");

    var flush = pendingSend;
    pendingValue = null;
    pendingSend = false;

    requestRedraw();

    if (flush) sendOut();
  }

  // The dict can be filled after the object is created, so nothing is reported at
  // startup: loading is deferred (loadbang) with a silent retry on paint.
  // Returns true once the config has been found and applied.
  function tryLoadConfig() {
    if (ID === null) {
      applyConfig(null);
      return true;
    }

    var entry = null;

    try {
      var s = new Dict(CONFIG_DICT).stringify();

      if (s) {
        var list = JSON.parse(s).data || [];

        for (var i = 0; i < list.length; i++) {
          if (String(list[i].id) === ID) {
            entry = list[i];
            break;
          }
        }
      }
    } catch (e) {
      // dict not ready yet
    }

    if (entry === null) return false;

    applyConfig(entry);
    return true;
  }

  function loadConfig(strict) {
    configured = false;

    if (tryLoadConfig()) return;

    if (strict) {
      error(name + ": id '" + ID + "' not found in dict '" + CONFIG_DICT + "'\n");
    }
  }

  // ---------- output ----------

  function sendOut() {
    outlet(0, value);

    var s = cfg && cfg.send;

    if (s) {
      // flat list: receiver, extra args..., value
      var args = [s[0]].concat(s.slice(1), [value]);
      messnamed.apply(null, args);
    }
  }

  // ---------- value ----------

  // o.output / o.notify / o.onlyIfChanged / o.external / o.source
  function applyValue(v, o) {
    var next = normalize(v);

    if (o.onlyIfChanged && next === value) return;

    value = next;
    hasValue = true;

    if (o.external && def.onValue) def.onValue(value, o.source);
    if (o.output) sendOut();
    if (o.notify) callHost("notifyclients");

    requestRedraw();
  }

  // Value coming from outside (patch / pattr). Before the config is loaded it is
  // kept raw and applied once the items / min / max... are known.
  function external(v, source, output, notify) {
    if (!configured) {
      pendingValue = Number(v);
      if (output) pendingSend = true;
      return;
    }

    applyValue(v, {
      external: true,
      source: source,
      output: output,
      notify: notify,
    });
  }

  // ---------- context handed to the widget hooks ----------

  var ctx = {
    get value() {
      return value;
    },
    get cfg() {
      return cfg;
    },
    get hover() {
      return hoverAnim;
    },
    get hovered() {
      return hovered;
    },
    get rect() {
      return rect;
    },
    get w() {
      return w;
    },
    get h() {
      return h;
    },
    // user change: normalize, output (only if changed), notify pattr, redraw
    set: function (v) {
      applyValue(v, { output: true, notify: true, onlyIfChanged: true });
    },
    // normalize + redraw, no output
    setSilent: function (v) {
      applyValue(v, {});
    },
    redraw: requestRedraw,
    col: function (n) {
      return theme[n];
    },
  };

  // ---------- layout ----------

  function layout() {
    var g = mgraphics;
    var hasLabel = cfg.label !== "";

    labelRect = null;

    if (layoutMode === "inline") {
      if (hasLabel) {
        var avail = Math.max(1, w - PAD * 2);
        var cw = Math.min(def.controlWidth(g, cfg, ctx), avail);

        rect = { x: w - PAD - cw, y: 0, w: cw, h: h };
        labelRect = {
          x: PAD,
          y: 0,
          w: Math.max(0, rect.x - TEXT_GAP - PAD),
          h: h,
        };
      } else {
        rect = { x: PAD, y: 0, w: Math.max(1, w - PAD * 2), h: h };
      }
    } else {
      var areaY = hasLabel ? LABEL_H : 0;
      var areaH = Math.max(1, h - areaY);
      var ch = def.controlHeight
        ? Math.min(def.controlHeight(h, cfg), areaH)
        : areaH;

      rect = {
        x: PAD,
        y: areaY + (areaH - ch) / 2,
        w: Math.max(1, w - PAD * 2),
        h: Math.max(1, ch),
      };

      if (hasLabel) {
        labelRect = { x: PAD, y: 0, w: Math.max(0, w - PAD * 2), h: LABEL_H };
      }
    }
  }

  // ---------- drawing ----------

  function drawCorners() {
    var a = hoverAnim;

    if (a <= 0.001) return;

    var L = CORNER_LEN * a;

    mgraphics.set_line_width(1);
    setCol([theme.ink[0], theme.ink[1], theme.ink[2], theme.ink[3] * a]);

    mgraphics.move_to(0.5, L);
    mgraphics.line_to(0.5, 0.5);
    mgraphics.line_to(L, 0.5);

    mgraphics.move_to(w - L, 0.5);
    mgraphics.line_to(w - 0.5, 0.5);
    mgraphics.line_to(w - 0.5, L);

    mgraphics.move_to(w - 0.5, h - L);
    mgraphics.line_to(w - 0.5, h - 0.5);
    mgraphics.line_to(w - L, h - 0.5);

    mgraphics.move_to(L, h - 0.5);
    mgraphics.line_to(0.5, h - 0.5);
    mgraphics.line_to(0.5, h - L);

    mgraphics.stroke();
  }

  function paint() {
    if (!configured) tryLoadConfig();
    ensureVarname();

    w = mgraphics.size[0];
    h = mgraphics.size[1];

    // background
    setCol(theme.bg);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();

    drawCorners();

    mgraphics.select_font_face(FONT);
    mgraphics.set_font_size(FONT_SIZE);

    layout();

    // label
    if (labelRect) {
      var txt = truncate(cfg.label, labelRect.w);

      if (txt !== "") {
        drawText(txt, labelRect.x, labelRect, mixCol(theme.muted, theme.ink, hoverAnim));
      }
    }

    // control
    def.drawControl(mgraphics, rect, ctx);
  }

  // ---------- mouse / focus ----------

  function eventMods(a, i) {
    return {
      button: a[i],
      mod1: a[i + 1],
      shift: a[i + 2],
      caps: a[i + 3],
      opt: a[i + 4],
      ctrl: a[i + 5],
    };
  }

  function onidle(x, y) {
    hovered = true;
    setHover(true);

    if (def.onMove) def.onMove(x, y, ctx);

    var hit = def.hitTest ? def.hitTest(x, y, ctx) : true;

    callHost("setcursor", hit ? CURSOR_HAND : CURSOR_DEFAULT);
  }

  function onidleout() {
    hovered = false;
    setHover(false);
    callHost("setcursor", CURSOR_DEFAULT);

    if (def.onLeave) def.onLeave(ctx);
  }

  function onfocus() {
    hovered = true;
    setHover(true);
  }

  function onblur() {
    if (def.onBlur) def.onBlur(ctx);

    hovered = false;
    setHover(false);
  }

  function onresize(width, height) {
    w = width;
    h = height;

    if (def.onResize) def.onResize(width, height, ctx);

    requestRedraw();
  }

  // ---------- messages ----------

  function loadbang() {
    setTimeout(function () {
      loadConfig();
    }, 0);
  }

  function reload() {
    varnameSet = false;
    loadConfig(true);
  }

  // ---------- registration on the global scope (what Max looks for) ----------

  G.paint = paint;
  G.loadbang = loadbang;
  G.reload = reload;
  G.interp = function () {
    sendInterp(true); // re-send the interpolation mode to the pattrstorage
  };

  G.msg_int = function (v) {
    external(v, "msg", true, true);
  };
  G.msg_float = G.msg_int;

  G.set = function (v) {
    external(v, "set", false, false);
  };

  G.bang = function () {
    if (configured) sendOut();
  };

  G.getvalueof = function () {
    return value;
  };

  G.setvalueof = function (v) {
    external(v, "pattr", true, false);
  };

  G.onidle = onidle;
  G.onidleout = onidleout;
  G.onfocus = onfocus;
  G.onblur = onblur;
  G.onresize = onresize;

  // Interaction handlers are installed only when the widget declares them, so Max
  // does not capture wheel / keyboard events for widgets that do not use them.
  if (def.onClick) {
    G.onclick = function (x, y) {
      def.onClick(x, y, ctx, eventMods(arguments, 2));
    };
  }

  // Max already sends onclick for each click of a double-click, so ondblclick is
  // ignored unless the widget explicitly declares onDblClick.
  if (def.onDblClick) {
    G.ondblclick = function (x, y) {
      def.onDblClick(x, y, ctx, eventMods(arguments, 2));
    };
  }

  if (def.onDrag) {
    G.ondrag = function (x, y) {
      def.onDrag(x, y, ctx, eventMods(arguments, 2));
    };
  }

  if (def.onWheel) {
    G.onwheel = function (x, y, scrollx, scrolly) {
      var e = eventMods(arguments, 3);

      e.dx = scrollx;
      e.dy = scrolly;
      e.mod1 = arguments[4];
      e.shift = arguments[5];

      def.onWheel(x, y, ctx, e);
    };
  }

  if (def.onKey) {
    G.onkeydown = function (keycode, textcharacter) {
      return def.onKey(keycode, textcharacter, ctx) || 0;
    };
  }

  // Object created by hand without id: nothing to wait for.
  if (ID === null) tryLoadConfig();
  else cfg = buildConfig(null);

  return ctx;
}

module.exports = {
  install: install,
  PAD: PAD, // shared horizontal padding, so widgets align with the label
  norm: norm,
  theme: theme,
  draw: {
    setCol: setCol,
    mixCol: mixCol,
    roundedRect: roundedRect,
    text: drawText,
    textCentered: drawTextCentered,
    baselineIn: baselineIn,
    truncate: truncate,
  },
};
