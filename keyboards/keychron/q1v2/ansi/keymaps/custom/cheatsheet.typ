#set page(
  paper: "a4",
  margin: (x: 14mm, top: 7.5mm, bottom: 7.5mm),
  fill: white,
)

#set text(
  font: ("Liberation Sans", "DejaVu Sans"),
  size: 7.5pt,
  fill: rgb("#0f172a"),
)

#show raw: set text(
  font: ("Liberation Mono", "DejaVu Sans Mono"),
  size: 6.1pt,
)

// Color palette (print-friendly, high contrast)
#let c-ink       = rgb("#0f172a")
#let c-muted     = rgb("#64748b")
#let c-frame-bg  = rgb("#f1f5f9")
#let c-frame-bd  = rgb("#cbd5e1")

// Key styles: (bg, border, fg, sub-fg)
#let styles = (
  std:     (bg: rgb("#ffffff"), bd: rgb("#cbd5e1"), fg: rgb("#0f172a"), sub: rgb("#64748b")),
  mod:     (bg: rgb("#e2e8f0"), bd: rgb("#94a3b8"), fg: rgb("#1e293b"), sub: rgb("#475569")),
  layer:   (bg: rgb("#e0e7ff"), bd: rgb("#6366f1"), fg: rgb("#312e81"), sub: rgb("#4338ca")),
  special: (bg: rgb("#fef3c7"), bd: rgb("#d97706"), fg: rgb("#78350f"), sub: rgb("#b45309")),
  move:    (bg: rgb("#ccfbf1"), bd: rgb("#0d9488"), fg: rgb("#115e59"), sub: rgb("#0f766e")),
  click:   (bg: rgb("#e0f2fe"), bd: rgb("#0284c7"), fg: rgb("#0c4a6e"), sub: rgb("#0369a1")),
  media:   (bg: rgb("#f3e8ff"), bd: rgb("#9333ea"), fg: rgb("#581c87"), sub: rgb("#7e22ce")),
  nav:     (bg: rgb("#dcfce7"), bd: rgb("#16a34a"), fg: rgb("#14532d"), sub: rgb("#15803d")),
  boot:    (bg: rgb("#fee2e2"), bd: rgb("#dc2626"), fg: rgb("#7f1d1d"), sub: rgb("#b91c1c")),
  trans:   (bg: rgb("#f8fafc"), bd: rgb("#94a3b8"), fg: rgb("#475569"), sub: rgb("#64748b")),
  blank:   (bg: rgb("#f8fafc"), bd: rgb("#e2e8f0"), fg: rgb("#cbd5e1"), sub: rgb("#94a3b8")),
)

