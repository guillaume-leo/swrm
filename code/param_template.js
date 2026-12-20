// Template for a new widget (copy to param_<name>.js and edit)
// Usage : [v8ui @filename param_template.js @arguments my_id]
//
// This example is a "counter": a click adds 1 (wraps at "steps"), shift-click subtracts.
// Dict fields: steps (4) + common fields (label, send, default, invisible, interp).

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

var core = require("param_core.js");

// ---------- widget-specific state (one instance per v8ui, so plain globals are fine) ----------

// ---------- widget ----------

core.install(
  {
    // Required
    name: "counter", // used in error messages
    drawControl: function (g, r, ctx) {
      // r = rectangle allocated to the control (the core already drew background,
      // hover corners and label). Colors: ctx.col("ink" | "muted" | "track" | "white" | "edit").
      var txt = ctx.value + " / " + (ctx.cfg.steps - 1);

      core.draw.text(txt, r.x, r, core.draw.mixCol(ctx.col("muted"), ctx.col("ink"), ctx.hover));
    },

    // Optional
    layout: "stacked", // "stacked" (label above) or "inline" (label left, needs controlWidth)
    defaults: { steps: 4, interp: "thresh 0.5" }, // widget defaults, overridden by the dict

    fixConfig: function (c) {
      // sanitize the merged config (dict + defaults)
      c.steps = Math.max(1, Math.round(Number(c.steps)) || 4);
    },

    normalize: function (v, cfg) {
      // every incoming value (messages, pattr, user) goes through here
      return core.norm.int(v, 0, cfg.steps - 1);
    },

    controlHeight: function () {
      return 20; // stacked only; default = the whole zone under the label
    },

    onClick: function (x, y, ctx, e) {
      var n = ctx.cfg.steps;

      ctx.set((ctx.value + (e.shift ? n - 1 : 1)) % n);
    },

    // Other optional hooks (see param_widgets.md):
    // controlWidth(g, cfg, ctx)   inline layout: width wanted by the control
    // hitTest(x, y, ctx)          true over interactive areas (hand cursor)
    // onDrag / onWheel / onKey / onMove / onDblClick
    // onLeave(ctx) / onBlur(ctx) / onResize(w, h, ctx)
    // onValue(v, source)          value changed from outside ("msg", "set", "pattr", "config")
  },
  this,
);
