// slider_group.js — a group of sliders described by a dict (v8ui object)
// (drawing and interaction: slider_core.js)
//
//   v8ui slider_group.js @dict sliders @group sim
//
// The dict describes every slider, keyed by name (the name is also its pattr name):
//   { "mutation": { "group": "sim", "min": 0, "max": 2, "bipolar": 0, "label": "mutation" }, ... }
// Missing fields: min 0, max 1, bipolar 0, label = the name ("null" = no label).
// The box draws the sliders of its group (all of them if @group is empty), stacked.
//
// Each slider has its own hidden [pattr <name>], created by the script and saved
// with the patch:  value change -> pattr (set)   /   pattr recall -> [prepend pattr_in <name>] -> slider
//
// For now a value change is posted to the console (no outlet).
// Mouse and keyboard: see slider_core.js.
//
// Messages: refresh (reread the dict).

autowatch = 1;
inlets = 1;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const core = require("slider_core.js");

// Captured at load: inner calls don't get `this` from Max
const jsthis = this;

const ROW_H = 16;
const GAP = 2;

let dict_value = "sliders";
let group_value = "";
let loaded = false;          // loadbang done: the box and the dict are usable
const pending_values = {};   // pattr recalls received before the dict was read

const panel = new core.SliderPanel({ jsthis: jsthis, mgraphics: mgraphics }, {
    rowHeight: ROW_H,
    gap: GAP,
    helperPrefix: "__slider_group_helper_",
    onChange: function (s, source) {
        if (source !== "pattr" && s.pattr) s.pattr.message("set", s.value);
        post(s.name + " " + s.formatValue(s.value) + "\n");
    },
});

function sliderNamed(name) {
    return panel.sliders.find((s) => s.name === name);
}

//------------------------------------ DICT ------------------------------------

// Read the dict, keep the sliders of the group. Sliders already there keep
// their value (clamped to their new range) and selection.
function loadDict() {
    let all = {};
    try {
        all = JSON.parse(new Dict(dict_value).stringify() || "{}");
    } catch (e) {
        post("slider_group.js: cannot read dict " + dict_value + "\n");
    }

    const list = [];
    for (const name of Object.keys(all)) {
        const d = all[name] || {};
        if (group_value !== "" && d.group !== group_value) continue;
        const s = new core.Slider(name, {
            min: d.min,
            max: d.max,
            bipolar: d.bipolar,
            label: d.label === undefined ? name : d.label,
        });
        const prev = sliderNamed(name);
        if (prev) {
            s.value = s.clampValue(prev.value);
            s.selected = prev.selected;
        } else if (pending_values[name] !== undefined) {
            s.value = s.clampValue(pending_values[name]);
        }
        delete pending_values[name];
        list.push(s);
    }

    panel.setSliders(list);
    // an empty dict may just not be filled yet (loadbang order): never drop pattrs then
    if (Object.keys(all).length) syncPattrs();
}

//------------------------------------ PATTR -----------------------------------
//
// One [pattr <name>] per slider (its scripting name is its pattr name) and one
// [prepend pattr_in <name>] (scripting name inPrefix() + name) wiring it back.
// Both are hidden and saved with the patch. Sliders that left the group lose theirs.

function inPrefix() {
    return "__slider_group_" + group_value + "_in_";
}

function syncPattrs() {
    if (!loaded) return;
    const p = jsthis.patcher;
    const r = jsthis.box.rect;
    const prefix = inPrefix();

    for (const s of panel.sliders) {
        let pattr = p.getnamed(s.name);
        if (!pattr) {
            pattr = p.newdefault(r[0], r[1], "pattr", s.name);
            pattr.hidden = 1;
            pattr.message("set", s.value);
        }
        let back = p.getnamed(prefix + s.name);
        if (!back) {
            back = p.newdefault(r[0], r[1], "prepend", "pattr_in", s.name);
            back.varname = prefix + s.name;
            back.hidden = 1;
            p.connect(pattr, 0, back, 0);
            p.connect(back, 0, jsthis.box, 0);
        }
        s.pattr = pattr;
    }

    // stale: sliders removed from the dict or moved to another group
    removePattrs(prefix, (name) => !!sliderNamed(name));
}

// Remove the pattr pairs of a group prefix, except the names `keep` accepts
function removePattrs(prefix, keep) {
    const p = jsthis.patcher;
    let obj = p.firstobject;
    while (obj) {
        const next = obj.nextobject;
        const v = obj.varname;
        if (v && v.indexOf(prefix) === 0 && !keep(v.slice(prefix.length))) {
            const pattr = p.getnamed(v.slice(prefix.length));
            if (pattr) p.remove(pattr);
            p.remove(obj);
        }
        obj = next;
    }
}

// pattr_in <name> <value>: a pattr recall
function pattr_in(name, v) {
    const s = sliderNamed(name);
    if (s) {
        panel.setValue(s, v, "pattr");
    } else {
        pending_values[name] = v;
    }
}

//------------------------------------ ATTRIBUTES ------------------------------

declareattribute("dict", "getattr_dict", "setattr_dict", 1);
declareattribute("group", "getattr_group", "setattr_group", 1);

function getattr_dict() { return dict_value; }
function getattr_group() { return group_value; }

function setattr_dict(v) {
    dict_value = v === undefined ? "" : String(v);
    if (loaded) loadDict();
}

// Changing the group of a box drops the pattrs of its old group
function setattr_group(v) {
    const g = v === undefined ? "" : String(v);
    if (loaded && g !== group_value) removePattrs(inPrefix(), () => false);
    group_value = g;
    if (loaded) loadDict();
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

// keyboard helpers go, pattrs stay
function notifydeleted() { panel.dispose(); }

//------------------------------------ MESSAGES --------------------------------

// refresh: reread the dict (after editing it, or after autowatch reloaded the script)
function refresh() {
    loaded = true;
    panel.ready();
    loadDict();
}

//------------------------------------ INIT ------------------------------------

// Box attributes are applied after the script loads: read the dict once they are known
function loadbang() {
    loaded = true;
    panel.ready();
    loadDict();
}
