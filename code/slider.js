// slider.js — one slider filling the v8ui box (drawing and interaction: slider_core.js)
//
// Attributes (set in the box, e.g. `v8ui slider.js @min -1 @max 1 @bipolar 1 @label drag`,
// in the inspector, or by message `min <f>`, `max <f>`, `bipolar <0|1>`, `label <sym>`, `selected <0|1>`):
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
// Mouse and keyboard: see slider_core.js.
// Stored by pattr / presets (getvalueof / setvalueof).

autowatch = 1;
inlets = 1;
outlets = 2;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const core = require("slider_core.js");

const slider = new core.Slider("slider", {});

const panel = new core.SliderPanel({ jsthis: this, mgraphics: mgraphics }, {
    rowHeight: 0,                           // the slider fills the box
    helperPrefix: "__slider_js_helper_",
    onChange: function (s, source) {
        if (source !== "set") outlet(0, s.value);
        notifyclients();                    // pattr
    },
    onSelect: function (s) {
        outlet(1, "selected", s.selected);
    },
});
panel.setSliders([slider]);

//------------------------------------ ATTRIBUTES ------------------------------

declareattribute("min", "getattr_min", "setattr_min", 1);
declareattribute("max", "getattr_max", "setattr_max", 1);
declareattribute("bipolar", "getattr_bipolar", "setattr_bipolar", 1);
declareattribute("label", "getattr_label", "setattr_label", 1);
declareattribute("selected", "getattr_selected", "setattr_selected", 0);   // not saved: a patch opens with nothing selected

function getattr_min() { return slider.min; }
function getattr_max() { return slider.max; }
function getattr_bipolar() { return slider.bipolar; }
function getattr_label() { return slider.label; }
function getattr_selected() { return slider.selected; }

// A range change keeps the value inside the range, without output
function setattr_min(v) {
    slider.configure({ min: v });
    panel.redraw();
}

function setattr_max(v) {
    slider.configure({ max: v });
    panel.redraw();
}

function setattr_bipolar(v) {
    slider.configure({ bipolar: v });
    panel.redraw();
}

// Multi-word labels arrive as several arguments
function setattr_label() {
    slider.configure({ label: arguments.length ? Array.prototype.join.call(arguments, " ") : "null" });
    panel.redraw();
}

// selected <0|1>: set and report the selection (outlet 1)
function setattr_selected(v) {
    panel.setSelected(slider, Number(v));
}

//------------------------------------ V8UI CALLBACKS --------------------------

function paint() { panel.paint(); }
function onclick() { panel.click.apply(panel, arguments); }
function ondrag() { panel.drag.apply(panel, arguments); }
function ondblclick() { panel.dblclick(); }
function onidle() { panel.idle(); }
function onidleout() { panel.idleout(); }
function onresize() { panel.redraw(); }

// from the panel's hidden [key] / [mousestate] helpers
function key_in(code) { panel.keyIn(code); }
function edit_mouse(button) { panel.editMouse(button); }

function notifydeleted() { panel.dispose(); }

//------------------------------------ MESSAGES --------------------------------

function msg_float(v) {
    panel.setValue(slider, v);
}

function msg_int(v) {
    panel.setValue(slider, v);
}

function set(v) {
    panel.setValue(slider, v, "set");
}

function bang() {
    outlet(0, slider.value);
}

//------------------------------------ PATTR -----------------------------------

function getvalueof() {
    return slider.value;
}

function setvalueof(v) {
    panel.setValue(slider, v, "pattr");
}

//------------------------------------ INIT ------------------------------------

// Box attributes are applied after the script loads: start at the reset value
// once they are known (pattr restores, if any, come after and win).
function loadbang() {
    panel.ready();
    slider.value = slider.resetValue();
    panel.redraw();
}