// Physical geometry of Keychron Q1 v2 ANSI (LAYOUT_ansi_82, 82 keys)
// Each entry: (x, y, w, physical-label)
#let geom = (
  // Row 0 (15 keys)
  (0,     0,    1,    "Esc"),
  (1.25,  0,    1,    "F1"),
  (2.25,  0,    1,    "F2"),
  (3.25,  0,    1,    "F3"),
  (4.25,  0,    1,    "F4"),
  (5.5,   0,    1,    "F5"),
  (6.5,   0,    1,    "F6"),
  (7.5,   0,    1,    "F7"),
  (8.5,   0,    1,    "F8"),
  (9.75,  0,    1,    "F9"),
  (10.75, 0,    1,    "F10"),
  (11.75, 0,    1,    "F11"),
  (12.75, 0,    1,    "F12"),
  (14,    0,    1,    "Del"),
  (15.25, 0,    1,    "Ins"),

  // Row 1 (15 keys)
  (0,     1.25, 1,    "`"),
  (1,     1.25, 1,    "1"),
  (2,     1.25, 1,    "2"),
  (3,     1.25, 1,    "3"),
  (4,     1.25, 1,    "4"),
  (5,     1.25, 1,    "5"),
  (6,     1.25, 1,    "6"),
  (7,     1.25, 1,    "7"),
  (8,     1.25, 1,    "8"),
  (9,     1.25, 1,    "9"),
  (10,    1.25, 1,    "0"),
  (11,    1.25, 1,    "-"),
  (12,    1.25, 1,    "="),
  (13,    1.25, 2,    "Bksp"),
  (15.25, 1.25, 1,    "PgUp"),

  // Row 2 (15 keys)
  (0,     2.25, 1.5,  "Tab"),
  (1.5,   2.25, 1,    "Q"),
  (2.5,   2.25, 1,    "W"),
  (3.5,   2.25, 1,    "E"),
  (4.5,   2.25, 1,    "R"),
  (5.5,   2.25, 1,    "T"),
  (6.5,   2.25, 1,    "Y"),
  (7.5,   2.25, 1,    "U"),
  (8.5,   2.25, 1,    "I"),
  (9.5,   2.25, 1,    "O"),
  (10.5,  2.25, 1,    "P"),
  (11.5,  2.25, 1,    "["),
  (12.5,  2.25, 1,    "]"),
  (13.5,  2.25, 1.5,  "\\"),
  (15.25, 2.25, 1,    "PgDn"),

  // Row 3 (14 keys)
  (0,     3.25, 1.75, "Caps"),
  (1.75,  3.25, 1,    "A"),
  (2.75,  3.25, 1,    "S"),
  (3.75,  3.25, 1,    "D"),
  (4.75,  3.25, 1,    "F"),
  (5.75,  3.25, 1,    "G"),
  (6.75,  3.25, 1,    "H"),
  (7.75,  3.25, 1,    "J"),
  (8.75,  3.25, 1,    "K"),
  (9.75,  3.25, 1,    "L"),
  (10.75, 3.25, 1,    ";"),
  (11.75, 3.25, 1,    "'"),
  (12.75, 3.25, 2.25, "Enter"),
  (15.25, 3.25, 1,    "Home"),

  // Row 4 (13 keys)
  (0,     4.25, 2.25, "LShift"),
  (2.25,  4.25, 1,    "Z"),
  (3.25,  4.25, 1,    "X"),
  (4.25,  4.25, 1,    "C"),
  (5.25,  4.25, 1,    "V"),
  (6.25,  4.25, 1,    "B"),
  (7.25,  4.25, 1,    "N"),
  (8.25,  4.25, 1,    "M"),
  (9.25,  4.25, 1,    ","),
  (10.25, 4.25, 1,    "."),
  (11.25, 4.25, 1,    "/"),
  (12.25, 4.25, 1.75, "RShift"),
  (14.25, 4.5,  1,    "↑"),

  // Row 5 (10 keys)
  (0,     5.25, 1.25, "LCtrl"),
  (1.25,  5.25, 1.25, "LGui"),
  (2.5,   5.25, 1.25, "LAlt"),
  (3.75,  5.25, 6.25, "Space"),
  (10,    5.25, 1,    "RAlt"),
  (11,    5.25, 1,    "Fn"),
  (12,    5.25, 1,    "RCtrl"),
  (13.25, 5.5,  1,    "←"),
  (14.25, 5.5,  1,    "↓"),
  (15.25, 5.5,  1,    "→"),
)

// Helper constructors for key definitions: (main, sub, kind)
#let k(main, sub: "", kind: "std") = (main: main, sub: sub, kind: kind)
#let km(main, sub: "") = k(main, sub: sub, kind: "mod")
#let kl(main, sub: "") = k(main, sub: sub, kind: "layer")
#let ks(main, sub: "") = k(main, sub: sub, kind: "special")
#let kv(main, sub: "") = k(main, sub: sub, kind: "move")
#let kc(main, sub: "") = k(main, sub: sub, kind: "click")
#let kmd(main, sub: "") = k(main, sub: sub, kind: "media")
#let kn(main, sub: "") = k(main, sub: sub, kind: "nav")
#let kb(main, sub: "") = k(main, sub: sub, kind: "boot")
#let kt(base) = k("▽", sub: base, kind: "trans")
#let kx = k("", sub: "", kind: "blank")

