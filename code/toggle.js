
// Minimal toggle for Max v8ui (mgraphics)
// Usage: [v8ui @filename toggle.js @arguments enable_global]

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
var CORNER_LEN = 10;

var INDICATOR_SIZE = 9;
var TEXT_GAP = 7;

var HOVER_DURATION = 150;
var HOVER_FPS = 30;

var REDRAW_MS = 30;

// ---------- palette ----------

var unselectedColor = [0.4, 0.4, 0.4, 1.0];
var selectedColor = [0.1, 0.1, 0.1, 1.0];

var COL = {
    bg: [0, 0, 0, 0],
    corner: selectedColor,
    label: unselectedColor,
    labelSel: selectedColor,
    active: selectedColor,
    inactive: unselectedColor,
    indicator: selectedColor
};

function setCol(c) {
    mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]);
}

function mixCol(a, b, t) {
    return [
        a[0] + (b[0] - a[0]) * t,
        a[1] + (b[1] - a[1]) * t,
        a[2] + (b[2] - a[2]) * t,
        a[3] + (b[3] - a[3]) * t
    ];
}

// ---------- state ----------

var ID = jsarguments.length > 1
    ? String(jsarguments[1])
    : null;

var label = ID || "toggle";
var sendTo = null;

var value = 0;

var selected = false;
var w = 100;
var h = 40;

var presetInvisible = false;
var configLoaded = false;

// ---------- redraw ----------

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

var hoverAnim = 0;
var hoverTarget = 0;
var hoverTimer = null;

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

// ---------- value ----------

function normalizeValue(v) {
    return Number(v) >= 0.5 ? 1 : 0;
}

function updateValue(v) {
    value = normalizeValue(v);
    requestRedraw();
}

function getvalueof() {
    return value;
}

function setvalueof(v) {
    updateValue(v);
}

// ---------- config ----------

function loadConfig() {
    if (!ID) return;

    try {
        var d = new Dict(CONFIG_DICT);
        var cfg = JSON.parse(d.stringify());
        var list = cfg.data || [];

        for (var i = 0; i < list.length; i++) {
            if (String(list[i].id) === ID) {
                var c = list[i];

                label = c.label !== undefined
                    ? String(c.label)
                    : ID;

                sendTo = c.send || null;

                presetInvisible =
                    c.invisible === 1 ||
                    c.invisible === true ||
                    c.invisible === "1";

                if (c.default !== undefined) {
                    value = normalizeValue(c.default);
                }

                configLoaded = true;

                requestRedraw();
                return;
            }
        }

        error(
            "toggle: id '" + ID +
            "' not found in dict '" +
            CONFIG_DICT + "'\n"
        );

    } catch (e) {
        error(
            "toggle: could not read dict '" +
            CONFIG_DICT + "' (" + e + ")\n"
        );
    }
}

// ---------- scripting name ----------

var varnameSet = false;

function ensureVarname() {
    if (varnameSet || !ID) return;

    try {
        if (presetInvisible) {
            this.box.varname = "";
        } else {
            this.box.varname = ID;
        }

        varnameSet = true;

    } catch (e) {
        error("toggle: could not set varname (" + e + ")\n");
    }
}

// ---------- initialization ----------

loadConfig();
ensureVarname();

function loadbang() {
    loadConfig();

    varnameSet = false;
    ensureVarname();
}

function reload() {
    configLoaded = false;
    varnameSet = false;

    loadConfig();
    ensureVarname();
}

// ---------- output ----------

function sendOut() {
    outlet(0, value);

    if (sendTo && sendTo.length >= 2) {
        messnamed(sendTo[0], sendTo[1], value);
    } else if (sendTo && sendTo.length === 1) {
        messnamed(sendTo[0], value);
    }
}

function userSet(v) {
    updateValue(v);
    sendOut();

    if (typeof notifyclients === "function") {
        notifyclients();
    }
}

// ---------- messages ----------

function msg_int(v) {
    userSet(v);
}

function msg_float(v) {
    userSet(v);
}

function set(v) {
    // Silent update from patch
    updateValue(v);
}

function bang() {
    sendOut();
}

// ---------- drawing ----------

function paint() {
    w = mgraphics.size[0];
    h = mgraphics.size[1];

    var a = hoverAnim;

    // Background
    setCol(COL.bg);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();

    // Animated corner marks
    if (a > 0.001) {
        var L = CORNER_LEN * a;

        mgraphics.set_line_width(1);

        setCol([
            COL.corner[0],
            COL.corner[1],
            COL.corner[2],
            COL.corner[3] * a
        ]);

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

    // Font
    mgraphics.select_font_face(FONT);
    mgraphics.set_font_size(FONT_SIZE);

    // Max mgraphics font_extents:
    // [ascent, descent, height]
    var ext = mgraphics.font_extents();

    var ascent = ext[0];
    var descent = ext[1];

    var baseline =
        (h - ascent - descent) / 2 + ascent;

    // State text and dimensions
    var stateText = value ? "ON" : "OFF";
    var textW = mgraphics.text_measure(stateText)[0];

    var totalW = INDICATOR_SIZE + TEXT_GAP + textW;
    var rightX = w - PAD - totalW;

    // Label area
    var labelX = PAD;
    var labelMaxW = Math.max(
        0,
        rightX - TEXT_GAP - labelX
    );

    var labelText = String(label);
    var labelW = mgraphics.text_measure(labelText)[0];

    // Truncate only when necessary
    if (labelW > labelMaxW) {
        var ellipsis = "...";
        var ellipsisW = mgraphics.text_measure(ellipsis)[0];

        if (labelMaxW < ellipsisW) {
            labelText = "";
        } else {
            while (
                labelText.length > 0 &&
                mgraphics.text_measure(labelText)[0] + ellipsisW > labelMaxW
            ) {
                labelText = labelText.substring(
                    0,
                    labelText.length - 1
                );
            }

            labelText += ellipsis;
        }
    }

    // Draw label
    setCol(mixCol(COL.label, COL.labelSel, a));

    mgraphics.move_to(labelX, baseline);
    mgraphics.show_text(labelText);

    // Indicator: geometrically centered
    var indicatorY = (h - INDICATOR_SIZE) / 2;

    if (value) {
        setCol(COL.indicator);

        mgraphics.rectangle(
            rightX,
            indicatorY,
            INDICATOR_SIZE,
            INDICATOR_SIZE
        );

        mgraphics.fill();

    } else {
        setCol(COL.inactive);
        mgraphics.set_line_width(1);

        mgraphics.rectangle(
            rightX + 0.5,
            indicatorY + 0.5,
            INDICATOR_SIZE - 1,
            INDICATOR_SIZE - 1
        );

        mgraphics.stroke();
    }

    // ON / OFF
    setCol(value ? COL.active : COL.inactive);

    mgraphics.move_to(
        rightX + INDICATOR_SIZE + TEXT_GAP,
        baseline
    );

    mgraphics.show_text(stateText);
}

// ---------- mouse ----------

function onidle(x, y) {
    if (!selected) {
        selected = true;
        setHover(true);
    }
}

function onidleout() {
    if (selected) {
        selected = false;
        setHover(false);
    }
}

function onclick(x, y) {
    userSet(value ? 0 : 1);
}

// ---------- focus ----------

function onfocus() {
    selected = true;
    setHover(true);
}

function onblur() {
    selected = false;
    setHover(false);
}
