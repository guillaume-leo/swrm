// slider.js — minimal horizontal slider (v8ui object)
//
// Attributes (set in the box, e.g. `v8ui slider.js @min -1 @max 1 @bipolar 1 @label drag`,
// in the inspector, or by message `min <f>`, `max <f>`, `bipolar <0|1>`, `label <sym>`):
//   min      number   default 0
//   max      number   default 1
//   bipolar  0 | 1    default 0   fill from the middle of the range instead of from min
//   label    symbol   default null (no label drawn)
//   selected 0 | 1    default 0   selection state, shown as a white outline (not saved)
//
// Messages:
//   <float> / <int>  set the value and output it
//   set <float>      set the value without output
//   bang             output the current value
//
// Outlets: 0 = value, 1 = selected <0|1> (on ctrl + click, or on a `selected` message)
//
// Mouse: click or drag sets the value; shift + drag for fine moves (10x slower);
// ctrl + click toggles the selection. Selected: key r = random value in the range.
// Double-click: type a value; enter or a click outside validates, escape cancels.
// Stored by pattr / presets (getvalueof / setvalueof).

autowatch = 1;
inlets = 1;
outlets = 2;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

//------------------------------------ STATE -----------------------------------

let min_value = 0;
let max_value = 1;
let bipolar_value = 0;
let label_value = "null";
let selected_value = 0;

let value = 0;

function clamp(v, lo, hi) {
    return Math.max(lo, Math.min(hi, v));
}

// min and max may be given in any order
function rangeLo() {
    return Math.min(min_value, max_value);
}

function rangeHi() {
    return Math.max(min_value, max_value);
}

function clampValue(v) {
    return clamp(v, rangeLo(), rangeHi());
}

// Value <-> normalized position in [0, 1] (0 = min, 1 = max)
function toNorm(v) {
    const span = max_value - min_value;
    return span === 0 ? 0 : clamp((v - min_value) / span, 0, 1);
}

function fromNorm(t) {
    return min_value + clamp(t, 0, 1) * (max_value - min_value);
}

// Start value: the middle of the range if bipolar, else min
function resetValue() {
    return bipolar_value ? fromNorm(0.5) : min_value;
}

function hasLabel() {
    return label_value !== "null" && label_value !== "";
}

//------------------------------------ OUTPUT ----------------------------------

function output() {
    outlet(0, value);
}

function outputSelected() {
    outlet(1, "selected", selected_value);
}

// Every change of value ends here
function valueChanged(send) {
    if (send) output();
    notifyclients();   // pattr
    mgraphics.redraw();
}

function setValue(v, send) {
    value = clampValue(v);
    valueChanged(send);
}

//------------------------------------ ATTRIBUTES ------------------------------

declareattribute("min", "getattr_min", "setattr_min", 1);
declareattribute("max", "getattr_max", "setattr_max", 1);
declareattribute("bipolar", "getattr_bipolar", "setattr_bipolar", 1);
declareattribute("label", "getattr_label", "setattr_label", 1);
declareattribute("selected", "getattr_selected", "setattr_selected", 0);   // not saved: a patch opens with nothing selected

function getattr_min() { return min_value; }
function getattr_max() { return max_value; }
function getattr_bipolar() { return bipolar_value; }
function getattr_label() { return label_value; }
function getattr_selected() { return selected_value; }

// A range change keeps the value inside the range, without output
function setattr_min(v) {
    min_value = Number(v) || 0;
    value = clampValue(value);
    mgraphics.redraw();
}

function setattr_max(v) {
    max_value = Number(v) || 0;
    value = clampValue(value);
    mgraphics.redraw();
}

function setattr_bipolar(v) {
    bipolar_value = Number(v) ? 1 : 0;
    mgraphics.redraw();
}

// selected <0|1>: set and report the selection (outlet 1)
function setattr_selected(v) {
    setSelected(Number(v) ? 1 : 0);
}

function setSelected(v) {
    selected_value = v;
    updateKeyHelpers();
    outputSelected();
    mgraphics.redraw();
}

