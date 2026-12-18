{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 0,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 34.0, 77.0, 1501.0, 921.0 ],
        "boxes": [
            {
                "box": {
                    "format": 6,
                    "id": "obj-15",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 477.0, 116.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 398.0, 108.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 405.0, 153.0, 52.0, 22.0 ],
                    "text": "store $1"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 327.0, 225.0, 56.0, 22.0 ],
                    "restore": {
                        "mutation": [ 0 ]
                    },
                    "restore_extra": {
                        "mutation": {
                            "id": "obj-1"
                        }
                    },
                    "text": "autopattr",
                    "varname": "u289002150"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 176.0, 250.0, 50.0, 36.0 ],
                    "text": "mutation 0"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 184.0, 206.0, 34.0, 22.0 ],
                    "text": "r sim"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 402.0, 189.0, 73.0, 22.0 ],
                    "saved_object_attributes": {
                        "client_rect": [ 100, 134, 483, 496 ],
                        "parameter_enable": 0,
                        "parameter_mappable": 0,
                        "storage_rect": [ 583, 69, 1034, 197 ]
                    },
                    "text": "pattrstorage",
                    "varname": "u605002061"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "dictionary", "", "", "", "" ],
                    "patching_rect": [ 622.0, 156.0, 103.0, 22.0 ],
                    "saved_object_attributes": {
                        "legacy": 0,
                        "parameter_enable": 0,
                        "parameter_mappable": 0
                    },
                    "text": "dict param_config"
                }
            },
            {
                "box": {
                    "embed": 1,
                    "filename": "none",
                    "id": "obj-1",
                    "jsarguments": [ "mutation" ],
                    "maxclass": "v8ui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 66.0, 78.0, 243.0, 33.0 ],
                    "textfile": {
                        "text": "// Minimal slider for v8ui (mgraphics)\n// Usage : [v8ui @filename slider.js @arguments n_cohorts]\n// The ID (first argument) is looked up in the CONFIG_DICT dict:\n// { \"data\": [ { \"id\": \"...\", \"label\": \"...\", \"min\": 0, \"max\": 1, \"send\": [\"recv\", \"msg\"] } ] }\n\nmgraphics.init();\nmgraphics.relative_coords = 0;\nmgraphics.autofill = 0;\n\ninlets = 1;\noutlets = 1;\n\n// ---------- settings ----------\nvar CONFIG_DICT = \"param_config\";   // name of the config dict\nvar FONT = \"Fira Mono\";            // monospace (ex: \"Menlo\", \"Consolas\", \"JetBrains Mono\")\nvar FONT_SIZE = 10;\nvar VALUE_W = 64;                    // width of the value zone (px)\nvar PAD = 6;\nvar FINE = 0.01;                      // drag factor when shift is held\nvar WHEEL_STEP = -0.01;                // fraction of (max-min) per scroll tick (negative = reversed direction)\nvar WHEEL_FINE = 0.1;                  // scroll factor when shift is held\n\n// ---------- state ----------\nvar ID = jsarguments.length > 1 ? String(jsarguments[1]) : null;\nvar label = ID || \"slider\";\nvar vmin = 0;\nvar vmax = 1;\nvar sendTo = null;                   // [\"receiver\", \"message\"]\nvar value = 0;\n\nvar selected = false;\nvar editing = false;\nvar buf = \"\";\nvar mode = null;                     // \"slider\" | \"value\" | null\nvar lastX = 0, lastY = 0;\n\nvar w = 100, h = 40;\n\n// ---------- throttled redraw (min 30 ms between repaints) ----------\nvar REDRAW_MS = 30;\nvar redrawPending = false;\nfunction requestRedraw() {\n    if (redrawPending) return;\n    redrawPending = true;\n    setTimeout(function () {\n        redrawPending = false;\n        mgraphics.redraw();\n    }, REDRAW_MS);\n}\n\n// ---------- config ----------\nfunction loadConfig() {\n    if (!ID) return;\n    try {\n        var d = new Dict(CONFIG_DICT);\n        var cfg = JSON.parse(d.stringify());\n        var list = cfg.data || [];\n        for (var i = 0; i < list.length; i++) {\n            if (list[i].id === ID) {\n                var c = list[i];\n                label = c.label !== undefined ? c.label : ID;\n                vmin = c.min !== undefined ? c.min : 0;\n                vmax = c.max !== undefined ? c.max : 1;\n                sendTo = c.send || null;\n                value = Math.max(vmin, Math.min(vmax, value));\n                requestRedraw();\n                return;\n            }\n        }\n        error(\"slider: id '\" + ID + \"' not found in dict '\" + CONFIG_DICT + \"'\\n\");\n    } catch (e) {\n        error(\"slider: could not read dict '\" + CONFIG_DICT + \"' (\" + e + \")\\n\");\n    }\n}\n// scripting name = ID (required for autopattr / pattrstorage)\nvar varnameSet = false;\nfunction ensureVarname() {\n    if (varnameSet || !ID) return;\n    try {\n        if (this.box.varname !== ID) this.box.varname = ID;\n        varnameSet = true;\n    } catch (e) { /* object not ready yet, retry later */ }\n}\n\nloadConfig();\nensureVarname();\nfunction loadbang() { ensureVarname(); loadConfig(); }\nfunction reload() { varnameSet = false; ensureVarname(); loadConfig(); }\n\n// ---------- output ----------\nfunction sendOut() {\n    outlet(0, value);\n    if (sendTo && sendTo.length >= 2) messnamed(sendTo[0], sendTo[1], value);\n    else if (sendTo && sendTo.length === 1) messnamed(sendTo[0], value);\n}\n\nfunction userSet(v) {\n    value = v;\n    sendOut();\n    notifyclients();\n    requestRedraw();\n}\n\n// ---------- pattr / pattrstorage ----------\nfunction getvalueof() { return value; }\nfunction setvalueof(v) {\n    value = Number(v);\n    sendOut();\n    requestRedraw();\n}\n\n// ---------- messages from the patch ----------\nfunction msg_float(v) { userSet(v); }\nfunction msg_int(v) { userSet(v); }\n\n// ---------- drawing ----------\nfunction trackRect() {\n    return { x: PAD, y: h * 0.68, w: Math.max(1, w - VALUE_W - PAD * 3), h: 3 };\n}\n\nvar MAX_DECIMALS = 6;   // max displayed precision (trailing zeros are trimmed)\nfunction fmt(v) {\n    var t = v.toFixed(MAX_DECIMALS);\n    if (t.indexOf(\".\") !== -1) t = t.replace(/0+$/, \"\").replace(/\\.$/, \"\");\n    return t === \"-0\" ? \"0\" : t;\n}\n\nfunction paint() {\n    ensureVarname();\n    w = mgraphics.size[0];\n    h = mgraphics.size[1];\n    var t = trackRect();\n    var norm = Math.max(0, Math.min(1, (value - vmin) / (vmax - vmin)));\n\n    // background\n    mgraphics.set_source_rgba(0.04, 0.04, 0.04, 1);\n    mgraphics.rectangle(0, 0, w, h);\n    mgraphics.fill();\n\n    // outline\n    mgraphics.set_line_width(1);\n    if (selected) mgraphics.set_source_rgba(0.85, 0.85, 0.85, 1);\n    else mgraphics.set_source_rgba(0.2, 0.2, 0.2, 1);\n    mgraphics.rectangle(0.5, 0.5, w - 1, h - 1);\n    mgraphics.stroke();\n\n    mgraphics.select_font_face(FONT);\n    mgraphics.set_font_size(FONT_SIZE);\n\n    // label\n    if (selected) mgraphics.set_source_rgba(0.85, 0.85, 0.85, 1);\n    else mgraphics.set_source_rgba(0.55, 0.55, 0.55, 1);\n    mgraphics.move_to(PAD, FONT_SIZE + 3);\n    mgraphics.show_text(String(label));\n\n    // track\n    mgraphics.set_source_rgba(0.22, 0.22, 0.22, 1);\n    mgraphics.rectangle(t.x, t.y - t.h / 2, t.w, t.h);\n    mgraphics.fill();\n\n    // fill (no thumb)\n    if (selected) mgraphics.set_source_rgba(1, 1, 1, 1);\n    else mgraphics.set_source_rgba(0.7, 0.7, 0.7, 1);\n    mgraphics.rectangle(t.x, t.y - t.h / 2, t.w * norm, t.h);\n    mgraphics.fill();\n\n    // value (left-aligned at a fixed x)\n    var txt = editing ? buf + \"_\" : fmt(value);\n    if (editing) mgraphics.set_source_rgba(1, 1, 1, 1);\n    else if (selected) mgraphics.set_source_rgba(0.9, 0.9, 0.9, 1);\n    else mgraphics.set_source_rgba(0.7, 0.7, 0.7, 1);\n    mgraphics.move_to(w - VALUE_W - PAD, t.y + FONT_SIZE / 2 - 1);   // left-aligned: fixed x\n    mgraphics.show_text(txt);\n}\n\n// ---------- mouse ----------\nfunction inValueZone(x) { return x >= w - VALUE_W - PAD; }\n\nfunction onclick(x, y) {\n    stopInertia();\n    if (editing && !inValueZone(x)) commitEdit();\n    selected = true;\n    lastX = x;\n    lastY = y;\n    mode = inValueZone(x) ? \"value\" : \"slider\";\n    requestRedraw();\n}\n\nfunction ondrag(x, y, button, mod1, shift) {\n    if (!button) { mode = null; return; }\n    var dx = x - lastX;\n    var dy = y - lastY;\n    lastX = x;\n    lastY = y;\n    if (editing) return;\n\n    var k = shift ? FINE : 1;\n    if (mode === \"slider\") {\n        // relative and BOUNDED between vmin and vmax\n        var t = trackRect();\n        var v = value + (dx / t.w) * (vmax - vmin) * k;\n        userSet(Math.max(vmin, Math.min(vmax, v)));\n    } else if (mode === \"value\") {\n        // relative and UNBOUNDED: drag up = +\n        userSet(value + (-dy / 200) * (vmax - vmin) * k);\n    }\n}\n\n// ---------- scroll (with inertia) ----------\nvar INERTIA = true;                    // false = no inertia\nvar INERTIA_DECAY = 0.85;              // 0 = none, 0.95 = very long\nvar TICK_MS = 16;\nvar vel = 0;                           // remaining displacement to apply\nvar velBounded = true;\nvar tickTimer = null;\n\nfunction stopInertia() {\n    vel = 0;\n    if (tickTimer !== null) { clearTimeout(tickTimer); tickTimer = null; }\n}\n\nfunction applyDelta(dv, bounded) {\n    var v = value + dv;\n    if (bounded) {\n        var c = Math.max(vmin, Math.min(vmax, v));\n        if (c !== v) vel = 0;          // hit a bound: cut the momentum\n        v = c;\n    }\n    userSet(v);\n}\n\nfunction tick() {\n    tickTimer = null;\n    if (!selected || editing) { vel = 0; return; }\n    // the steps sum to vel: total distance is the same as without inertia\n    var step = vel * (1 - INERTIA_DECAY);\n    vel -= step;\n    applyDelta(step, velBounded);\n    if (Math.abs(vel) > Math.abs(vmax - vmin) * 1e-6) tickTimer = setTimeout(tick, TICK_MS);\n    else vel = 0;\n}\n\nfunction onwheel(x, y, scrollx, scrolly, mod1, shift) {\n    if (!selected || editing) return;\n    // with shift, macOS often turns vertical scroll into horizontal\n    var d = scrolly !== 0 ? scrolly : scrollx;\n    if (!d) return;\n\n    var k = shift ? WHEEL_FINE : 1;\n    var dv = d * WHEEL_STEP * (vmax - vmin) * k;\n    var bounded = !inValueZone(x);     // over the value zone: unbounded\n\n    if (!INERTIA) { applyDelta(dv, bounded); return; }\n\n    velBounded = bounded;\n    vel += dv;\n    if (tickTimer === null) tickTimer = setTimeout(tick, TICK_MS);\n}\n\n// ---------- focus ----------\nfunction onfocus() {\n    selected = true;\n    requestRedraw();\n}\n\nfunction onblur() {\n    stopInertia();\n    if (editing) commitEdit();\n    selected = false;\n    mode = null;\n    requestRedraw();\n}\n\n// ---------- keyboard ----------\nfunction commitEdit() {\n    var v = parseFloat(buf);\n    editing = false;\n    buf = \"\";\n    if (!isNaN(v)) userSet(v);\n    else requestRedraw();\n}\n\nfunction cancelEdit() {\n    editing = false;\n    buf = \"\";\n    requestRedraw();\n}\n\nfunction onkeydown(keycode, textcharacter) {\n    if (!selected) return 0;\n\n    var c = textcharacter > 0 ? String.fromCharCode(textcharacter) : \"\";\n    var isNumChar = \"0123456789.-\".indexOf(c) !== -1 && c !== \"\";\n\n    if (!editing) {\n        // typing a numeric character starts the edit\n        if (isNumChar) {\n            editing = true;\n            buf = c;\n            requestRedraw();\n            return 1;\n        }\n        return 0;\n    }\n\n    if (keycode === 13 || textcharacter === 13 || textcharacter === 10) {   // enter\n        commitEdit();\n        return 1;\n    }\n    if (keycode === 27 || textcharacter === 27) {                           // escape\n        cancelEdit();\n        return 1;\n    }\n    if (keycode === 8 || textcharacter === 8 || textcharacter === 127) {    // backspace\n        buf = buf.slice(0, -1);\n        if (buf === \"\") editing = false;\n        requestRedraw();\n        return 1;\n    }\n    if (isNumChar) {\n        buf += c;\n        requestRedraw();\n    }\n    return 1;   // swallow other keys while editing\n}",
                        "filename": "none",
                        "flags": 0,
                        "embed": 1,
                        "autowatch": 1
                    },
                    "varname": "mutation"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 1 ],
                    "source": [ "obj-6", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}