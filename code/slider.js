
// Minimal slider for v8ui (mgraphics)
// Usage : [v8ui @filename slider.js @arguments n_cohorts]

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

// ---------- settings ----------
var CONFIG_DICT = "params";
var FONT = "Fira Mono Bold";
var FONT_SIZE = 13;
var VALUE_W = 80;
var PAD = 6;
var FINE = 0.01;
var WHEEL_STEP = -0.01;
var WHEEL_FINE = 0.1;
var CORNER_LEN = 10;
var TRACK_H = 5;
var TRACK_RADIUS = 5;

// ---------- animation settings ----------
var HOVER_DURATION = 150;
var HOVER_FPS = 30;

var hoverAnim = 0;
var hoverTarget = 0;
var hoverTimer = null;

var unselectedColor = [0.4, 0.4, 0.4, 1.0];
var selectedColor = [0.1, 0.1, 0.1, 1.0];

// ---------- palette ----------
var COL = {
    bg:          [0.0, 0.0, 0.0, 0.0],
    corner:      selectedColor,
    label:       unselectedColor,
    labelSel:    selectedColor,
    track:       [0.88, 0.88, 0.86, 1],
    fill:        unselectedColor,
    fillSel:     selectedColor,
    value:       unselectedColor,
    valueSel:    selectedColor,
    valueEdit:   [0.00, 0.00, 0.00, 1]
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
        a[3] + (b[3] - a[3]) * t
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
var label = ID || "slider";

var vmin = 0;
var vmax = 1;
var sendTo = null;

// Public value (float or int)
var value = 0;

// Internal floating-point value
// Keeps precision during drag, wheel and inertia.
var rawValue = 0;

// Integer mode
var isInt = false;

var selected = false;
var editing = false;
var buf = "";
var mode = null;
var lastX = 0, lastY = 0;

var w = 100, h = 40;

// ---------- value handling ----------

function normalizeValue(v) {
    v = Number(v);

    return isInt ? Math.round(v) : v;
}

function clampValue(v) {
    return Math.max(vmin, Math.min(vmax, v));
}

function updateValue(v) {
    rawValue = Number(v);
    value = normalizeValue(rawValue);
}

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

// ---------- config ----------
function loadConfig() {
    if (!ID) return;

    try {
        var d = new Dict(CONFIG_DICT);
        var cfg = JSON.parse(d.stringify());
        var list = cfg.data || [];

        for (var i = 0; i < list.length; i++) {
            if (list[i].id === ID) {
                var c = list[i];

                label = c.label !== undefined ? c.label : ID;
                vmin = c.min !== undefined ? c.min : 0;
                vmax = c.max !== undefined ? c.max : 1;
                sendTo = c.send || null;

                // Integer mode from dict
                isInt = c.is_int === 1;

                // Keep internal precision
                rawValue = clampValue(rawValue);

                // Update public value
                value = normalizeValue(rawValue);

                requestRedraw();
                return;
            }
        }

        error("slider: id '" + ID + "' not found in dict '" + CONFIG_DICT + "'\n");

    } catch (e) {
        error("slider: could not read dict '" + CONFIG_DICT + "' (" + e + ")\n");
    }
}

// scripting name = ID
var varnameSet = false;

function ensureVarname() {
    if (varnameSet || !ID) return;

    try {
        if (this.box.varname !== ID) this.box.varname = ID;
        varnameSet = true;
    } catch (e) {}
}

loadConfig();
ensureVarname();

function loadbang() {
    ensureVarname();
    loadConfig();
}

function reload() {
    varnameSet = false;
    ensureVarname();
    loadConfig();
}

// ---------- output ----------
function sendOut() {
    outlet(0, value);

    if (sendTo && sendTo.length >= 2)
        messnamed(sendTo[0], sendTo.slice(1), value);
    else if (sendTo && sendTo.length === 1)
        messnamed(sendTo[0], value);
}

function userSet(v) {
    updateValue(v);

    sendOut();
    notifyclients();
    requestRedraw();
}

// ---------- pattr / pattrstorage ----------
function getvalueof() {
    return value;
}

function setvalueof(v) {
    updateValue(v);

    sendOut();
    requestRedraw();
}

// ---------- messages from the patch ----------
function msg_float(v) {
    userSet(v);
}

function msg_int(v) {
    userSet(v);
}

// ---------- drawing ----------
function trackRect() {
    return {
        x: PAD,
        y: h * 0.68,
        w: Math.max(1, w - VALUE_W - PAD * 3),
        h: TRACK_H
    };
}

var MAX_DECIMALS = 6;

function fmt(v) {
    if (isInt)
        return String(Math.round(v));

    var t = v.toFixed(MAX_DECIMALS);

    if (t.indexOf(".") !== -1)
        t = t.replace(/0+$/, "").replace(/\.$/, "");

    return t === "-0" ? "0" : t;
}

function roundedBar(x, y, bw, bh, r) {
    if (bw <= 0) return;

    r = Math.min(r, bh / 2, bw / 2);

    mgraphics.rectangle_rounded(x, y, bw, bh, r * 2, r * 2);
}

function paint() {
    ensureVarname();

    w = mgraphics.size[0];
    h = mgraphics.size[1];

    var t = trackRect();
    var norm = Math.max(0, Math.min(1, (value - vmin) / (vmax - vmin)));

    var a = hoverAnim;

    // background
    setCol(COL.bg);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();

    // animated corner marks
    if (a > 0.001) {

        var L = CORNER_LEN * a;

        mgraphics.set_line_width(1);

        setCol([
            COL.corner[0],
            COL.corner[1],
            COL.corner[2],
            COL.corner[3] * a
        ]);

        // top-left
        mgraphics.move_to(0.5, L);
        mgraphics.line_to(0.5, 0.5);
        mgraphics.line_to(L, 0.5);

        // top-right
        mgraphics.move_to(w - L, 0.5);
        mgraphics.line_to(w - 0.5, 0.5);
        mgraphics.line_to(w - 0.5, L);

        // bottom-right
        mgraphics.move_to(w - 0.5, h - L);
        mgraphics.line_to(w - 0.5, h - 0.5);
        mgraphics.line_to(w - L, h - 0.5);

        // bottom-left
        mgraphics.move_to(L, h - 0.5);
        mgraphics.line_to(0.5, h - 0.5);
        mgraphics.line_to(0.5, h - L);

        mgraphics.stroke();
    }

    mgraphics.select_font_face(FONT);
    mgraphics.set_font_size(FONT_SIZE);

    // animated label
    setCol(mixCol(COL.label, COL.labelSel, a));
    mgraphics.move_to(PAD, FONT_SIZE + 3);
    mgraphics.show_text(String(label));

    // track
    setCol(COL.track);
    roundedBar(t.x, t.y - t.h / 2, t.w, t.h, TRACK_RADIUS);
    mgraphics.fill();

    // animated fill
    setCol(mixCol(COL.fill, COL.fillSel, a));
    roundedBar(t.x, t.y - t.h / 2, t.w * norm, t.h, TRACK_RADIUS);
    mgraphics.fill();

    // animated value
    var txt = editing ? buf + "_" : fmt(value);

    if (editing)
        setCol(COL.valueEdit);
    else
        setCol(mixCol(COL.value, COL.valueSel, a));

    // Vertical centering using actual font metrics
    var fe = mgraphics.font_extents();
    var baselineOffset = (fe[0] - fe[1]) / 2;

    mgraphics.move_to(
        w - VALUE_W - PAD,
        t.y + baselineOffset
    );

    mgraphics.show_text(txt);

}

// ---------- mouse ----------
function inValueZone(x) {
    return x >= w - VALUE_W - PAD;
}

// hover enter
function onidle(x, y) {
    if (!selected) {
        selected = true;
        setHover(true);
        setcursor(4);
    }
}

// hover exit
function onidleout() {
    if (selected) {
        selected = false;
        mode = null;
        stopInertia();
        setHover(false);
        setcursor(1);
    }
}

// click: interaction only
function onclick(x, y) {
    stopInertia();

    if (editing && !inValueZone(x))
        commitEdit();

    lastX = x;
    lastY = y;

    mode = inValueZone(x) ? "value" : "slider";

    requestRedraw();
}

function ondrag(x, y, button, mod1, shift) {
    if (!button) {
        mode = null;
        return;
    }

    var dx = x - lastX;
    var dy = y - lastY;

    lastX = x;
    lastY = y;

    if (editing) return;

    var k = shift ? FINE : 1;

    if (mode === "slider") {
        // relative and BOUNDED
        var t = trackRect();

        var v = rawValue + (dx / t.w) * (vmax - vmin) * k;

        userSet(clampValue(v));

    } else if (mode === "value") {
        // relative and UNBOUNDED
        userSet(rawValue + (-dy / 200) * (vmax - vmin) * k);
    }
}

// ---------- scroll (with inertia) ----------
var INERTIA = true;
var INERTIA_DECAY = 0.85;
var TICK_MS = 16;

var vel = 0;
var velBounded = true;
var tickTimer = null;

function stopInertia() {
    vel = 0;

    if (tickTimer !== null) {
        clearTimeout(tickTimer);
        tickTimer = null;
    }
}

function applyDelta(dv, bounded) {
    var v = rawValue + dv;

    if (bounded) {
        var c = clampValue(v);

        if (c !== v)
            vel = 0;

        v = c;
    }

    userSet(v);
}

function tick() {
    tickTimer = null;

    if (!selected || editing) {
        vel = 0;
        return;
    }

    var step = vel * (1 - INERTIA_DECAY);

    vel -= step;

    applyDelta(step, velBounded);

    if (Math.abs(vel) > Math.abs(vmax - vmin) * 1e-6)
        tickTimer = setTimeout(tick, TICK_MS);
    else
        vel = 0;
}

function onwheel(x, y, scrollx, scrolly, mod1, shift) {
    if (!selected || editing) return;

    var d = scrolly !== 0 ? scrolly : scrollx;

    if (!d) return;

    var k = shift ? WHEEL_FINE : 1;
    var dv = d * WHEEL_STEP * (vmax - vmin) * k;
    var bounded = !inValueZone(x);

    if (!INERTIA) {
        applyDelta(dv, bounded);
        return;
    }

    velBounded = bounded;
    vel += dv;

    if (tickTimer === null)
        tickTimer = setTimeout(tick, TICK_MS);
}

// ---------- focus ----------
function onfocus() {
    selected = true;
    setHover(true);
}

function onblur() {
    stopInertia();

    if (editing)
        commitEdit();

    selected = false;
    mode = null;

    setHover(false);
}

// ---------- keyboard ----------
function commitEdit() {
    var v = parseFloat(buf);

    editing = false;
    buf = "";

    if (!isNaN(v))
        userSet(v);
    else
        requestRedraw();
}

function cancelEdit() {
    editing = false;
    buf = "";
    requestRedraw();
}

function onkeydown(keycode, textcharacter) {
    if (!selected) return 0;

    var c = textcharacter > 0 ? String.fromCharCode(textcharacter) : "";
    var isNumChar = "0123456789.-".indexOf(c) !== -1 && c !== "";

    if (!editing) {
        // typing a numeric character starts the edit
        if (isNumChar) {
            editing = true;
            buf = c;
            requestRedraw();
            return 1;
        }

        return 0;
    }

    if (keycode === 13 || textcharacter === 13 || textcharacter === 10) {
        commitEdit();
        return 1;
    }

    if (keycode === 27 || textcharacter === 27) {
        cancelEdit();
        return 1;
    }

    if (keycode === 8 || textcharacter === 8 || textcharacter === 127) {
        buf = buf.slice(0, -1);

        if (buf === "")
            editing = false;

        requestRedraw();
        return 1;
    }

    if (isNumChar) {
        buf += c;
        requestRedraw();
    }

    return 1;
}