// Multi-word labels arrive as several arguments
function setattr_label() {
    label_value = arguments.length ? Array.prototype.join.call(arguments, " ") : "null";
    mgraphics.redraw();
}

//------------------------------------ VIEW ------------------------------------

const VIEW = {
    pad: 6,             // text inset from the box edges
    font: "Arial",
    font_size: 10,
    label_font: "Fira Code Medium",   // full font name: family + weight
    label_font_size: 10,
};

// Grayscale, dark
const COLOR_BG = [0.10, 0.10, 0.10, 1.0];
const COLOR_FILL = [0.30, 0.30, 0.30, 1.0];
const COLOR_MARKER = [0.88, 0.88, 0.88, 1.0];
const COLOR_CENTER = [0.45, 0.45, 0.45, 1.0];
const COLOR_TEXT = [0.88, 0.88, 0.88, 1.0];
const COLOR_DIM = [0.60, 0.60, 0.60, 1.0];
const COLOR_EDIT_BG = [0.0, 0.0, 0.0, 1.0];
const COLOR_EDIT_BORDER = [0.55, 0.55, 0.55, 1.0];
const COLOR_EDIT_SEL = [0.32, 0.32, 0.32, 1.0];
const COLOR_SELECT = [1.0, 1.0, 1.0, 1.0];

function setColor(c) {
    mgraphics.set_source_rgba(c[0], c[1], c[2], c.length > 3 ? c[3] : 1.0);
}

function textLeft(str, x, y) {
    mgraphics.move_to(x, y);
    mgraphics.show_text(str);
}

function textRight(str, x_right, y) {
    const w = mgraphics.text_measure(str)[0];
    mgraphics.move_to(x_right - w, y);
    mgraphics.show_text(str);
}

// Label in its own font, then back to the value font
function paintLabel(color, y) {
    mgraphics.select_font_face(VIEW.label_font);
    mgraphics.set_font_size(VIEW.label_font_size);
    setColor(color);
    textLeft(label_value, VIEW.pad, y);
    mgraphics.select_font_face(VIEW.font);
    mgraphics.set_font_size(VIEW.font_size);
}

// Enough decimals to see a 1/1000 move of the range
function formatValue(v) {
    const span = Math.abs(max_value - min_value);
    const decimals = span >= 100 ? 1 : span >= 10 ? 2 : 3;
    return v.toFixed(decimals);
}

// Edit mode: label, then the typed text right-aligned with a caret.
// Until the first key, the whole text is selected (typing replaces it).
function paintEdit(w, h, text_y) {
    setColor(COLOR_EDIT_BG);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();
    setColor(COLOR_EDIT_BORDER);
    mgraphics.set_line_width(1);
    mgraphics.rectangle(0.5, 0.5, w - 1, h - 1);
    mgraphics.stroke();

    if (hasLabel()) paintLabel(COLOR_DIM, text_y);

    const caret_x = w - VIEW.pad;
    const text_w = mgraphics.text_measure(edit_text)[0];
    if (edit_replace && edit_text.length) {
        setColor(COLOR_EDIT_SEL);
        mgraphics.rectangle(caret_x - text_w - 2, h * 0.5 - VIEW.font_size * 0.7, text_w + 4, VIEW.font_size * 1.4);
        mgraphics.fill();
    }
    setColor(COLOR_TEXT);
    textRight(edit_text, caret_x - 2, text_y);
    mgraphics.rectangle(caret_x - 1, h * 0.5 - VIEW.font_size * 0.6, 1, VIEW.font_size * 1.2);
    mgraphics.fill();
}