// Layer 0: BASE
#let layer-base = (
  // Row 0
  km("Esc"), k("F1"), k("F2"), k("F3"), k("F4"), k("F5"), k("F6"), k("F7"), k("F8"), k("F9"), k("F10"), k("F11"), k("F12"), km("Del"), kn("Ins"),
  // Row 1
  k("` ~"), k("1"), k("2"), k("3"), k("4"), k("5"), k("6"), k("7"), k("8"), k("9"), k("0"), k("- _"), k("= +"), km("Backspace"), kn("PgUp"),
  // Row 2
  km("Tab"), k("Q"), k("W"), k("E"), k("R"), k("T"), k("Y"), k("U"), k("I"), k("O"), k("P"), k("["), k("]"), k("\\ |"), kn("PgDn"),
  // Row 3
  kl("Esc", sub: "hold: MOUSE"), k("A"), k("S"), k("D"), k("F"), k("G"), k("H"), k("J"), k("K"), k("L"), k(";"), k("'"), km("Enter"), ks("Home", sub: "2× End"),
  // Row 4
  km("LShift"), k("Z"), k("X"), k("C"), k("V"), k("B"), k("N"), k("M"), k(","), k("."), k("/"), km("RShift"), kn("↑"),
  // Row 5
  km("LCtrl"), km("LGui"), km("LAlt"), k("Space"), km("RAlt"), kl("Fn", sub: "1-shot"), km("RCtrl"), kn("←"), kn("↓"), kn("→"),
)

// Layer 1: MOUSE
#let layer-mouse = (
  // Row 0
  kl("BASE", sub: "exit"), kt("F1"), kt("F2"), kt("F3"), kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx,
  // Row 1
  kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx,
  // Row 2
  kx, kc("Back", sub: "Btn 4"), kv("Scr ↑", sub: "Whl Up"), kc("Fwd", sub: "Btn 5"), kc("Mid", sub: "Btn 3"), kx, kx, kx, kx, kx, kx, kx, kx, kx, kx,
  // Row 3
  kx, kc("Left", sub: "Btn 1"), kv("Scr ↓", sub: "Whl Dn"), kc("Right", sub: "Btn 2"), ks("Slow", sub: "330 px/s"), ks("Fast", sub: "ACL2"), kv("←", sub: "Mouse"), kv("↓", sub: "Mouse"), kv("↑", sub: "Mouse"), kv("→", sub: "Mouse"), kx, kc("Mid", sub: "Btn 3"), kc("Middle Click", sub: "Btn 3"), kx,
  // Row 4
  kt("LShift"), kx, kx, kx, kx, kx, kv("Scr ↓", sub: "Whl Dn"), kv("Scr ↑", sub: "Whl Up"), kc("Back", sub: "Btn 4"), kc("Fwd", sub: "Btn 5"), kc("Right", sub: "Btn 2"), kc("Left", sub: "Btn 1"), kv("↑", sub: "Mouse"),
  // Row 5
  kt("LCtrl"), kt("LGui"), kc("Right", sub: "Btn 2"), kc("Left Click", sub: "Btn 1"), kc("Right", sub: "Btn 2"), kt("Fn"), kx, kv("←", sub: "Mouse"), kv("↓", sub: "Mouse"), kv("→", sub: "Mouse"),
)

// Layer 2: FN
#let layer-fn = (
  // Row 0
  kb("BOOT", sub: "DFU"), kl("BASE", sub: "toggle"), kl("MOUSE", sub: "toggle"), kl("FN", sub: "toggle"), kx, kn("NKRO", sub: "On"), kn("NKRO", sub: "Off"), kmd("Prev", sub: "Track"), kmd("Play", sub: "Pause"), kmd("Next", sub: "Track"), kmd("Mute"), kmd("Vol -"), kmd("Vol +"), kx, kn("PrtSc", sub: "SysRq"),
  // Row 1
  kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kn("Pause"),
  // Row 2
  kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kn("ScrLk"),
  // Row 3
  kn("Caps Lock"), kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kn("End"),
  // Row 4
  kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kx, kn("PgUp"),
  // Row 5
  kx, kx, kt("LAlt"), kx, kx, kx, kx, kn("Home"), kn("PgDn"), kn("End"),
)

