// Toggle for v8ui (mgraphics), built on param_core.js
// Usage: [v8ui @filename param_toggle.js @arguments enable_global]

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

var core = require("param_core.js");

var INDICATOR_SIZE = 9;
var GAP = 7;

core.install(
  {
    name: "toggle",
    layout: "inline",
    defaults: { default: 0, interp: "thresh 0.5" },

    normalize: core.norm.bool,

    // Width of "indicator + text", based on the widest state so the layout never shifts.
    controlWidth: function (g) {
      var tw = Math.max(g.text_measure("ON")[0], g.text_measure("OFF")[0]);

      return INDICATOR_SIZE + GAP + tw;
    },

    drawControl: function (g, r, ctx) {
      var on = ctx.value === 1;
      var y = r.y + (r.h - INDICATOR_SIZE) / 2;

      if (on) {
        core.draw.setCol(ctx.col("ink"));
        g.rectangle(r.x, y, INDICATOR_SIZE, INDICATOR_SIZE);
        g.fill();
      } else {
        core.draw.setCol(ctx.col("muted"));
        g.set_line_width(1);
        g.rectangle(r.x + 0.5, y + 0.5, INDICATOR_SIZE - 1, INDICATOR_SIZE - 1);
        g.stroke();
      }

      core.draw.text(
        on ? "ON" : "OFF",
        r.x + INDICATOR_SIZE + GAP,
        r,
        ctx.col(on ? "ink" : "muted"),
      );
    },

    onClick: function (x, y, ctx) {
      ctx.set(ctx.value ? 0 : 1);
    },
  },
  this,
);
