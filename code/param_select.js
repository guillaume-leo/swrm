// Vertical list select for v8ui (mgraphics), built on param_core.js
// Usage : [v8ui @filename param_select.js @arguments id]
//
// Dict fields (all optional): items (list of texts, [] by default), interp ("thresh 0.5")
// + common fields: label, send, default (0), invisible
// Output: the selected index (int).
//
// One item per line. The object height decides how many items are visible:
// beyond that the list scrolls with the mouse wheel and shows a thin scroll thumb.
// Height needed to show everything: 20 (label) + number of items * ROW_H.

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

inlets = 1;
outlets = 1;

var core = require("param_core.js");

// ---------- settings ----------

var ROW_H = 18;
var MARKER = 9;
var MARKER_GAP = 7;
var SCROLL_W = 6;

// ---------- state ----------

var scroll = 0; // index of the first visible row
var hoverRow = -1;
var lastValue = -1;

// ---------- helpers ----------

function visibleRows(ctx) {
  var n = ctx.cfg.items.length;

  return Math.max(1, Math.min(n, Math.floor(ctx.rect.h / ROW_H)));
}

function clampScroll(ctx) {
  var n = ctx.cfg.items.length;

  scroll = Math.max(0, Math.min(Math.max(0, n - visibleRows(ctx)), scroll));
}

// Item index under (x, y), or -1.
function rowAt(x, y, ctx) {
  var r = ctx.rect;
  var n = ctx.cfg.items.length;

  if (n === 0) return -1;
  if (x < r.x || x > r.x + r.w) return -1;
  if (y < r.y) return -1;

  var i = Math.floor((y - r.y) / ROW_H);

  if (i < 0 || i >= visibleRows(ctx)) return -1;

  return scroll + i;
}

// ---------- widget ----------

core.install(
  {
    name: "select",
    layout: "stacked",
    defaults: { items: [], interp: "thresh 0.5" },

    fixConfig: function (c) {
      if (!Array.isArray(c.items)) c.items = [];

      c.items = c.items.map(function (it) {
        return String(it);
      });
    },

    normalize: function (v, cfg) {
      return core.norm.int(v, 0, Math.max(0, cfg.items.length - 1));
    },

    hitTest: function (x, y, ctx) {
      return rowAt(x, y, ctx) >= 0;
    },

    drawControl: function (g, r, ctx) {
      var items = ctx.cfg.items;
      var n = items.length;

      if (n === 0) return;

      var rows = visibleRows(ctx);

      clampScroll(ctx);

      // keep the selected item visible when the value changes
      if (ctx.value !== lastValue) {
        lastValue = ctx.value;

        if (ctx.value < scroll) scroll = ctx.value;
        else if (ctx.value >= scroll + rows) scroll = ctx.value - rows + 1;

        clampScroll(ctx);
      }

      var ink = ctx.col("ink");
      var muted = ctx.col("muted");
      var textW = r.w - MARKER - MARKER_GAP - (n > rows ? SCROLL_W : 0);

      for (var i = 0; i < rows; i++) {
        var idx = scroll + i;
        var ry = r.y + i * ROW_H;
        var rowRect = { x: r.x, y: ry, w: r.w, h: ROW_H };

        var sel = idx === ctx.value;
        var col = sel || idx === hoverRow ? ink : muted;
        var my = ry + (ROW_H - MARKER) / 2;

        core.draw.setCol(col);

        if (sel) {
          g.rectangle(r.x, my, MARKER, MARKER);
          g.fill();
        } else {
          g.set_line_width(1);
          g.rectangle(r.x + 0.5, my + 0.5, MARKER - 1, MARKER - 1);
          g.stroke();
        }

        core.draw.text(
          core.draw.truncate(items[idx], Math.max(0, textW)),
          r.x + MARKER + MARKER_GAP,
          rowRect,
          col,
        );
      }

      // scroll thumb
      if (n > rows) {
        var trackH = rows * ROW_H;
        var thumbH = Math.max(8, (trackH * rows) / n);
        var thumbY = r.y + ((trackH - thumbH) * scroll) / (n - rows);

        core.draw.setCol(muted);
        g.rectangle(r.x + r.w - 2, thumbY, 2, thumbH);
        g.fill();
      }
    },

    // ---------- interactions ----------

    onClick: function (x, y, ctx) {
      var idx = rowAt(x, y, ctx);

      if (idx >= 0) ctx.set(idx);
    },

    // scrub: dragging over the rows selects them
    onDrag: function (x, y, ctx, e) {
      if (!e.button) return;

      var idx = rowAt(x, y, ctx);

      if (idx >= 0) ctx.set(idx);
    },

    onMove: function (x, y, ctx) {
      var idx = rowAt(x, y, ctx);

      if (idx !== hoverRow) {
        hoverRow = idx;
        ctx.redraw();
      }
    },

    onLeave: function (ctx) {
      hoverRow = -1;
      ctx.redraw();
    },

    // one row per wheel event, only when the list does not fit
    onWheel: function (x, y, ctx, e) {
      var n = ctx.cfg.items.length;
      var rows = visibleRows(ctx);

      if (n <= rows || !e.dy) return;

      scroll += e.dy > 0 ? -1 : 1;
      clampScroll(ctx);

      hoverRow = rowAt(x, y, ctx);
      ctx.redraw();
    },
  },
  this,
);