#let render-layer(title, badge, subtitle, keys, show-ghost: false) = {
  let u = 9.75mm
  let gap = 0.78mm
  let pad = 1.7mm
  let board-w = 16.25 * u + 2 * pad
  let board-h = 6.5 * u + 2 * pad

  block(width: 100%, breakable: false, above: 0pt, below: 2.2mm)[
    // Layer Header
    #align(center)[
      #box(width: board-w)[
        #grid(
          columns: (auto, 1fr),
          align: (left + horizon, right + horizon),
          gutter: 6pt,
          [
            #box(
              fill: rgb("#1e293b"),
              inset: (x: 4.5pt, y: 1.8pt),
              radius: 2pt,
            )[#text(fill: white, weight: "bold", size: 6.5pt)[#badge]]
            #h(4pt)
            #text(weight: "bold", size: 8.6pt, fill: c-ink)[#title]
          ],
          text(size: 6.2pt, fill: c-muted)[#subtitle]
        )
      ]
    ]
    #v(1.2mm)
    // Keyboard chassis
    #align(center)[
      #box(
        width: board-w,
        height: board-h,
        fill: c-frame-bg,
        stroke: 0.7pt + c-frame-bd,
        radius: 2.8mm,
      )[
        #for i in range(geom.len()) {
          let (gx, gy, gw, phys) = geom.at(i)
          let kd = keys.at(i)
          let st = styles.at(kd.kind)
          let kw = gw * u - gap
          let kh = u - gap
          let px = pad + gx * u + gap / 2
          let py = pad + gy * u + gap / 2

          let stroke-style = if kd.kind == "trans" {
            (paint: st.bd, thickness: 0.55pt, dash: "densely-dashed")
          } else if kd.kind == "blank" {
            (paint: st.bd, thickness: 0.45pt)
          } else {
            (paint: st.bd, thickness: 0.65pt)
          }

          let main-size = if kd.main in ("←", "↓", "↑", "→") {
            7.6pt
          } else if kd.main.len() > 7 {
            5.5pt
          } else if kd.main.len() > 4 {
            5.8pt
          } else {
            6.5pt
          }

          place(
            top + left,
            dx: px,
            dy: py,
            box(
              width: kw,
              height: kh,
              fill: st.bg,
              stroke: stroke-style,
              radius: 1.25mm,
              clip: true,
            )[
              // Ghost physical key legend on overlay layers
              #if show-ghost {
                place(
                  top + left,
                  dx: 0.9mm,
                  dy: 0.55mm,
                  text(
                    size: 4.3pt,
                    weight: "medium",
                    fill: if kd.kind == "blank" { rgb("#94a3b8") } else { st.sub.lighten(12%) },
                  )[#phys]
                )
              }

              // Main + Sub label
              #if kd.kind != "blank" {
                let y-shift = if show-ghost { 0.85mm } else { 0mm }
                align(center + horizon)[
                  #move(dy: y-shift)[
                    #stack(
                      dir: ttb,
                      spacing: 0.5mm,
                      text(
                        size: main-size,
                        weight: if kd.kind == "trans" { "regular" } else { "bold" },
                        fill: st.fg,
                      )[#kd.main],
                      if kd.sub != "" {
                        text(
                          size: 4.4pt,
                          weight: "medium",
                          fill: st.sub,
                        )[#kd.sub]
                      }
                    )
                  ]
                ]
              }
            ]
          )
        }
      ]
    ]
  ]
}

#let swatch(label, kind) = {
  let st = styles.at(kind)
  box(inset: (right: 4.5pt))[
    #box(
      width: 6pt,
      height: 6pt,
      fill: st.bg,
      stroke: if kind == "trans" { (paint: st.bd, thickness: 0.5pt, dash: "densely-dashed") } else { 0.6pt + st.bd },
      radius: 1.2pt,
      baseline: 15%,
    )
    #h(1.8pt)
    #text(size: 6.2pt, fill: c-muted)[#label]
  ]
}

