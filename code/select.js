// Segmented control for v8ui (mgraphics)
// Usage : [v8ui @filename select.js @arguments boundary_mode]

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

// ---------- settings ----------

var CONFIG_DICT = "params";
var FONT = "Fira Mono Bold";
var FONT_SIZE = 13;

var PAD = 6;
var LABEL_H = 20;

var CONTROL_X = PAD;
var CONTROL_Y_RATIO = 0.53;
var CONTROL_H_RATIO = 0.36;

var CORNER_RADIUS = 5;

// ---------- animation settings ----------

var HOVER_DURATION = 150;
var HOVER_FPS = 30;

var hoverAnim = 0;
var hoverTarget = 0;
var hoverTimer = null;

// ---------- palette ----------

var unselectedColor = [0.4, 0.4, 0.4, 1.0];
var selectedColor = [0.1, 0.1, 0.1, 1.0];

var COL = {
  bg: [0, 0, 0, 0],
  corner: selectedColor,
  label: unselectedColor,
  labelSel: selectedColor,
  track: [0.88, 0.88, 0.86, 1],
  segment: [0.88, 0.88, 0.86, 1],
  selected: selectedColor,
  text: unselectedColor,
  textSel: [1, 1, 1, 1],
};

function setCol(c) {
  mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]);
}

// ---------- color interpolation ----------