function paint() {
    const size = mgraphics.size;
    const w = size[0];
    const h = size[1];

    if (editing) {
        mgraphics.select_font_face(VIEW.font);
        mgraphics.set_font_size(VIEW.font_size);
        paintEdit(w, h, h * 0.5 + VIEW.font_size * 0.35);
        return;
    }

    setColor(COLOR_BG);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();

    // fill: from min, or from the middle when bipolar
    const t = toNorm(value);
    const origin = bipolar_value ? 0.5 : 0;
    const x0 = Math.min(origin, t) * w;
    const x1 = Math.max(origin, t) * w;
    setColor(COLOR_FILL);
    mgraphics.rectangle(x0, 0, x1 - x0, h);
    mgraphics.fill();

    // value marker (keeps the position visible when the fill is empty)
    setColor(COLOR_MARKER);
    mgraphics.rectangle(clamp(t * w - 1, 0, w - 2), 0, 2, h);
    mgraphics.fill();

    if (bipolar_value) {
        setColor(COLOR_CENTER);
        mgraphics.rectangle(Math.round(w * 0.5) - 0.5, 0, 1, h);
        mgraphics.fill();
    }

    mgraphics.select_font_face(VIEW.font);
    mgraphics.set_font_size(VIEW.font_size);
    const text_y = h * 0.5 + VIEW.font_size * 0.35;

    if (hasLabel()) paintLabel(COLOR_TEXT, text_y);
    setColor(hasLabel() ? COLOR_DIM : COLOR_TEXT);
    textRight(formatValue(value), w - VIEW.pad, text_y);

    if (selected_value) {
        setColor(COLOR_SELECT);
        mgraphics.set_line_width(1);
        mgraphics.rectangle(0.5, 0.5, w - 1, h - 1);
        mgraphics.stroke();
    }
}

//------------------------------------ MOUSE -----------------------------------

const FINE = 0.1;       // shift + drag: 10x slower

let drag_x = 0;         // last x seen, for fine (relative) drags
let value_before_click = 0;
let hover = false;      // mouse over the box (onidle / onidleout)
let select_click = false;   // the current click toggled the selection: no value change

function valueAtX(x) {
    return fromNorm(x / mgraphics.size[0]);
}

// ctrl is `mod2` on Mac (on Windows mod2 is the right button)
function onclick(x, y, button, cmd, shift, caps, opt, ctrl) {
    hover = true;
    if (editing) return;
    select_click = !!ctrl;
    if (select_click) {
        setSelected(selected_value ? 0 : 1);
        return;
    }
    drag_x = x;
    value_before_click = value;
    if (!shift) setValue(valueAtX(x), true);
}

function ondrag(x, y, button, cmd, shift) {
    if (!button || editing || select_click) return;   // mouse up, typing, or selection click
    if (shift) {
        const dt = (x - drag_x) / mgraphics.size[0] * FINE;
        setValue(fromNorm(toNorm(value) + dt), true);
    } else {
        setValue(valueAtX(x), true);
    }
    drag_x = x;
}

// The first click of a double-click already moved the value: undo it, then type
function ondblclick() {
    if (editing || select_click) return;
    setValue(value_before_click, true);
    startEdit();
}

function onidle() {
    hover = true;
}

function onidleout() {
    hover = false;
}

function onresize() {
    mgraphics.redraw();
}

//------------------------------------ KEYBOARD --------------------------------
//
// v8ui gets no keyboard events. The script adds hidden objects next to its box,
// wired to its inlet, only while it needs them, and removes them after:
//   [key] -> [prepend key_in]             keystrokes   -> key_in <ascii>     while editing or selected
//   [mousestate] -> [prepend edit_mouse]  mouse button -> edit_mouse <0|1>   while editing
// Editing: a mouse down while the mouse is not over the box validates (click outside).
// Selected: shortcut keys (r = random value in the range).
// Helpers get a varname starting with HELPER_PREFIX: if a patch was saved with
// some of them, they are removed on load.

const KEY_ENTER = 13;
const KEY_ENTER_PAD = 3;
const KEY_ESCAPE = 27;
const KEY_BACKSPACE = 8;
const KEY_DELETE = 127;
const KEY_RANDOM = "r";

const HELPER_PREFIX = "__slider_js_helper_";

// Captured at load: inner calls (startEdit() ...) don't get `this` from Max
const jsthis = this;

let editing = false;
let edit_text = "";
let edit_replace = true;    // first key replaces the whole text
let key_helpers = [];       // [key] chain, while editing or selected
let mouse_helpers = [];     // [mousestate] chain, while editing
let helper_count = 0;