// ============================================================================
// HEADER
// ============================================================================
#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  [
    #text(size: 12.5pt, weight: "bold", fill: c-ink)[Keychron Q1 v2 ANSI — Custom QMK Cheatsheet]
  ],
  [
    #text(size: 6.6pt, fill: c-muted, font: ("Liberation Mono", "DejaVu Sans Mono"))[keychron/q1v2/ansi : custom]
  ]
)
#v(1mm)
#line(length: 100%, stroke: 0.6pt + c-frame-bd)
#v(1.5mm)

// Color legend bar
#align(center)[
  #swatch("Layer / Hold", "layer")
  #swatch("Tap Dance / Speed", "special")
  #swatch("Cursor & Scroll", "move")
  #swatch("Mouse Click", "click")
  #swatch("Media", "media")
  #swatch("Nav / System", "nav")
  #swatch("Bootloader", "boot")
  #swatch("Pass-through (▽)", "trans")
  #swatch("Blocked", "blank")
]
#v(2.2mm)

// ============================================================================
// THREE KEYBOARD LAYERS
// ============================================================================
#render-layer(
  "BASE Layer",
  "LAYER 0",
  "Default typing layer · Hold Caps for MOUSE · Tap Caps for Esc · Double-tap Home for End",
  layer-base,
  show-ghost: false,
)

#render-layer(
  "MOUSE Layer",
  "LAYER 1",
  "Hold Caps (momentary) or Fn → F2 (toggle) · Esc returns to BASE · Corner labels show physical keys",
  layer-mouse,
  show-ghost: true,
)

#render-layer(
  "FN Layer",
  "LAYER 2",
  "Tap Fn (one-shot for next key) or hold Fn · Fn → F3 locks layer · LAlt passes through for Magic SysRq",
  layer-fn,
  show-ghost: true,
)

// ============================================================================
// QUICK REFERENCE FOOTER (3-COLUMN CARDS)
// ============================================================================
#v(0.5mm)
#let card(title, body) = box(
  width: 100%,
  height: 31.5mm,
  fill: rgb("#f8fafc"),
  stroke: 0.6pt + c-frame-bd,
  radius: 2mm,
  inset: (x: 6pt, y: 5pt),
)[
  #text(weight: "bold", size: 7.0pt, fill: c-ink)[#title]
  #v(1.8pt)
  #set text(size: 6.0pt, fill: rgb("#334155"))
  #set par(leading: 0.49em)
  #body
]

#grid(
  columns: (1.08fr, 1.14fr, 0.96fr),
  gutter: 2.8mm,
  card("Key Combos & Layer Tips")[
    *One-shot Fn:* Tap `Fn`, then tap any `FN` key (e.g. `Fn`, `Caps` toggles Caps Lock). Holding `Fn` also works.\
    *Magic SysRq (Linux):* Hold `LAlt`, tap `Fn`, tap `Ins` (`PrtSc`), then keep holding `LAlt` and type `R E I S U B`.\
    *DFU Bootloader:* Press `Fn` + `Esc` (or hold `Esc` while plugging in USB).\
    *Escape Hatch:* Press `Esc` on `MOUSE` to return to `BASE`.
  ],
  card("Mouse & Tap Dance Tuning")[
    *Precision Mode:* Hold `F` (`MS_ACL0`) while moving cursor (`H J K L` or arrows) for slow speed (\~330 px/s).\
    *Fast Mode:* Hold `G` (`MS_ACL2`) to speed up cursor.\
    *Modifiers in Mouse:* `LShift`, `LCtrl`, `LGui`, and `Fn` pass through (e.g. `LShift` + click or scroll works).\
    *Home / End Tap Dance:* Tap `Home` once for `Home`, double-tap for `End`. Instant no-delay: `Fn` + `←`/`→`/`Home`.
  ],
  card("Firmware Settings")[
    *Debounce:* `asym_eager_defer_pk` (0 ms press latency, 5 ms release defer).\
    *Zero Flash Wear:* `EEPROM_DRIVER = transient`, `WEAR_LEVELING = none` (RAM-only state).\
    *Disabled:* RGB Matrix, DIP switch, VIA, Console, Command.\
    *Enabled:* NKRO, Mousekey (`MK_KINETIC_SPEED`), Tap Dance, Bootmagic.
  ],
)
