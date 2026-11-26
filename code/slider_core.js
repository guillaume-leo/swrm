// slider_core.js — slider model, drawing and interaction, shared by v8ui scripts
//
//   const core = require("slider_core.js");
//
// Slider       one slider: range, value, label, selection (no drawing, no Max)
// SliderPanel  draws a list of sliders stacked in a v8ui box and handles the mouse
//              and the keyboard for them. The host script forwards its v8ui
//              callbacks (paint, onclick, ondrag, ...) and messages (key_in,
//              edit_mouse) to it, and gets value / selection changes back.
//
// Interaction, per slider: click / drag sets the value; shift + drag for fine moves
// (10x slower); double-click to type a value (enter or click outside validates,
// escape cancels); ctrl + click toggles the selection. Selected sliders: key r =
// random value in the range.
//
// Max globals (mgraphics, the v8ui `this`) are passed in, not read from the module scope.
// Everything is wrapped in a function: only `module.exports` is set at the top
// level (the preview loads this file as a plain script, next to the host script).

module.exports = (function () {

//------------------------------------ SLIDER ----------------------------------

class Slider {
    // props: { min, max, bipolar, label } (missing: 0, 1, 0, "null" = no label)
    constructor(name, props) {
        this.name = name;
        this.min = 0;
        this.max = 1;
        this.bipolar = 0;
        this.label = "null";
        this.selected = 0;
        this.configure(props || {});
        this.value = this.resetValue();
    }

    static clamp(v, lo, hi) {
        return Math.max(lo, Math.min(hi, v));
    }

    // Change any of min / max / bipolar / label; the value stays in the range
    configure(props) {
        if (props.min !== undefined) this.min = Number(props.min) || 0;
        if (props.max !== undefined) this.max = Number(props.max) || 0;
        if (props.bipolar !== undefined) this.bipolar = Number(props.bipolar) ? 1 : 0;
        if (props.label !== undefined) this.label = String(props.label);
        if (this.value !== undefined) this.value = this.clampValue(this.value);
    }

    // min and max may be given in any order
    clampValue(v) {
        return Slider.clamp(v, Math.min(this.min, this.max), Math.max(this.min, this.max));
    }

    // Value <-> normalized position in [0, 1] (0 = min, 1 = max)
    toNorm(v) {
        const span = this.max - this.min;
        return span === 0 ? 0 : Slider.clamp((v - this.min) / span, 0, 1);
    }

    fromNorm(t) {
        return this.min + Slider.clamp(t, 0, 1) * (this.max - this.min);
    }

    // Start value: the middle of the range if bipolar, else min
    resetValue() {
        return this.bipolar ? this.fromNorm(0.5) : this.min;
    }

    hasLabel() {
        return this.label !== "null" && this.label !== "";
    }

    // Enough decimals to see a 1/1000 move of the range
    formatValue(v) {
        const span = Math.abs(this.max - this.min);
        const decimals = span >= 100 ? 1 : span >= 10 ? 2 : 3;
        return v.toFixed(decimals);
    }
}

//------------------------------------ PANEL -----------------------------------
//
// Keyboard: v8ui gets no keyboard events. The panel adds hidden objects next to
// the box, wired to its inlet, only while it needs them, and removes them after:
//   [key] -> [prepend key_in]             keystrokes   -> key_in <ascii>     while editing or any slider selected
//   [mousestate] -> [prepend edit_mouse]  mouse button -> edit_mouse <0|1>   while editing
// Editing: a mouse down while the mouse is not over the box validates (click outside).
// These helpers get a varname starting with opts.helperPrefix: if a patch was
// saved with some of them, ready() removes them.

class SliderPanel {
    // host: { jsthis, mgraphics }   (jsthis: the v8ui script's `this`)
    // opts: {
    //   rowHeight     row height in px, 0 = the rows share the box height
    //   gap           px between rows
    //   helperPrefix  varname prefix of the keyboard helpers (one per host script)
    //   onChange(slider, source)  value changed; source: "user", "set", "pattr"
    //   onSelect(slider)          selection toggled
    // }
    constructor(host, opts) {
        this.jsthis = host.jsthis;
        this.mg = host.mgraphics;
        this.row_height = opts.rowHeight || 0;
        this.gap = opts.gap || 0;
        this.helper_prefix = opts.helperPrefix;
        this.onChange = opts.onChange || function () {};
        this.onSelect = opts.onSelect || function () {};

        this.sliders = [];
        this.loaded = false;        // ready() done: the box is usable

        // mouse
        this.active = -1;           // slider under the current click, kept during the drag
        this.drag_x = 0;            // last x seen, for fine (relative) drags
        this.value_before_click = 0;
        this.select_click = false;  // the current click toggled a selection: no value change
        this.hover = false;         // mouse over the box (onidle / onidleout)

        // keyboard
        this.editing = false;
        this.edit_index = -1;
        this.edit_text = "";
        this.edit_replace = true;   // first key replaces the whole text
        this.key_helpers = [];
        this.mouse_helpers = [];
        this.helper_count = 0;
    }

    //-------------------------------- sliders / values ------------------------

    setSliders(list) {
        this.sliders = list;
        if (this.editing && this.edit_index >= list.length) this.endEdit(false);
        this.updateKeyHelpers();
        this.redraw();
    }

    // Every value change ends here
    setValue(s, v, source) {
        s.value = s.clampValue(v);
        this.onChange(s, source || "user");
        this.redraw();
    }

    setSelected(s, v) {
        s.selected = v ? 1 : 0;
        this.updateKeyHelpers();
        this.onSelect(s);
        this.redraw();
    }

    redraw() {
        this.mg.redraw();
    }

    // Box attributes are known and the box exists (call from loadbang)
    ready() {
        this.loaded = true;
        this.removeStaleHelpers();
        this.updateKeyHelpers();
    }

    // Box deleted / script reloaded: leave no helper behind
    dispose() {
        this.removeHelpers(this.mouse_helpers);
        this.removeHelpers(this.key_helpers);
    }

    //-------------------------------- layout ----------------------------------

    rowH() {
        if (this.row_height) return this.row_height;
        const n = Math.max(1, this.sliders.length);
        return (this.mg.size[1] - this.gap * (n - 1)) / n;
    }

    rowY(i) {
        return i * (this.rowH() + this.gap);
    }

    // Slider under y, or -1 (gaps and empty space)
    indexAt(y) {
        const pitch = this.rowH() + this.gap;
        const i = Math.floor(y / pitch);
        if (i < 0 || i >= this.sliders.length || y - i * pitch >= this.rowH()) return -1;
        return i;
    }

    //-------------------------------- drawing ---------------------------------

    setColor(c) {
        this.mg.set_source_rgba(c[0], c[1], c[2], c.length > 3 ? c[3] : 1.0);
    }

    fillRect(x, y, w, h) {
        this.mg.rectangle(x, y, w, h);
        this.mg.fill();
    }

    strokeRect(x, y, w, h) {
        this.mg.set_line_width(1);
        this.mg.rectangle(x + 0.5, y + 0.5, w - 1, h - 1);
        this.mg.stroke();
    }

    textLeft(str, x, y) {
        this.mg.move_to(x, y);
        this.mg.show_text(str);
    }

    textRight(str, x_right, y) {
        const w = this.mg.text_measure(str)[0];
        this.mg.move_to(x_right - w, y);
        this.mg.show_text(str);
    }

    valueFont() {
        this.mg.select_font_face(VIEW.font);
        this.mg.set_font_size(VIEW.font_size);
    }

    paintLabel(s, color, y) {
        this.mg.select_font_face(VIEW.label_font);
        this.mg.set_font_size(VIEW.label_font_size);
        this.setColor(color);
        this.textLeft(s.label, VIEW.pad, y);
        this.valueFont();
    }

    // Edit mode: label, then the typed text right-aligned with a caret.
    // Until the first key, the whole text is selected (typing replaces it).
    paintEdit(s, y, w, h) {
        const text_y = y + h * 0.5 + VIEW.font_size * 0.35;
        const mid = y + h * 0.5;
        this.setColor(COLOR.edit_bg);
        this.fillRect(0, y, w, h);
        this.setColor(COLOR.edit_border);
        this.strokeRect(0, y, w, h);

        if (s.hasLabel()) this.paintLabel(s, COLOR.dim, text_y);

        const caret_x = w - VIEW.pad;
        const text_w = this.mg.text_measure(this.edit_text)[0];
        if (this.edit_replace && this.edit_text.length) {
            this.setColor(COLOR.edit_sel);
            this.fillRect(caret_x - text_w - 2, mid - VIEW.font_size * 0.7, text_w + 4, VIEW.font_size * 1.4);
        }
        this.setColor(COLOR.text);
        this.textRight(this.edit_text, caret_x - 2, text_y);
        this.fillRect(caret_x - 1, mid - VIEW.font_size * 0.6, 1, VIEW.font_size * 1.2);
    }

    paintSlider(s, y, w, h) {
        const text_y = y + h * 0.5 + VIEW.font_size * 0.35;

        this.setColor(COLOR.bg);
        this.fillRect(0, y, w, h);

        // fill: from min, or from the middle when bipolar
        const t = s.toNorm(s.value);
        const origin = s.bipolar ? 0.5 : 0;
        this.setColor(COLOR.fill);
        this.fillRect(Math.min(origin, t) * w, y, Math.abs(t - origin) * w, h);

        // value marker (keeps the position visible when the fill is empty)
        this.setColor(COLOR.marker);
        this.fillRect(Slider.clamp(t * w - 1, 0, w - 2), y, 2, h);

        if (s.bipolar) {
            this.setColor(COLOR.center);
            this.fillRect(Math.round(w * 0.5) - 0.5, y, 1, h);
        }

        if (s.hasLabel()) this.paintLabel(s, COLOR.text, text_y);
        this.setColor(s.hasLabel() ? COLOR.dim : COLOR.text);
        this.textRight(s.formatValue(s.value), w - VIEW.pad, text_y);

        if (s.selected) {
            this.setColor(COLOR.select);
            this.strokeRect(0, y, w, h);
        }
    }

    paint() {
        const size = this.mg.size;
        const w = size[0];
        const h = this.rowH();
        this.setColor(COLOR.gap);
        this.fillRect(0, 0, w, size[1]);
        this.valueFont();

        for (let i = 0; i < this.sliders.length; i++) {
            if (this.editing && i === this.edit_index) {
                this.paintEdit(this.sliders[i], this.rowY(i), w, h);
            } else {
                this.paintSlider(this.sliders[i], this.rowY(i), w, h);
            }
        }
    }

    //-------------------------------- mouse -----------------------------------

    valueAtX(s, x) {
        return s.fromNorm(x / this.mg.size[0]);
    }

    // ctrl is `mod2` on Mac (on Windows mod2 is the right button)
    click(x, y, button, cmd, shift, caps, opt, ctrl) {
        this.hover = true;
        if (this.editing) return;
        this.active = this.indexAt(y);
        if (this.active < 0) return;
        const s = this.sliders[this.active];
        this.select_click = !!ctrl;
        if (this.select_click) {
            this.setSelected(s, !s.selected);
            return;
        }
        this.drag_x = x;
        this.value_before_click = s.value;
        if (!shift) this.setValue(s, this.valueAtX(s, x));
    }

    drag(x, y, button, cmd, shift) {
        if (!button || this.editing || this.select_click || this.active < 0) return;
        const s = this.sliders[this.active];
        if (shift) {
            const dt = (x - this.drag_x) / this.mg.size[0] * FINE;
            this.setValue(s, s.fromNorm(s.toNorm(s.value) + dt));
        } else {
            this.setValue(s, this.valueAtX(s, x));
        }
        this.drag_x = x;
    }

    // The first click of a double-click already moved the value: undo it, then type
    dblclick() {
        if (this.editing || this.select_click || this.active < 0) return;
        this.setValue(this.sliders[this.active], this.value_before_click);
        this.startEdit(this.active);
    }

    idle() {
        this.hover = true;
    }

    idleout() {
        this.hover = false;
    }

    //-------------------------------- keyboard --------------------------------

    addHelper(list, cls, inlet_target) {
        const p = this.jsthis.patcher;
        const r = this.jsthis.box.rect;
        const obj = p.newdefault(r[0], r[1], cls);
        obj.hidden = 1;
        obj.varname = this.helper_prefix + Date.now() + "_" + (this.helper_count++);
        list.push(obj);
        if (inlet_target) p.connect(obj, 0, inlet_target, 0);
        return obj;
    }

    removeHelpers(list) {
        for (const obj of list) this.jsthis.patcher.remove(obj);
        list.length = 0;
    }

    // Helpers saved with the patch (saved while editing or selected)
    removeStaleHelpers() {
        const p = this.jsthis.patcher;
        let obj = p.firstobject;
        while (obj) {
            const next = obj.nextobject;
            if (obj.varname && obj.varname.indexOf(this.helper_prefix) === 0) p.remove(obj);
            obj = next;
        }
    }

    // The [key] chain exists exactly while editing or any slider is selected
    updateKeyHelpers() {
        if (!this.loaded) return;
        const want = this.editing || this.sliders.some((s) => s.selected);
        if (want && !this.key_helpers.length) {
            const pre = this.addHelper(this.key_helpers, "prepend key_in", this.jsthis.box);
            this.addHelper(this.key_helpers, "key", pre);
        } else if (!want && this.key_helpers.length) {
            this.removeHelpers(this.key_helpers);
        }
    }

    startEdit(i) {
        const s = this.sliders[i];
        this.editing = true;
        this.edit_index = i;
        this.edit_text = s.formatValue(s.value);
        this.edit_replace = true;

        this.updateKeyHelpers();
        const pre = this.addHelper(this.mouse_helpers, "prepend edit_mouse", this.jsthis.box);
        const mouse = this.addHelper(this.mouse_helpers, "mousestate", pre);
        mouse.message("poll");

        this.redraw();
    }

    // Validate: an unparsable text cancels
    endEdit(commit) {
        if (!this.editing) return;
        const s = this.sliders[this.edit_index];
        this.editing = false;
        this.edit_index = -1;
        this.removeHelpers(this.mouse_helpers);
        this.updateKeyHelpers();
        const v = parseFloat(this.edit_text);
        if (commit && s && !isNaN(v)) {
            this.setValue(s, v);
        } else {
            this.redraw();
        }
    }

    // key_in <ascii>: from the [key] helper
    keyIn(code) {
        if (this.editing) {
            this.editKey(code);
        } else {
            this.selectedKey(code);
        }
    }

    editKey(code) {
        if (code === KEY.enter || code === KEY.enter_pad) {
            this.endEdit(true);
            return;
        }
        if (code === KEY.escape) {
            this.endEdit(false);
            return;
        }
        if (code === KEY.backspace || code === KEY.delete) {
            this.edit_text = this.edit_replace ? "" : this.edit_text.slice(0, -1);
        } else {
            let c = String.fromCharCode(code);
            if (c === ",") c = ".";
            if (!/[0-9.\-]/.test(c)) return;
            this.edit_text = (this.edit_replace ? "" : this.edit_text) + c;
        }
        this.edit_replace = false;
        this.redraw();
    }

    // Shortcuts of the selected sliders (each one reacts)
    selectedKey(code) {
        const c = String.fromCharCode(code).toLowerCase();
        if (c !== KEY.random) return;
        for (const s of this.sliders) {
            if (s.selected) this.setValue(s, s.fromNorm(Math.random()));
        }
    }

    // edit_mouse <button>: from the [mousestate] helper, only while editing
    editMouse(button) {
        if (this.editing && button && !this.hover) this.endEdit(true);
    }
}

//------------------------------------ CONSTANTS -------------------------------
// (used by the classes at call time, so they can live down here)

var VIEW = {
    pad: 6,                           // text inset from the slider edges
    font: "Arial",
    font_size: 10,
    label_font: "Fira Code Medium",   // full font name: family + weight
    label_font_size: 10,
};

// Grayscale, dark
var COLOR = {
    bg: [0.10, 0.10, 0.10, 1.0],
    gap: [0.06, 0.06, 0.06, 1.0],
    fill: [0.30, 0.30, 0.30, 1.0],
    marker: [0.88, 0.88, 0.88, 1.0],
    center: [0.45, 0.45, 0.45, 1.0],
    text: [0.88, 0.88, 0.88, 1.0],
    dim: [0.60, 0.60, 0.60, 1.0],
    edit_bg: [0.0, 0.0, 0.0, 1.0],
    edit_border: [0.55, 0.55, 0.55, 1.0],
    edit_sel: [0.32, 0.32, 0.32, 1.0],
    select: [1.0, 1.0, 1.0, 1.0],
};

var FINE = 0.01;   // shift + drag: 10x slower

var KEY = {
    enter: 13,
    enter_pad: 3,
    escape: 27,
    backspace: 8,
    delete: 127,
    random: "r",
};

return {
    Slider: Slider,
    SliderPanel: SliderPanel,
    VIEW: VIEW,
    COLOR: COLOR,
};

})();