function mixCol(a, b, t) {
  return [
    a[0] + (b[0] - a[0]) * t,
    a[1] + (b[1] - a[1]) * t,
    a[2] + (b[2] - a[2]) * t,
    a[3] + (b[3] - a[3]) * t,
  ];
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

    // Ease out cubic
    var ease = 1 - Math.pow(1 - t, 3);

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

// ---------- state ----------

var ID = jsarguments.length > 1 ? String(jsarguments[1]) : null;

var label = ID || "select";
var items = [];
var sendTo = null;

var value = 0;
var hasValue = false;

// Value received (pattr / set) before the config was loaded: the items are not
// known yet, so it cannot be normalized. It is applied as soon as the config is loaded.
var pendingValue = null;
var pendingSend = false;

var selected = false;
var lastX = 0;
var lastY = 0;

var w = 100;
var h = 40;

// ---------- throttled redraw ----------

var REDRAW_MS = 30;
var redrawPending = false;

function requestRedraw() {
  if (redrawPending) return;

  redrawPending = true;

  setTimeout(function () {
    redrawPending = false;
    mgraphics.redraw();
  }, REDRAW_MS);
}

// ---------- value ----------

function normalizeValue(v) {
  var n = Math.round(Number(v));

  if (isNaN(n)) n = 0;

  if (items.length > 0) {
    n = Math.max(0, Math.min(items.length - 1, n));
  } else {
    n = 0;
  }

  return n;
}

// ---------- output ----------

function sendOut() {
  outlet(0, "int", value);

  if (sendTo && sendTo.length >= 2) {
    messnamed(sendTo[0], sendTo[1], value);
  } else if (sendTo && sendTo.length === 1) {
    messnamed(sendTo[0], value);
  }
}

// ---------- config ----------
// The dict can be filled after this object is created (load order is not guaranteed),
// so nothing is reported at startup. Loading is done in a deferred loadbang, with a
// silent fallback on paint while unconfigured (e.g. object created by hand, where
// loadbang never fires). The patch can also send "reload" once the dict is ready;
// only that explicit call reports an error, because the dict must exist then.

var configured = false;

// Returns true once the config for ID has been found and applied.
function tryLoadConfig() {
  if (!ID) {
    configured = true;
    return true;
  }

  try {
    var s = new Dict(CONFIG_DICT).stringify();
    if (!s) return false;

    var list = JSON.parse(s).data || [];

    for (var i = 0; i < list.length; i++) {
      if (list[i].id === ID) {
        var c = list[i];

        label = c.label !== undefined ? c.label : ID;
        items = c.items || [];
        sendTo = c.send || null;

        if (pendingValue !== null) {
          value = pendingValue;
        } else if (!hasValue) {
          value = c.default !== undefined ? c.default : 0;
        }

        value = normalizeValue(value);
        hasValue = true;
        configured = true;

        var flush = pendingSend;
        pendingValue = null;
        pendingSend = false;

        requestRedraw();

        if (flush) sendOut();

        return true;
      }
    }
  } catch (e) {
    // dict not ready yet
  }

  return false;
}

function loadConfig(strict) {
  configured = false;

  if (tryLoadConfig()) return;

  if (strict) {
    error("select: id '" + ID + "' not found in dict '" + CONFIG_DICT + "'\n");
  }
}

// ---------- scripting name ----------

var varnameSet = false;

function ensureVarname() {
  if (varnameSet || !ID) return;

  try {
    if (this.box.varname !== ID) {
      this.box.varname = ID;
    }

    varnameSet = true;
  } catch (e) {}
}

// ---------- initialization ----------
// Initialization happens in loadbang, deferred like [loadbang] -> [deferlow]:
// the config is read once the current load pass is over, so the other objects
// of the patch have had time to fill the dict.

var DEFER_MS = 0;

function loadbang() {
  ensureVarname();

  setTimeout(function () {
    loadConfig();
  }, DEFER_MS);
}

function reload() {
  varnameSet = false;
  ensureVarname();
  loadConfig(true);
}

function userSet(v) {
  var next = normalizeValue(v);

  if (next === value) return;

  value = next;
  hasValue = true;

  sendOut();
  notifyclients();
  requestRedraw();
}

// ---------- pattr / pattrstorage ----------

function getvalueof() {
  return value;
}

function setvalueof(v) {
  if (!configured) {
    pendingValue = Number(v);
    pendingSend = true;
    return;
  }

  value = normalizeValue(v);
  hasValue = true;

  sendOut();
  requestRedraw();
}

// ---------- messages from the patch ----------

function msg_int(v) {
  userSet(v);
}

function msg_float(v) {
  userSet(v);
}

function set(v) {
  if (!configured) {
    pendingValue = Number(v);
    return;
  }

  value = normalizeValue(v);
  hasValue = true;
  requestRedraw();
}

// ---------- geometry ----------

function controlRect() {
  return {
    x: PAD,
    y: h * CONTROL_Y_RATIO,
    w: Math.max(1, w - PAD * 2),
    h: Math.max(1, h * CONTROL_H_RATIO),
  };
}

function segmentRect(index) {
  var r = controlRect();
  var count = Math.max(1, items.length);
  var segmentW = r.w / count;

  return {
    x: r.x + index * segmentW,
    y: r.y,
    w: segmentW,
    h: r.h,
  };
}

function segmentAt(x, y) {
  var r = controlRect();

  if (x < r.x || x > r.x + r.w) return -1;
  if (y < r.y || y > r.y + r.h) return -1;

  var count = items.length;
  if (count === 0) return -1;

  var index = Math.floor((x - r.x) / (r.w / count));

  return Math.max(0, Math.min(count - 1, index));
}

// ---------- drawing helpers ----------

function roundedRect(x, y, rw, rh, radius) {
  if (rw <= 0 || rh <= 0) return;

  var r = Math.min(radius, rh / 2, rw / 2);

  mgraphics.rectangle_rounded(x, y, rw, rh, r * 2, r * 2);
}

function drawTextCentered(txt, rect, color) {
  mgraphics.select_font_face(FONT);
  mgraphics.set_font_size(FONT_SIZE);

  var measure = mgraphics.text_measure(txt);
  var extents = mgraphics.font_extents();

  var textW = measure[0];

  // Centre horizontalement
  var textX = rect.x + (rect.w - textW) / 2;

  // Centre verticalement selon les métriques de la police
  var ascent = extents[0];
  var descent = extents[1];

  var baselineY = rect.y + (rect.h - ascent - descent) / 2 + ascent;

  setCol(color);

  mgraphics.move_to(textX, baselineY);
  mgraphics.show_text(txt);
}

// ---------- drawing ----------

function paint() {
  if (!configured) tryLoadConfig();
  ensureVarname();

  w = mgraphics.size[0];
  h = mgraphics.size[1];

  var r = controlRect();

  // Background
  setCol(COL.bg);
  mgraphics.rectangle(0, 0, w, h);
  mgraphics.fill();

  // Label
  mgraphics.select_font_face(FONT);
  mgraphics.set_font_size(FONT_SIZE);

  setCol(COL.label);

  mgraphics.move_to(PAD, LABEL_H - 3);
  mgraphics.show_text(label);

  // Control background
  setCol(COL.segment);
  roundedRect(r.x, r.y, r.w, r.h, CORNER_RADIUS);
  mgraphics.fill();

  if (items.length === 0) return;

  // Selected segment
  var selectedRect = segmentRect(value);

  setCol(COL.selected);

  roundedRect(
    selectedRect.x,
    selectedRect.y,
    selectedRect.w,
    selectedRect.h,
    CORNER_RADIUS,
  );
  mgraphics.fill();

  // Segment labels
  for (var i = 0; i < items.length; i++) {
    var sr = segmentRect(i);
    var txt = String(items[i]);

    if (i === value) {
      drawTextCentered(txt, sr, COL.textSel);
    } else {
      drawTextCentered(txt, sr, COL.text);
    }
  }

  // Hover corner accents
  if (hoverAnim > 0) {
    var cornerColor = mixCol([0.4, 0.4, 0.4, 0], COL.corner, hoverAnim);

    setCol(cornerColor);

    var len = 10;

    // Top left
    mgraphics.move_to(1, len);
    mgraphics.line_to(1, 1);
    mgraphics.line_to(len, 1);
    mgraphics.stroke();

    // Top right
    mgraphics.move_to(w - len, 1);
    mgraphics.line_to(w - 1, 1);
    mgraphics.line_to(w - 1, len);
    mgraphics.stroke();

    // Bottom left
    mgraphics.move_to(1, h - len);
    mgraphics.line_to(1, h - 1);
    mgraphics.line_to(len, h - 1);
    mgraphics.stroke();

    // Bottom right
    mgraphics.move_to(w - len, h - 1);
    mgraphics.line_to(w - 1, h - 1);
    mgraphics.line_to(w - 1, h - len);
    mgraphics.stroke();
  }
}

function onresize(width, height) {
  w = width;
  h = height;
  requestRedraw();
}

function onidle(x, y) {
  lastX = x;
  lastY = y;

  if (segmentAt(x, y) >= 0) {
    setcursor(4);
  } else {
    setcursor(1);
  }

  setHover(true);
}

function onidleout() {
  setcursor(1);
  setHover(false);
}

function onfocus() {
  requestRedraw();
}

function onblur() {
  setHover(false);
}

function onclick(x, y) {
  var index = segmentAt(x, y);

  if (index >= 0) {
    userSet(index);
  }
}

function ondblclick(x, y) {
  onclick(x, y);
}

function ondrag(x, y, button) {
  if (button) {
    var index = segmentAt(x, y);

    if (index >= 0) {
      userSet(index);
    }
  }
}

function onpaint() {
  paint();
}

function bang() {
  sendOut();
}