function addHelper(list, cls, inlet_target) {
    const r = jsthis.box.rect;
    const obj = jsthis.patcher.newdefault(r[0], r[1], cls);
    obj.hidden = 1;
    obj.varname = HELPER_PREFIX + Date.now() + "_" + (helper_count++);
    list.push(obj);
    if (inlet_target) jsthis.patcher.connect(obj, 0, inlet_target, 0);
    return obj;
}

function removeHelpers(list) {
    for (const obj of list) jsthis.patcher.remove(obj);
    list.length = 0;
}

// The [key] chain exists exactly while editing or selected
function updateKeyHelpers() {
    if (!jsthis.box) return;   // attributes set before the box exists: done in loadbang
    const want = editing || selected_value;
    if (want && !key_helpers.length) {
        const p = addHelper(key_helpers, "prepend key_in", jsthis.box);
        addHelper(key_helpers, "key", p);
    } else if (!want && key_helpers.length) {
        removeHelpers(key_helpers);
    }
}

// Helpers saved with the patch (saved while editing or selected)
function removeStaleHelpers() {
    let obj = jsthis.patcher.firstobject;
    while (obj) {
        const next = obj.nextobject;
        if (obj.varname && obj.varname.indexOf(HELPER_PREFIX) === 0) jsthis.patcher.remove(obj);
        obj = next;
    }
}

function startEdit() {
    editing = true;
    edit_text = formatValue(value);
    edit_replace = true;

    updateKeyHelpers();
    const p = addHelper(mouse_helpers, "prepend edit_mouse", jsthis.box);
    const mouse = addHelper(mouse_helpers, "mousestate", p);
    mouse.message("poll");

    mgraphics.redraw();
}

// Validate: an unparsable text cancels
function endEdit(commit) {
    if (!editing) return;
    editing = false;
    removeHelpers(mouse_helpers);
    updateKeyHelpers();
    const v = parseFloat(edit_text);
    if (commit && !isNaN(v)) {
        setValue(v, true);
    } else {
        mgraphics.redraw();
    }
}

// key_in <ascii>: from the [key] helper
function key_in(code) {
    if (editing) {
        editKey(code);
    } else if (selected_value) {
        selectedKey(code);
    }
}

function editKey(code) {
    if (code === KEY_ENTER || code === KEY_ENTER_PAD) {
        endEdit(true);
        return;
    }
    if (code === KEY_ESCAPE) {
        endEdit(false);
        return;
    }
    if (code === KEY_BACKSPACE || code === KEY_DELETE) {
        edit_text = edit_replace ? "" : edit_text.slice(0, -1);
    } else {
        let c = String.fromCharCode(code);
        if (c === ",") c = ".";
        if (!/[0-9.\-]/.test(c)) return;
        edit_text = (edit_replace ? "" : edit_text) + c;
    }
    edit_replace = false;
    mgraphics.redraw();
}

// Shortcuts of a selected slider (every selected slider reacts)
function selectedKey(code) {
    const c = String.fromCharCode(code).toLowerCase();
    if (c === KEY_RANDOM) setValue(fromNorm(Math.random()), true);
}

// edit_mouse <button>: from the [mousestate] helper, only while editing
function edit_mouse(button) {
    if (editing && button && !hover) endEdit(true);
}

// Script reloaded or box deleted: leave no helper behind
function notifydeleted() {
    removeHelpers(mouse_helpers);
    removeHelpers(key_helpers);
}

//------------------------------------ MESSAGES --------------------------------

function msg_float(v) {
    setValue(v, true);
}

function msg_int(v) {
    setValue(v, true);
}

function set(v) {
    setValue(v, false);
}

function bang() {
    output();
}

// min / max / bipolar / label messages are handled by the attributes

//------------------------------------ PATTR -----------------------------------

function getvalueof() {
    return value;
}

function setvalueof(v) {
    setValue(v, true);
}

//------------------------------------ INIT ------------------------------------

// Box attributes are applied after the script loads: start at the reset value
// once they are known (pattr restores, if any, come after and win).
function loadbang() {
    removeStaleHelpers();
    updateKeyHelpers();
    value = resetValue();
    mgraphics.redraw();
}

value = resetValue();
