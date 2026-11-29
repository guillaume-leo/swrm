// slider.js — one slider filling the v8ui box   (drawing: slider_core.js)
//
//   v8ui slider.js @sid cutoff @min 20 @max 2000 @label Cutoff
//
// Attributes (saved with the patch)
//   sid    symbol   default "slider"   the slider's id
//   min    number   default 0
//   max    number   default 1
//   label  symbol   default null       no label drawn when null (underscore = space)
//
// Messages
//   <float> / <int>  set the value and output it
//   set <float>      set the value, no output
//   reset            back to the start value (0 if in range, else min), output
//   bang             output the current value
//
// Outlets
//   0  value
//   1  <sid> <value>
//
// Mouse: click / drag sets the value, shift + drag = fine, double-click = reset.
// pattr / pattrstorage: getvalueof / setvalueof (recall outputs the value).
//
// Safety: this script never touches the patcher.

autowatch = 1;
inlets = 1;
outlets = 2;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const core = require("slider_core.js");

const slider = new core.Slider("slider", 0, 1, "null");
let last_x = 0;

//------------------------------------ ATTRIBUTES ------------------------------

declareattribute("sid", "get_sid", "set_sid", 1);
declareattribute("min", "get_min", "set_min", 1);
declareattribute("max", "get_max", "set_max", 1);
declareattribute("label", "get_label", "set_label", 1);

function get_sid() {
  return slider.id;
}
function get_min() {
  return slider.min;
}
function get_max() {
  return slider.max;
}
function get_label() {
  return slider.label;
}

function set_sid(v) {
  slider.id = String(v);
}

function set_min(v) {
  slider.setRange(v, slider.max);
  mgraphics.redraw();
}

function set_max(v) {
  slider.setRange(slider.min, v);
  mgraphics.redraw();
}

// multi-word labels arrive as several arguments
function set_label() {
  const a = Array.prototype.slice.call(arguments);
  slider.setLabel(a.length ? a.join(" ") : "null");
  mgraphics.redraw();
}

//------------------------------------ VALUE -----------------------------------

// mode: "user" (output + pattr), "set" (pattr only), "pattr" (output only)
function commit(v, mode) {
  if (!slider.setValue(v)) return;
  if (mode !== "set") emit();
  if (mode !== "pattr") notifyclients();
  mgraphics.redraw();
}

function emit() {
  outlet(1, slider.id, slider.value);
  outlet(0, slider.value);
}

//------------------------------------ MESSAGES --------------------------------

function msg_float(v) {
  commit(v, "user");
}
function msg_int(v) {
  commit(v, "user");
}
function set(v) {
  commit(v, "set");
}
function reset() {
  commit(slider.origin(), "user");
}
function bang() {
  emit();
}

//------------------------------------ PATTR -----------------------------------

function getvalueof() {
  return slider.value;
}
function setvalueof(v) {
  commit(v, "pattr");
}

//------------------------------------ V8UI CALLBACKS --------------------------

function paint() {
  const size = mgraphics.size;
  core.paintSlider(mgraphics, slider, 0, 0, size[0], size[1]);
}

function onresize() {
  mgraphics.redraw();
}

function onclick(x, y, button, cmd, shift) {
  last_x = x;
  if (!shift) commit(core.valueAtX(slider, x, mgraphics.size[0]), "user");
}

function ondrag(x, y, button, cmd, shift) {
  if (!button) return;
  const w = mgraphics.size[0];
  commit(
    shift ? core.valueFine(slider, x, last_x, w) : core.valueAtX(slider, x, w),
    "user",
  );
  last_x = x;
}

function ondblclick() {
  commit(slider.origin(), "user");
}
