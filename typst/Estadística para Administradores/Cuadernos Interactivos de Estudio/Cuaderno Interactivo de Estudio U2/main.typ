#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: cuaderno.with(asignatura: "ea", unidad: 2, titulo: [Regresión y asociación: relacionar variables para decidir], guiones: false, formulas-con-unidad: true)
#let p = colores("ea")

#let LX = (2, 4, 5, 6, 7, 8, 8, 10, 10, 12, 13, 14, 15, 18, 18)
#let LY = (22, 19, 28, 24, 33, 26, 31, 35, 29, 43, 37, 43, 41, 52, 47)
#let LP = LX.zip(LY)
#let ED = (22, 25, 28, 31, 34, 37, 40, 43, 46, 49, 52, 55, 58, 61, 64, 67, 70, 73, 76, 79)
#let RES = (-3.1, -1.1, -3.0, -5.9, -3.0, -6.1, 1.6, 12.3, -1.5, -2.2, 8.6, 8.2, 6.5, -4.0, 6.6, 16.0, -8.6, 3.0, -16.3, -7.9)
#let TPTS = ((2.91,16.9),(0.83,6.3),(1.08,4.2),(1.79,7.0),(1.02,4.2),(1.93,10.0),(2.78,12.4),(1.0,6.3),(3.77,19.6),(3.97,17.2),(0.78,5.5),(2.8,12.4),(2.96,15.6),(4.16,17.4),(2.81,15.4),(1.86,10.0),(1.06,5.5),(3.22,17.9),(1.04,5.5),(2.95,19.1),(2.24,7.0),(0.77,4.2),(1.18,4.2),(0.89,5.5),(1.82,9.1),(0.81,4.2),(0.9,5.5),(1.16,5.5),(0.84,4.2),(2.04,7.4),(2.07,7.0),(0.94,4.2),(3.02,13.7),(0.78,4.2),(1.78,8.2),(0.85,6.3),(2.09,8.2),(0.96,4.2),(1.91,10.0),(3.04,12.9),(0.98,5.5),(0.9,4.2),(2.15,7.4),(3.1,21.9),(1.87,7.4),(2.04,9.5),(2.01,7.0),(2.19,12.4),(4.11,22.4),(0.89,4.2),(1.24,6.3),(1.81,12.4),(1.96,8.2),(2.13,7.0),(0.83,6.3),(2.99,14.2),(1.77,14.5),(3.08,19.9),(6.13,26.6),(6.04,31.9),(3.19,14.2),(0.91,4.2),(5.1,24.1),(2.05,7.0),(1.04,4.2),(2.98,18.7),(3.17,11.4),(2.22,10.3),(2.99,15.8),(2.08,10.3),(1.78,9.5),(3.1,15.4),(2.07,13.7),(3.25,12.4),(4.16,19.8),(4.89,26.1),(1.94,13.7),(1.08,5.5),(1.76,8.2),(2.98,15.4),(0.83,6.3),(3.81,16.4),(3.78,17.7),(3.13,15.4),(1.81,8.2),(1.87,13.7),(0.95,4.2),(2.19,7.4),(1.79,7.4),(1.97,7.4),(3.02,13.2),(2.19,10.3),(2.16,8.2),(4.18,20.8),(0.89,4.2),(0.96,5.5),(1.93,7.0),(1.19,4.2),(3.23,13.2),(1.83,7.0),(2.84,16.9),(1.87,12.4),(3.87,20.1),(2.99,17.9),(2.04,8.7),(2.88,16.3),(1.75,10.0),(4.96,24.5),(1.93,9.5),(4.03,17.4),(1.23,4.2),(2.1,9.5),(1.01,5.5),(1.06,5.5),(2.09,12.1),(1.78,12.4),(2.2,8.2),(4.14,18.1),(3.19,12.4),(2.15,9.5),(2.95,13.7),(0.95,4.2),(0.8,4.2),(3.07,11.6),(0.78,5.5),(1.78,13.7),(0.85,4.2),(0.83,4.2),(0.92,4.2),(3.78,21.4),(0.75,6.3),(1.83,7.4),(1.8,10.0),(1.93,13.7),(3.76,17.9),(1.19,6.3),(4.06,15.7),(2.82,12.9),(2.88,15.8),(1.92,13.7),(2.93,17.9),(3.81,17.7),(2.17,8.7),(4.25,17.1),(1.98,7.4),(2.99,12.9),(4.79,29.0),(1.8,7.4),(1.92,11.2),(6.88,34.2),(1.16,4.2),(1.83,9.5),(2.76,15.6),(3.23,16.9),(2.01,9.1),(2.82,19.4),(1.02,4.2),(2.76,17.1),(4.01,17.4),(3.24,18.2),(2.18,9.5),(2.1,7.4),(1.88,8.2),(2.93,13.7),(3.83,17.1),(3.14,11.2),(1.02,4.2),(5.14,32.7),(0.91,5.5),(0.86,4.2),(2.16,8.2),(2.24,7.4),(2.18,11.2),(4.15,16.6),(3.16,15.0),(1.12,4.2),(2.86,14.5),(1.01,5.5),(1.93,10.0),(2.76,13.7),(0.76,6.3),(1.89,7.0),(1.88,11.2),(2.1,8.2),(4.23,23.6),(2.97,13.7),(3.22,17.6),(3.24,11.4),(3.23,16.6),(3.93,14.3),(1.86,12.1),(0.86,5.5),(1.85,7.4),(0.85,4.2),(2.06,7.0),(1.2,5.5),(3.17,16.9),(1.99,11.2),(4.08,24.0),(3.15,16.9),(1.79,9.5),(5.08,29.9),(1.2,4.2),(1.14,4.2),(2.13,9.1),(3.99,16.9),(1.84,12.4),(1.14,5.5),(1.92,7.4),(1.15,5.5),(4.24,13.9),(0.95,5.5),(1.95,14.5),(2.22,7.0),(5.11,32.1),(2.84,17.9),(2.81,15.4),(0.83,5.5),(3.2,18.2),(2.15,10.3),(1.82,7.4),(2.16,13.7),(2.24,12.1),(2.08,12.4),(1.93,11.2),(2.02,10.0),(2.82,15.3),(1.76,8.7),(1.24,4.2),(1.07,4.2),(1.01,4.2),(2.22,8.2),(0.97,5.5),(1.19,5.5),(5.16,29.1),(1.86,8.7),(2.88,11.4),(0.9,6.3),(2.87,16.4),(2.04,12.4),(1.88,8.7),(2.96,16.3),(4.82,24.0),(5.21,28.1),(0.93,5.5),(1.98,7.4),(1.04,5.5),(4.2,15.8),(0.96,5.5),(1.21,4.2),(2.0,8.7),(2.02,7.0),(1.01,5.5),(2.76,22.7),(0.97,4.2),(0.84,4.2),(2.75,10.7),(1.15,5.5),(3.84,20.9),(1.99,7.4),(1.11,5.5),(3.03,14.2),(0.91,5.5),(2.01,12.4),(1.03,5.5),(1.14,4.2),(1.8,9.5),(4.03,17.4),(2.87,13.5),(2.89,11.9),(3.14,13.7),(2.0,13.7),(1.03,4.2),(2.13,11.2),(1.21,5.5),(0.97,4.2),(2.06,11.2),(4.0,20.8),(1.01,6.3),(1.1,6.3),(2.98,13.2),(2.02,8.7),(0.99,4.2),(1.22,5.5),(1.1,4.2),(2.19,12.4),(2.22,9.1),(1.88,12.4),(2.03,14.5),(1.22,6.3),(2.17,8.2),(0.82,4.2),(1.81,7.4),(0.97,4.2),(2.79,12.4),(1.87,9.1),(2.79,14.5),(2.08,9.5),(2.14,8.7),(1.2,6.3),(2.83,16.1),(3.11,12.2),(1.08,4.2),(0.82,4.2),(1.19,4.2),(2.23,10.3),(2.86,17.9),(1.23,5.5),(1.95,14.5),(0.99,6.3),(4.24,19.8),(1.17,4.2),(1.83,11.2),(4.97,27.4),(5.01,26.4),(3.92,18.2),(0.85,5.5),(3.91,21.8),(3.11,14.5),(4.76,23.6),(1.03,5.5),(1.97,13.7),(1.76,10.3),(2.92,14.2),(1.06,5.5),(2.01,11.2),(0.78,6.3),(2.24,7.4),(1.14,4.2),(3.24,18.7),(0.8,5.5),(2.88,14.2),(3.77,22.2),(4.14,22.4),(3.89,19.8),(1.81,12.4),(0.96,4.2),(2.21,8.7),(3.16,13.7),(1.88,14.5),(1.82,7.4),(3.21,13.7),(2.04,10.3),(2.1,7.0),(0.79,6.3),(2.78,18.7),(1.09,4.2),(1.96,9.5),(1.79,8.2),(2.22,9.5),(3.07,14.2),(1.15,6.3),(1.79,8.2),(4.18,15.8),(1.78,11.2),(2.18,12.4),(0.98,5.5),(1.92,8.7),(1.03,6.3),(1.21,4.2),(2.88,17.9),(1.81,9.1),(2.01,9.1),(4.87,25.8),(1.8,7.4),(2.83,13.2),(1.78,11.2),(1.85,11.2),(2.91,12.2),(2.9,16.6),(2.13,8.7),(2.89,15.0),(1.0,4.2),(1.84,8.7),(1.92,11.2),(1.76,7.0),(1.88,7.4),(1.76,12.4),(2.12,12.4),(3.03,19.4),(4.84,29.4),(1.99,11.2),(3.22,14.8),(1.8,11.2),(5.16,27.9),(1.97,8.7),(2.0,7.0),(2.17,12.1),(0.95,6.3),(3.0,17.2),(3.09,15.3),(1.24,4.2),(1.92,9.5),(2.17,13.7),(3.1,17.6),(2.07,10.3),(2.95,16.4),(1.92,7.4),(3.78,19.0),(0.81,4.2),(1.79,7.4),(2.12,7.4),(2.88,15.2),(1.83,9.5),(0.79,4.2),(2.17,12.4),(2.19,9.5),(4.09,17.2),(1.89,12.4),(1.87,11.2),(2.9,14.8),(3.98,18.7),(2.83,12.4),(2.97,15.3),(1.88,8.7),(1.23,4.2),(2.24,13.7),(2.02,10.3),(1.87,7.4),(2.23,7.4),(2.9,11.6),(1.93,8.7),(2.75,17.9),(1.94,8.2),(1.99,8.2),(2.0,8.7),(1.85,10.0),(3.0,14.5),(4.75,24.5),(3.88,16.4),(3.79,16.1),(1.95,9.5),(1.77,11.2),(1.76,12.4),(0.9,4.2),(0.87,5.5),(1.04,6.3),(2.01,9.1),(1.13,6.3),(2.08,13.7),(3.11,16.6),(2.19,8.2),(1.94,11.2),(3.91,15.7),(4.24,17.1),(1.82,8.2),(2.11,9.1),(2.07,9.1),(1.77,7.4),(4.17,16.1),(5.2,22.4),(2.06,7.4),(1.12,6.3),(5.16,24.1),(3.82,19.2),(2.01,8.7),(2.0,8.7),(4.17,15.8),(3.15,15.0),(3.16,16.6),(1.04,4.2),(2.2,7.0),(3.09,15.4),(2.1,8.2),(1.86,7.0),(0.77,4.2),(1.82,7.4),(2.93,12.9),(2.8,16.4),(1.17,4.2),(2.03,8.2),(3.06,14.5),(4.06,21.1),(2.09,7.4),(4.99,23.9),(0.75,5.5),(2.15,9.5),(4.12,19.4),(2.0,8.7),(2.02,11.2),(1.08,4.2),(1.78,10.0),(2.12,7.0),(3.88,17.8),(2.79,16.4),(1.88,12.4),(1.11,5.5),(1.85,12.4),(2.12,7.0),(2.24,14.5),(2.0,10.3),(0.94,4.2),(1.99,8.2),(2.09,8.7),(2.13,12.4),(3.06,10.2),(1.07,4.2),(1.79,8.2),(0.82,5.5),(1.88,10.3),(1.12,5.5),(2.9,13.2),(5.03,24.5),(3.76,17.4),(1.78,7.4),(0.88,5.5),(1.09,5.5),(2.1,7.4),(1.09,4.2),(1.9,10.0),(5.01,20.1),(1.98,13.7),(2.98,15.6),(1.81,8.7),(1.2,4.2),(1.85,10.3),(3.24,13.7),(4.22,22.4),(1.76,8.7),(2.98,10.7),(2.16,13.7),(6.23,30.1),(0.97,4.2),(2.88,18.2),(1.85,7.4),(3.22,14.2),(1.86,7.4),(3.04,11.4),(2.82,14.0),(2.01,7.0),(2.23,11.2),(3.82,24.5),(2.16,12.4),(2.0,12.4),(2.19,7.4),(2.1,13.7),(3.87,17.2),(2.2,10.0),(3.99,21.1),(3.76,21.9),(2.75,10.7),(2.0,7.0),(1.98,7.4),(0.9,4.2),(1.82,12.4),(1.92,8.2),(1.91,8.2),(2.17,7.4),(0.75,4.2),(5.13,26.9),(1.17,4.2),(2.81,16.6),(4.21,19.6),(1.11,4.2),(2.2,7.0),(2.89,12.9),(0.94,5.5),(0.95,5.5),(1.25,5.5),(2.04,10.0),(2.93,13.2),(2.96,13.2),(1.89,7.0),(1.77,12.4),(2.8,15.0),(2.17,7.4),(4.89,19.9),(4.22,18.1),(1.87,7.0),(1.88,10.0),(3.01,10.7),(1.84,10.0),(1.94,14.5),(3.23,19.9),(4.19,20.9),(2.16,10.3),(2.07,8.7),(1.21,4.2),(2.22,8.7),(3.02,12.9),(2.11,8.2),(2.77,16.9),(2.12,7.4),(0.98,4.2),(2.13,8.2),(5.07,22.4),(2.89,17.6),(0.77,4.2),(5.21,20.6),(1.81,10.0),(0.99,5.5),(0.92,4.2),(1.9,8.2),(3.12,14.5),(3.24,12.4),(1.88,7.4),(1.08,4.2),(2.9,14.5),(2.03,14.5),(0.95,5.5),(1.83,9.1),(0.83,5.5),(2.85,13.2),(1.2,4.2),(2.0,8.7),(0.86,5.5),(4.2,25.4),(1.25,4.2),(1.97,7.4),(0.82,4.2),(1.85,10.0),(1.8,8.7),(1.92,7.4),(1.8,9.1),(0.87,4.2),(2.88,16.4),(3.03,15.0),(2.19,9.1),(1.12,5.5),(0.96,4.2),(1.96,7.4),(2.01,8.7),(3.94,23.6),(0.92,4.2),(3.78,14.3),(2.89,18.7),(2.23,13.7),(0.81,5.5),(2.0,11.2),(2.06,14.5),(1.18,5.5),(3.86,19.5),(0.89,4.2),(0.87,5.5),(0.95,4.2),(6.97,31.9),(1.23,4.2),(1.17,4.2),(2.19,12.4),(1.76,10.0),(3.77,20.0),(2.1,9.1),(3.2,17.6),(2.99,12.9),(2.04,8.2),(2.75,18.7),(2.95,17.2),(4.21,16.9),(2.16,7.4),(1.18,5.5),(1.24,4.2),(1.87,11.2),(0.8,6.3),(1.83,12.1),(3.01,20.8),(2.09,9.1),(3.22,15.4),(2.11,7.4),(1.07,4.2),(1.13,5.5),(0.98,5.5))
#let suma(a) = a.fold(0, (x, y) => x + y)
#let TB = rgb("#22609c")
#let TMUTE = rgb("#5f6b7a")
#let TLINE = rgb("#d5dbe2")
#let PCOL = (rgb("#9fb7cf"), rgb("#22609c"), rgb("#de5552"), rgb("#7fbfae"))
#let tcard(body, nuevo: false) = box(width: 100%, stroke: 0.6pt + (if nuevo { rgb("#9dbbd9") } else { TLINE }), radius: 4pt, inset: (x: 6pt, y: 5pt), fill: if nuevo { rgb("#f7fafd") } else { white }, body)
#let ttit(t, s: none, nuevo: false) = block(below: 3pt, text(size: 7.6pt, weight: "bold")[#t #if s != none { text(weight: "regular", fill: TMUTE, size: 6.8pt, s) } #if nuevo { box(fill: p.acento, inset: (x: 2.5pt, y: 1.2pt), radius: 1.5pt, baseline: 1pt, text(fill: white, size: 5.5pt, weight: "bold")[NUEVO]) }])
#let kpi(l, val, d) = box(width: 100%, height: 1.25cm, stroke: 0.6pt + TLINE, radius: 4pt, inset: (x: 5pt, y: 4pt))[
  #set par(justify: false, leading: 0.35em)
  #text(size: 6.5pt, fill: TMUTE, l) \ #v(-1pt) #text(size: 11pt, val) \ #v(-3pt) #text(size: 5.8pt, fill: TMUTE, d)]
#let barrasV(W, H, vals, labs, txt, labs2: none) = {
  let n = vals.len(); let gap = 2pt; let bw = (W - gap * (n - 1)) / n
  let mx = calc.max(..vals); let bot = if labs2 == none { 9pt } else { 16pt }; let tp = 8pt
  box(width: W, height: H)[
    #for i in range(n) {
      let bh = (H - bot - tp) * vals.at(i) / mx
      let x = i * (bw + gap)
      place(top + left, dx: x, dy: H - bot - bh, rect(width: bw, height: bh, fill: TB, radius: (top: 1pt)))
      place(top + left, dx: x - 3pt, dy: H - bot - bh - 7pt, box(width: bw + 6pt, align(center, text(size: 5.3pt, txt.at(i)))))
      place(top + left, dx: x - 3pt, dy: H - bot + 1.5pt, box(width: bw + 6pt, align(center, text(size: 5.5pt, fill: TMUTE, labs.at(i)))))
      if labs2 != none { place(top + left, dx: x - 3pt, dy: H - bot + 8pt, box(width: bw + 6pt, align(center, text(size: 5.5pt, fill: TMUTE, labs2.at(i))))) }
    }
    #place(top + left, dy: H - bot, line(length: W, stroke: 0.5pt + TLINE))
  ]
}
#let tablero() = {
  set text(fill: rgb("#1f2933"))
  set par(justify: false, leading: 0.45em, spacing: 0.5em)
  box(width: 100%, stroke: 0.6pt + rgb("#c9d1da"), inset: 7pt)[
    #text(size: 14pt)[Grano Litoral: así nos fue esta semana] \
    #text(size: 6.8pt, fill: TMUTE)[Local Centro · del lunes 14 al domingo 20 de septiembre de 2026 · salón, venta de café en grano y PedidosYa]
    #v(1pt)
    #text(size: 7.6pt)[Se vendieron *\$ 16,0 millones* en *925* compras. Donde más plata entra: *el salón*. El día más fuerte: *sábado*. La hora con más gente: *de 17 a 18 h*.]
    #v(2pt)
    #grid(columns: (1fr,) * 5, column-gutter: 4pt,
      kpi([Ventas], [\$ 16,0 millones], [lo que entró en caja]),
      kpi([Compras], [925], [tickets emitidos]),
      kpi([Compra típica], [\$ 12.950], [la mitad de las compras es menor a este monto]),
      kpi([Llevan bebida fría], [16 %], [de las compras]),
      kpi([Suman puntos en la app], [28 %], [de las compras]))
    #v(1pt)
    #grid(columns: (1fr, 1.2fr, 1.3fr), column-gutter: 4pt,
      tcard[#ttit([¿Por dónde entra la plata?])
        #let C = (([Salón], 7.41, [\$ 7,4 M · 661 compras]), ([Mostrador de grano], 7.02, [\$ 7,0 M · 180 compras]), ([PedidosYa], 1.54, [\$ 1,5 M · 84 compras]))
        #for (l, vv, t) in C [
          #grid(columns: (1fr, auto), text(size: 6.4pt, l), text(size: 6pt, fill: TMUTE, t))
          #v(-3pt)
          #rect(width: 100% * vv / 7.41, height: 8pt, fill: TB, radius: 1pt)
          #v(1pt)
        ]],
      tcard[#ttit([¿Qué días se vende más?], s: [(abajo, temperatura máxima)])
        #barrasV(5.1cm, 2.25cm, (2.01, 2.15, 2.37, 2.76, 2.85, 3.10, 0.74), ("Lun", "Mar", "Mié", "Jue", "Vie", "Sáb", "Dom"),
          ("2,0 M", "2,1 M", "2,4 M", "2,8 M", "2,8 M", "3,1 M", "738 mil"), labs2: ("24°", "27°", "29°", "31°", "26°", "22°", "25°"))],
      tcard[#ttit([¿A qué hora viene la gente?], s: [(compras por hora)])
        #let HV = (28, 113, 120, 75, 63, 70, 37, 23, 49, 94, 126, 77, 33, 17)
        #barrasV(5.55cm, 2.25cm, HV, range(7, 21).map(str), HV.map(str))])
    #v(1pt)
    #grid(columns: (1fr, 1fr), column-gutter: 4pt,
      tcard(nuevo: true)[#ttit([¿Cuánto suma cada producto más?], s: [(el salón: monto de cada compra según la cantidad de productos)], nuevo: true)
        #let W = 7.9cm
        #let H = 3.1cm
        #let L = 1.05cm
        #let B = 0.55cm
        #let X(val) = L + (W - L - 4pt) * (val - 0.5) / 7
        #let Y(val) = (H - B) * (1 - val / 40)
        #v(4pt)
        #block(width: W, height: H, below: 3pt)[
          #for val in (0, 10, 20, 30, 40) {
            place(top + left, dx: L, dy: Y(val), line(length: W - L - 4pt, stroke: 0.4pt + rgb("#eef1f4")))
            place(top + left, dx: 0pt, dy: Y(val) - 3pt, box(width: L - 3pt, align(right, text(size: 5.4pt, fill: TMUTE, if val == 0 [0] else [#val mil]))))
          }
          #for val in range(1, 8) { place(top + left, dx: X(val) - 4pt, dy: H - B + 2pt, box(width: 8pt, align(center, text(size: 5.4pt, fill: TMUTE, str(val))))) }
          #place(top + left, dx: L, dy: H - B, line(length: W - L - 4pt, stroke: 0.5pt + TLINE))
          #place(top + left, dx: L, line(start: (0pt, 0pt), end: (0pt, H - B), stroke: 0.5pt + TLINE))
          #place(top + left, dx: L, dy: H - 8pt, box(width: W - L, align(center, text(size: 5.8pt)[X: productos en la compra])))
          #place(top + left, dx: -1.42cm, dy: (H - B) / 2 - 3pt, rotate(-90deg, reflow: false, box(width: 3cm, align(center, text(size: 5.8pt)[Y: monto (miles de \$)]))))
          #for (x, y) in TPTS { place(top + left, dx: X(x) - 1pt, dy: Y(y) - 1pt, circle(radius: 1pt, fill: TB.transparentize(62%))) }
          #place(top + left, line(start: (X(1), Y(-0.125 + 4.957)), end: (X(7), Y(-0.125 + 4.957 * 7)), stroke: 1.2pt + p.acento))
          #place(top + left, dx: X(3) - 2.2pt, dy: Y(14.745) - 2.2pt, circle(radius: 2.2pt, fill: p.acento))
        ]
        #text(size: 6.6pt)[En el salón, cada producto más en la compra suma *en promedio \$ 4.957* al ticket. La cantidad de productos explica el *87 %* de la variación del monto. Para las compras de 3 productos, la recta estima *en promedio \$ 14.745*.] \
        #text(size: 5.8pt, fill: TMUTE)[$hat(Y) = -125 + 4.957 X$ · $r^2 = 0,87$ · 661 compras, de 1 a 7 productos · los puntos se separan levemente para que no se superpongan.]],
      tcard(nuevo: true)[#ttit([¿Cada canal cobra distinto?], s: [(% de las compras de cada canal)], nuevo: true)
        #let PG = (([Salón], (20, 29, 10, 40)), ([Mostrador de grano], (18, 27, 28, 27)), ([PedidosYa], (0, 0, 0, 100)), ([*Toda la semana*], (18, 26, 13, 43)))
        #for (i, (l, ps)) in PG.enumerate() [
          #if i == 3 { v(1pt); line(length: 100%, stroke: 0.4pt + TLINE); v(-2pt) }
          #grid(columns: (2.2cm, 1fr), align: horizon, text(size: 6.4pt, fill: TMUTE, l),
            box(width: 100%, height: 10pt, {
              let acc = 0
              for (j, p) in ps.enumerate() {
                if p > 0 {
                  place(top + left, dx: 100% * acc / suma(ps), box(width: 100% * p / suma(ps), height: 10pt, fill: PCOL.at(j), align(center + horizon, text(size: 5.5pt, fill: if j == 1 or j == 2 { white } else { rgb("#1f2933") })[#p %])))
                }
                acc += p
              }
            }))
          #v(1pt)
        ]
        #text(size: 5.8pt, fill: TMUTE)[#for (j, p) in ("Efectivo", "Débito", "Crédito", "QR / billetera").enumerate() [#box(width: 5pt, height: 5pt, fill: PCOL.at(j)) #p #h(4pt)]]
        #v(1pt)
        #text(size: 6.6pt)[Con crédito se paga el *28 %* de las compras del mostrador de grano y el *10 %* de las del salón. En PedidosYa, todo figura como QR / billetera porque así se registran los pagos de la aplicación.]
        #v(1pt)
        #line(length: 100%, stroke: 0.4pt + TLINE)
        #v(-3pt)
        #text(size: 6.6pt)[*¿Qué tanto depende el medio de pago del canal?* Se relacionan dos atributos: *canal de venta* y *medio de pago*.]
        #v(1pt)
        #box(width: 100%, height: 9pt)[
          #place(top + left, dy: 2pt, rect(width: 100%, height: 5pt, radius: 2.5pt, fill: gradient.linear(rgb("#eef3f8"), TB)))
          #place(top + left, dx: 47.1% - 1pt, rect(width: 2pt, height: 9pt, fill: p.acento, radius: 1pt))]
        #grid(columns: (1fr, auto), text(size: 5.5pt, fill: TMUTE)[0 · el medio de pago no depende del canal], text(size: 5.5pt, fill: TMUTE)[1 · asociación perfecta])
        #text(size: 5.8pt, fill: TMUTE)[$chi^2 = 160,6$ · $C = 0,38$ · $C_"máx" = 0,82$ ($k = 3$) · *$C \/ C_"máx" = 0,47$* · 925 compras.]])
    #v(1pt)
    #text(size: 5.8pt, fill: TMUTE)[Organización y datos ficticios · Estadística para Administradores · FCE-UNL]
  ]
}

En la unidad anterior, el análisis se centró en una variable por vez. Sin embargo, la mayoría de las preguntas que se plantean en la gestión de una organización involucran al menos dos variables: ¿se relaciona el tiempo de entrega con la distancia recorrida?, ¿se asocian los resultados de una capacitación con las ventas posteriores?, ¿varía el medio de pago elegido según la zona de residencia? En esta unidad se estudian herramientas para describir y medir la relación entre dos variables y para estimar los valores de una a partir de los de la otra. También se analizan los alcances y los límites de esas herramientas, en particular la distinción entre una relación estadística y una relación de causalidad.

#resultados(
  [Distinguir relaciones determinísticas (causa-efecto) y estadísticas, e identificar la variable explicativa y la explicada en problemas de gestión de distintas organizaciones.],
  [Interpretar diagramas de dispersión y estimar con software la recta de regresión muestral por el método de mínimos cuadrados.],
  [Interpretar en contexto la pendiente, la ordenada al origen y las estimaciones, reconociendo los límites de la extrapolación.],
  [Evaluar la bondad del ajuste con el error estándar de estimación, el coeficiente de determinación y la asociación con el coeficiente de correlación. Analizar los supuestos del modelo con gráficos de residuos.],
  [Medir la asociación entre atributos con el coeficiente de contingencia de Pearson y con el coeficiente de Spearman, eligiendo la medida adecuada según la escala de medición de la variable.],
 [Diseñar tableros de control (_dashboards_) mediante software e inteligencia artificial y comunicar conclusiones orientadas a la toma de decisiones.],
  [Trabajar en equipo en el análisis de problemas de gestión con datos y autorregular el propio aprendizaje mediante procesos metacognitivos.],
)

#hoja-de-ruta()

#sec(none, [Actividad introductoria], min: 15, oculta: true)
#recurso([Mi recta, a ojo], "https://servicios.unl.edu.ar/aulavirtual/fce/pluginfile.php/216941/mod_resource/content/1/1_individual_recta_a_ojo.html", etiqueta: ([ACTIVIDAD], [PREVIA \ INDIVIDUAL]))[Para empezar, antes de la clase 1: ubicar a ojo la mejor recta para los datos de Grano Litoral, anotar el criterio que usaste y el error de una estimación, y subir el registro al Espacio Colaborativo. Al recorrer el cuaderno vas a ver cómo la estadística responde a la pregunta de cuál es la mejor recta.]

#sec(none, [Sobre los ejemplos y la notación], min: 5, video: 0, oculta: true)
#tener(titulo: [SOBRE LOS EJEMPLOS])[Los ejemplos de este cuaderno se construyeron con fines didácticos a partir de situaciones habituales en distintas organizaciones. Los datos son ficticios.]

#tener(titulo: [NOTACIÓN DE LA UNIDAD])[Cuando una variable se escribe sin subíndice, va en mayúscula: $X$, $Y$, $hat(Y)$, $overline(X)$, $overline(Y)$. Cuando lleva subíndice, porque se refiere al dato de una unidad experimental, va en minúscula: $x_i$, $y_i$, $hat(y)_i$, $e_i$. Las sumatorias indican siempre el recorrido del subíndice, por ejemplo, $sum_(i=1)^n x_i$.]

#sec("2.1", [¿Relación determinística o estadística?], min: 10)

#pregunta("Empresa de logística")[Una empresa de logística quiere informar a sus clientes cuánto va a tardar un envío según la distancia. ¿Puede saberlo con certeza?]

Algunas relaciones entre variables pueden expresarse mediante una función. Si la empresa cobra un cargo fijo de \$ 1.500 más \$ 300 por kilómetro, el costo $C$ de un envío queda completamente determinado por la distancia $X$: 
$  C = 1.500 + 300 X, $ 
y un envío de 10 km cuesta siempre \$ 4.500. El tiempo de entrega, en cambio, no queda determinado por la distancia: dos envíos de 10 km pueden demorar tiempos distintos según el tránsito, el horario, las condiciones climáticas o la demora en la recepción.

#defi("Relación determinística y relación estadística")[Entre dos variables $X$ e $Y$ existe una *relación determinística* (o funcional) cuando puede expresarse como $Y = f(X)$: a cada valor de $X$ le corresponde un único valor de $Y$. Existe una *relación estadística* cuando, para un mismo valor de $X$, la variable $Y$ puede tomar distintos valores. En ese caso, la relación puede expresarse como $Y = f(X) + epsilon$, donde $epsilon$ representa la variabilidad de $Y$ que no se explica por $X$.]

Esa variabilidad es la que hace que el problema requiera un tratamiento estadístico y no solo matemático. La función que se estimará no proporciona el tiempo de entrega de un envío en particular, sino una estimación del tiempo promedio para cada distancia.

#concepto("Análisis de regresión y análisis de correlación")[El *análisis de regresión* tiene por objeto construir un modelo que permita estimar los valores de una variable explicada a partir de los valores de una o más variables explicativas. El *análisis de correlación* tiene por objeto medir la intensidad de la asociación entre las variables.]

#tener(titulo: [¿POR QUÉ «REGRESIÓN»?])[El término lo introdujo Francis Galton (1822-1911) al comparar la estatura de padres e hijos: los hijos de padres muy altos o muy bajos tendían a acercarse al promedio, es decir, «regresaban» a la media. Galton también fue el fundador de la eugenesia, una ideología hoy rechazada; conviene separar las herramientas estadísticas de los usos que se les dieron.]

#sec("2.2", [Variable explicativa, variable explicada y diagrama de dispersión], min: 15)

#pregunta("Gestión pública")[Un municipio registra cada mes la cantidad de inspectores en la calle y la cantidad de reclamos por obras sin habilitación. ¿Cuál de las dos variables explica a la otra?]

#defi("Variable explicativa y variable explicada")[La *variable explicativa*, también llamada independiente, es la que se conoce o se fija primero y se usa para estimar; comúnmente se denota mediante $X$. La *variable explicada*, también llamada dependiente, es la que interesa anticipar; comúnmente se denota mediante $Y$.]

#tabla(([Organización], [Variable explicativa (X)], [Variable explicada (Y)]), ([Empresa de logística], [Distancia del envío (km)], [Tiempo de entrega (min)]),
    ([Hospital público], [Temperatura máxima del día (°C)], [Consultas en la guardia]),
    ([Cooperativa de servicios], [Consumo mensual del asociado (kWh)], [Monto de la factura (\$)]),
    ([Organización social], [Horas de voluntariado en la semana], [Raciones entregadas]),
    ([Tienda online], [Inversión en publicidad digital (miles de \$)], [Pedidos recibidos]),
  titulo: [Ejemplos de variables explicativas y explicadas en distintas organizaciones], fuente: [Elaboración propia de la cátedra.], alinear: (left, left, left), columnas: (2.6cm, 1fr, 1fr))

Cuando sobre cada unidad experimental se observan dos variables, cada observación es un par de valores $(x_i ; y_i)$: la distancia y el tiempo de un envío, la temperatura y las consultas de un día, el consumo y la factura de un asociado.

#defi("Población y muestra bivariada")[La *población estadística bivariada* es el conjunto de todos los pares de valores $(X ; Y)$ de dos variables estadísticas, observadas sobre cada una de las unidades experimentales de la población en estudio, definidas en tiempo y espacio. Una *muestra bivariada* de tamaño $n$ es un subconjunto de esos pares: $(x_1 ; y_1), (x_2 ; y_2), dots, (x_n ; y_n)$.]

#defi("Diagrama de dispersión")[Es un gráfico en un sistema de ejes cartesianos en el que cada unidad experimental de una muestra o población bivariada se representa con un punto. La variable explicativa se ubica en el eje horizontal y la variable explicada, en el eje vertical: el punto de la unidad $i$ tiene abscisa $x_i$ y ordenada $y_i$. El conjunto de los $n$ puntos forma una *nube* que muestra cómo se comportan los valores de $Y$ a medida que cambian los de $X$.]

El diagrama de dispersión es el primer paso del análisis: permite explorar si existe una relación entre las variables, cuál es su sentido y su forma, qué tan dispersos están los puntos alrededor de esa tendencia y si hay valores que se apartan del resto. A partir de esa exploración se decide qué modelo conviene ajustar.

#defi("Relación directa e inversa")[Una relación es *directa* cuando, al aumentar los valores de $X$, los de $Y$ tienden a aumentar, e *inversa* cuando, al aumentar los valores de $X$, los de $Y$ tienden a disminuir.]

En una relación directa, la nube de puntos sube de izquierda a derecha; en una inversa, baja. El precio de un producto y la cantidad vendida, por ejemplo, suelen tener una relación inversa.

#ejemplo("Empresa de logística")[Una empresa de logística de la ciudad de Santa Fe registró la distancia y el tiempo de entrega de 15 envíos realizados el 12 de octubre de 2026.

#tabla(([Envío], ..range(1, 16).map(str)), ([Distancia (km)], ..LX.map(str)),
    ([Tiempo (min)], ..LY.map(str)),
  titulo: [Distancia y tiempo de entrega de 15 envíos de una empresa de logística de la ciudad de Santa Fe. 12 de octubre de 2026], fuente: [Sistema de seguimiento de envíos de la empresa (datos ficticios).], columnas: (2.6cm,) + (0.75cm,) * 15)

#figura([Tiempo de entrega según distancia de 15 envíos de una empresa de logística de la ciudad de Santa Fe. 12 de octubre de 2026],
  dispersion(LP, xmin: 0, xmax: 20, xpaso: 2, ymin: 0, ymax: 60, ypaso: 10,
    ancho: 10cm, alto: 4.6cm, xlab: [X: distancia del envío (km)], ylab: [Y: tiempo de entrega (min)], radio: 3pt),
  fuente: [Sistema de seguimiento de envíos de la empresa (datos ficticios).])

#lectura[A mayores distancias corresponden, en general, mayores tiempos de entrega: la relación es *directa*. Esta tendencia se reconoce mirando la nube en su conjunto y no punto por punto: hay envíos más largos que demoraron menos que otros más cortos (uno de los de 8 km tardó 26 minutos, menos que el de 7 km, que tardó 33) y envíos de igual distancia con tiempos distintos (los dos de 10 km tardaron 35 y 29 minutos). Por eso no se trata de una relación funcional, en la que a cada distancia le corresponde un único tiempo, sino de una relación estadística.]]

#sec("2.3", [La recta de regresión: el método de mínimos cuadrados], min: 25)

Para estimar los valores de $Y$ a partir de los de $X$ se necesita una función que describa cómo cambia, en promedio, la variable explicada cuando cambia la explicativa. En esta unidad se trabaja con la más simple de todas: la recta. El modelo lineal supone que, por cada unidad que aumenta $X$, el valor de $Y$ cambia en promedio siempre en la misma cantidad. Es fácil de estimar y de interpretar, y en muchas situaciones de gestión describe bien la relación, al menos dentro del rango de valores observados.

Sin embargo, no es el único modelo posible. Cuando la nube de puntos dibuja una curva, otros modelos pueden resultar más adecuados: una función *cuadrática*, si la tendencia primero baja y después sube (o al revés); una *logarítmica*, si $Y$ crece cada vez menos a medida que aumenta $X$; o una *exponencial*, si $Y$ crece cada vez más rápido. Por eso, el diagrama de dispersión se mira antes de elegir el modelo: si la nube no se parece a una recta, ajustar una recta lleva a estimaciones con errores sistemáticos.

#figura([Relaciones no lineales entre dos variables: nubes de puntos que se describen mejor con una curva que con una recta],
  image("modelos_no_lineales.svg", width: 100%),
  fuente: [Elaboración propia de la cátedra (datos ficticios).])





#pregunta("Empresa de logística")[Cada persona que traza «a ojo» una recta sobre la nube obtiene una distinta. ¿Cómo decidir cuál es la mejor?]

//poner enlace
#recurso([Mi recta, a ojo], "https://servicios.unl.edu.ar/aulavirtual/fce/pluginfile.php/216941/mod_resource/content/1/1_individual_recta_a_ojo.html", etiqueta: ([ACTIVIDAD], [PREVIA \ INDIVIDUAL]))[Antes de la clase 1: ubicar a ojo la mejor recta para los datos de Grano Litoral, anotar el criterio y el error de una estimación, y subir el registro al Espacio Colaborativo.]

//poner enlace
#recurso([¿Dónde va la recta?], "https://servicios.unl.edu.ar/aulavirtual/fce/pluginfile.php/216943/mod_resource/content/1/2_clase_medir_el_error.html", etiqueta: ([AULA VIRTUAL], [PÁGINA \ INTERACTIVA]))[Se trabaja en grupos en la clase 1: comparar las rectas a ojo, probar distintas formas de medir el error y encontrar la recta de menor error cuadrático.]

Para comparar rectas es necesario medir el error que comete cada una. Para cada unidad experimental, la recta proporciona un valor estimado $hat(y)_i$; la diferencia entre el valor observado y el estimado es el error.

#defi("Error o residuo")[Es la diferencia entre el valor observado de la variable explicada y el valor que estima la recta: $e_i = y_i - hat(y)_i$. Es positivo cuando la recta estima de menos y negativo cuando estima de más (subestimación/ sobrestimación.]

#figura([Errores de una recta trazada a ojo, $hat(Y) = 18 + 1,7 X$, para 15 envíos de una empresa de logística de la ciudad de Santa Fe. 12 de octubre de 2026],
  dispersion(LP, recta: (18, 1.7), residuos: true, xmin: 0, xmax: 20, xpaso: 2, ymin: 0, ymax: 60, ypaso: 10,
    ancho: 10cm, alto: 4.6cm, xlab: [X: distancia del envío (km)], ylab: [Y: tiempo de entrega (min)], radio: 3pt),
  fuente: [Sistema de seguimiento de envíos de la empresa (datos ficticios).],
  obs: [Cada segmento vertical es el error $e_i$ de un envío: por encima de la recta, el error es positivo; por debajo, negativo.])

La suma de los errores no constituye un criterio adecuado: los errores positivos y negativos se compensan, y toda recta que pase por el punto $(overline(X) ; overline(Y))$ tiene suma de errores igual a cero, aun cuando ajuste mal a los datos. Por esta razón, se consideran los errores elevados al cuadrado.

#defi("Método de mínimos cuadrados ordinarios")[Es el método que elige, entre todas las rectas posibles, la que hace mínima la suma de los errores al cuadrado, $sum_(i=1)^n e_i^2$. Esa recta es única y se llama *recta de regresión muestral*.]

#formula([Recta de regresión muestral], $hat(Y) = a + b X$)
#formula([Pendiente], $b = (sum_(i=1)^n (x_i - overline(X))(y_i - overline(Y))) / (sum_(i=1)^n (x_i - overline(X))^2) = (sum_(i=1)^n x_i y_i - n overline(X) thin overline(Y)) / (sum_(i=1)^n x_i^2 - n overline(X)^2)$)<f-pendiente>
#formula([Ordenada al origen], $a = overline(Y) - b overline(X)$)<f-ordenada>

Las fórmulas @f-pendiente y @f-ordenada se obtienen al derivar $sum_(i=1)^n e_i^2$ con respecto a $a$ y a $b$, e igualar a cero. De @f-ordenada se deduce que la recta de mínimos cuadrados pasa siempre por el punto $(overline(X) ; overline(Y))$.

#ejemplo("Empresa de logística")[Con los 15 envíos: 
$ 
n = 15,quad sum_(i=1)^n x_i = 150,quad sum_(i=1)^n y_i = 510,quad sum_(i=1)^n x_i y_i = 5.727 quad "y" quad sum_(i=1)^n x_i^2 = 1.840
$

Entonces $overline(X) = 10$ km y $overline(Y) = 34$ min.
$ b = (5.727 - 15 dot 10 dot 34) / (1.840 - 15 dot 10^2) = (627) / (340) approx 1,844 $
$ a = 34 - 1,844 dot 10 approx 15,56 $
La recta de regresión muestral es $hat(Y) = 15,56 + 1,84 X$.

#figura([Tiempo de entrega según distancia y recta de regresión de 15 envíos de una empresa de logística de la ciudad de Santa Fe. 12 de octubre de 2026],
  dispersion(LP, xmin: 0, xmax: 20, xpaso: 2, ymin: 0, ymax: 60, ypaso: 10,
    ancho: 10cm, alto: 4.6cm, xlab: [X: distancia del envío (km)], ylab: [Y: tiempo de entrega (min)], radio: 3pt, recta: (15.5588, 1.84412)),
  fuente: [Sistema de seguimiento de envíos de la empresa (datos ficticios).])]

#sec("2.4", [Interpretar la recta y estimar], min: 15)

#pregunta("Empresa de logística")[Un cliente pregunta cuánto va a tardar un envío de 9 km. ¿Y uno de 30 km?]

#concepto("Interpretación de los coeficientes")[$hat(Y)$ es el valor estimado, en promedio, de la variable $Y$ para un valor de $X$. La *pendiente* $b$ es el cambio estimado, en promedio, de $Y$ por cada aumento de una unidad en $X$. La *ordenada al origen* $a$ es el valor estimado, en promedio, de $Y$ cuando $X = 0$.]

#ejemplo("Empresa de logística")[
- *Pendiente.* Se estima que, por cada kilómetro adicional de distancia, el tiempo de entrega aumenta en promedio 1,84 minutos.
- *Ordenada al origen.* Se estima que un envío de 0 km demoraría en promedio 15,6 minutos. Si bien no se observaron envíos de 0 km, el de menor distancia es de 2 km y el valor admite una interpretación para la gestión: el tiempo fijo de preparación y salida de cada envío.
- *Estimación.* Para un envío de 9 km: $hat(Y) = 15,56 + 1,84 dot 9 approx 32,1$ minutos.
- *Extrapolación.* Para 30 km la recta estima unos 70,9 minutos, pero las distancias observadas van de 2 a 18 km: no se dispone de información para afirmar que la relación se mantiene fuera de ese rango (podrían intervenir rutas, peajes u otro tipo de vehículo).

#lectura[La empresa puede informar un tiempo estimado de alrededor de 32 minutos para un envío de 9 km, aclarando que se trata de un valor promedio sujeto a error. Para distancias superiores a 18 km, es necesario registrar más envíos antes de comprometer un tiempo de entrega.]]

#tener[La interpretación de la ordenada al origen solo es válida si hay observaciones con $X$ igual o cercano a cero. Cuando no las hay, suele dar estimaciones sin sentido: en la relación entre la temperatura y las ventas de bebidas frías, la recta estima ventas negativas para 0 °C. Por eso, no es válido utilizar la recta fuera del rango observado de la variable explicativa.]

#sec("2.5", [¿Cuánto se equivoca la recta? Error estándar de estimación], min: 10)

#pregunta("Empresa de logística")[La recta de mínimos cuadrados es la de menor error, pero ¿cuánto se equivoca? ¿Alcanza para prometer un horario de entrega?]

#tabla(([Envío], [$x_i$ (km)], [$y_i$ (min)], [$hat(y)_i$], [$e_i$], [$e_i^2$]), ([1], [2], [22], [19,25], [2,75], [7,58]),
    ([2], [4], [19], [22,94], [−3,94], [15,49]),
    ([3], [5], [28], [24,78], [3,22], [10,37]),
    ([4], [6], [24], [26,62], [−2,62], [6,88]),
    ([5], [7], [33], [28,47], [4,53], [20,54]),
    ([6], [8], [26], [30,31], [−4,31], [18,59]),
    ([7], [8], [31], [30,31], [0,69], [0,47]),
    ([8], [10], [35], [34,00], [1,00], [1,00]),
    ([9], [10], [29], [34,00], [−5,00], [25,00]),
    ([10], [12], [43], [37,69], [5,31], [28,21]),
    ([11], [13], [37], [39,53], [−2,53], [6,41]),
    ([12], [14], [43], [41,38], [1,62], [2,64]),
    ([13], [15], [41], [43,22], [−2,22], [4,93]),
    ([14], [18], [52], [48,75], [3,25], [10,54]),
    ([15], [18], [47], [48,75], [−1,75], [3,07]),
    ([Total], [150], [510], [510,00], [0,00], [161,74]),
  titulo: [Valores observados, estimados y residuos de 15 envíos de una empresa de logística. 12 de octubre de 2026], fuente: [Elaboración propia a partir de los datos de la sección 2.2.], total: true, ancho: 10cm, columnas: (1.4cm,) * 6)

La suma de los errores al cuadrado, $sum_(i=1)^n e_i^2$, se expresa en unidades al cuadrado (minutos al cuadrado) y crece con la cantidad de datos, por lo que no resulta adecuada para comunicar ni para comparar. Para expresar el error en las unidades de $Y$ se calcula el error estándar de estimación.

#defi("Error estándar de estimación")[Es la raíz cuadrada de la suma de los errores al cuadrado dividida por $n - 2$:
#formula([Error estándar de estimación], $s_e = sqrt((sum_(i=1)^n e_i^2) / (n - 2))$)]

El error estándar de estimación mide la dispersión de los valores observados alrededor de la recta de regresión, y está en las unidades de la variable explicada. Se divide por $n - 2$ porque, para calcular los residuos, se estimaron dos parámetros ($a$ y $b$) con los mismos datos: con solo dos puntos, la recta pasa por ambos y no queda información disponible para medir el error.

#ejemplo("Empresa de logística")[
$ 
s_e = sqrt(161\,74 \/ 13) approx 3,53 "minutos."
$
#lectura[Los tiempos de entrega observados se apartan de los estimados por la recta, en promedio, alrededor de 3,5 minutos. Al informar un tiempo estimado, la empresa debe considerar ese margen, que resulta moderado en relación con tiempos de entrega de entre 19 y 52 minutos.]]

#tener[Usamos la notación $S_e$ para no confundir el error estándar de estimación con la covarianza (un concepto que no se aborda en este curso). Excel lo informa como «Error típico» y lo calcula con la función ERROR.TIPICO.XY.]

#sec("2.6", [Descomposición de la variación y coeficiente de determinación], min: 15)

#pregunta("Cooperativa de trabajo")[Una cooperativa textil estimó una recta para las prendas que confecciona cada asociado según su antigüedad, y la empresa de logística, una para el tiempo según la distancia. Una está en prendas y la otra en minutos: ¿cómo saber cuál ajusta mejor?]

Se requiere una medida relativa, sin unidades. La idea consiste en comparar el error de la recta con el que se cometería sin utilizar $X$: si para estimar el tiempo de entrega se prescindiera de la distancia, la mejor estimación sería el promedio $overline(Y)$.

#defi("Variación total, explicada y no explicada")[La *variación total* (SST) es la suma de los cuadrados de los desvíos de los valores observados respecto de su media. La *variación explicada* (SSR) es la suma de los cuadrados de los desvíos de los valores estimados por la recta respecto de esa media. La *variación no explicada* (SSE) es la suma de los errores al cuadrado. La variación total es la suma de las otras dos:
#formula([Descomposición de la variación], $underbrace(sum_(i=1)^n (y_i - overline(Y))^2, "SST") = underbrace(sum_(i=1)^n (hat(y)_i - overline(Y))^2, "SSR") + underbrace(sum_(i=1)^n (y_i - hat(y)_i)^2, "SSE")$)]

La variación total mide cuánto varían los valores observados alrededor de su media; la explicada es la parte debida a la relación con $X$, y la no explicada, la parte debida a otros factores.

#figura([Descomposición del desvío total de un envío de 18 km y 52 min en desvío explicado por la recta y desvío no explicado. Empresa de logística de la ciudad de Santa Fe. 12 de octubre de 2026],
  {
    let b = 627 / 340
    let a = 34 - b * 10
    let ym = 34
    let (x0, y0) = (18, 52)
    let yh = a + b * x0
    let ROJO = rgb("#de5552")
    let OSC = rgb("#2b3440")
    let W = 10cm
    let H = 5cm
    let L = 26pt
    let R = 84pt
    let T = 6pt
    let B = 22pt
    let X(x) = L + (W - L - R) * x / 20
    let Y(y) = T + (H - T - B) * (60 - y) / 60
    let seg(x1, y1, x2, y2, st) = place(top + left, line(start: (X(x1), Y(y1)), end: (X(x2), Y(y2)), stroke: st))
    let rot(y, cuerpo) = place(top + left, dx: X(19.6), dy: Y(y) - 7pt, box(width: R - 4pt, text(size: 5.8pt, cuerpo)))
    stack(dir: ttb, spacing: 4pt,
      box(width: W, height: H, {
        for val in range(0, 61, step: 10) {
          place(top + left, dx: L, dy: Y(val), line(length: W - L - R, stroke: 0.4pt + rgb("#eef1f4")))
          place(top + left, dy: Y(val) - 3pt, box(width: L - 4pt, align(right, text(size: 5.4pt, fill: TMUTE, str(val)))))
        }
        for val in range(0, 21, step: 2) {
          place(top + left, dx: X(val) - 5pt, dy: H - B + 2pt, box(width: 10pt, align(center, text(size: 5.4pt, fill: TMUTE, str(val)))))
        }
        place(top + left, dx: L, dy: H - B, line(length: W - L - R, stroke: 0.5pt + TLINE))
        place(top + left, dx: L, dy: T, line(start: (0pt, 0pt), end: (0pt, H - B - T), stroke: 0.5pt + TLINE))
        place(top + left, dx: L, dy: H - 9pt, box(width: W - L - R, align(center, text(size: 5.8pt)[X: distancia del envío (km)])))
        place(top + left, dx: -2pt, dy: T - 1pt, text(size: 5.8pt)[Y (min)])
        // media y recta
        seg(0, ym, 20, ym, (paint: TMUTE, thickness: 0.6pt, dash: "dashed"))
        place(top + left, dx: X(0.3), dy: Y(ym) - 9pt, text(size: 5.8pt, fill: TMUTE)[$overline(Y) = 34$])
        seg(0, a, 20, a + b * 20, 0.9pt + TB)
        // puntos
        for (x, y) in LP {
          place(top + left, dx: X(x) - 2.2pt, dy: Y(y) - 2.2pt, circle(radius: 2.2pt, fill: rgb("#9fb7cf"), stroke: 0.4pt + white))
        }
        // desvíos del envío destacado
        seg(x0, ym, x0, yh, 1.6pt + TB)
        seg(x0, yh, x0, y0, 1.6pt + ROJO)
        seg(x0, y0, 19.2, y0, (paint: OSC, thickness: 0.4pt, dash: "dotted"))
        seg(19.2, ym, 19.2, y0, 0.8pt + OSC)
        seg(19.0, y0, 19.4, y0, 0.8pt + OSC)
        seg(19.0, ym, 19.4, ym, 0.8pt + OSC)
        place(top + left, dx: X(x0) - 2.8pt, dy: Y(y0) - 2.8pt, circle(radius: 2.8pt, fill: OSC, stroke: 0.6pt + white))
        place(top + left, dx: X(x0) - 2pt, dy: Y(yh) - 2pt, circle(radius: 2pt, fill: white, stroke: 0.8pt + TB))
        rot(56.5, text(fill: ROJO)[*No explicado* \ $y_i - hat(y)_i$ = 3,25])
        rot(46, text(fill: OSC)[*Total* \ $y_i - overline(Y)$ = 18])
        rot(36.5, text(fill: TB)[*Explicado* \ $hat(y)_i - overline(Y)$ = 14,75])
      }),
      align(center, text(size: 5.8pt, fill: TMUTE)[
        #box(baseline: -2pt, line(length: 10pt, stroke: 0.9pt + TB)) recta $hat(Y) = 15,56 + 1,844 X$ #h(6pt)
        #box(baseline: -2pt, line(length: 10pt, stroke: (paint: TMUTE, thickness: 0.6pt, dash: "dashed"))) media de $Y$ #h(6pt)
        #box(circle(radius: 2.4pt, fill: OSC)) envío observado #h(6pt)
        #box(circle(radius: 2pt, fill: white, stroke: 0.8pt + TB)) valor estimado por la recta
      ])
    )
  },
  fuente: [Elaboración propia de la cátedra sobre datos del sistema de seguimiento de envíos de la empresa (datos ficticios).])

#defi("Coeficiente de determinación")[Es el cociente entre la variación explicada y la variación total:
#formula([Coeficiente de determinación], $r^2 = "SSR" / "SST" = 1 - "SSE" / "SST"$)]

El coeficiente de determinación mide la proporción de la variación total de la variable explicada que es explicada por la variación de la variable explicativa, en el modelo lineal. Toma valores entre 0 y 1 (o entre 0 % y 100 %).

#ejemplo("Empresa de logística y cooperativa textil")[En la logística, SST $= 1.318$ y SSE $= 161,74$, de modo que $r^2 = 1 - 161,74 \/ 1.318 approx 0,877$. En la cooperativa textil, con 10 asociados, SST $= 410,9$ y SSE $= 346,3$: $r^2 approx 0,157$.

#lectura[Aproximadamente el 87,7 % de la variación del tiempo de entrega se explica por la variación de la distancia, en el modelo lineal. En la cooperativa, la antigüedad explica solo el 15,7 % de la variación de las prendas confeccionadas: si bien la recta puede calcularse, su capacidad explicativa es baja, y otros factores (el tipo de prenda, la máquina, el turno) tienen mayor incidencia.]]

#tener[Un $r^2$ bajo no implica ausencia de relación entre las variables: puede deberse a que intervienen muchos otros factores. ]

#sec("2.7", [Coeficiente de correlación lineal], min: 15, video: 4)

#pregunta("Tienda online")[La inversión en publicidad digital y los pedidos de una tienda online, ¿qué tan fuerte es su relación? ¿Y en qué sentido?]

#defi("Coeficiente de correlación lineal")[Es el cociente entre la suma de los productos de los desvíos de $X$ y de $Y$ respecto de sus medias y la raíz cuadrada del producto de las sumas de sus desvíos al cuadrado:
#formula([Coeficiente de correlación lineal], $r = (sum_(i=1)^n (x_i - overline(X))(y_i - overline(Y))) / sqrt(sum_(i=1)^n (x_i - overline(X))^2 dot sum_(i=1)^n (y_i - overline(Y))^2)$)]

El coeficiente de correlación lineal mide la intensidad y el sentido de la relación lineal entre dos variables numéricas. Toma valores entre $-1$ y $1$: los valores $-1$ y $1$ indican correlación perfecta; los cercanos a 0, correlación débil; los negativos, relación inversa; los positivos, relación directa.

En la regresión lineal simple, el valor absoluto de $r$ es la raíz cuadrada de $r^2$, y su signo es el mismo que el de la pendiente $b$.

#ejemplo("Empresa de logística")[$r = 627 \/ sqrt(340 dot 1.318) approx 0,937$, que coincide con $sqrt(0\,877)$ con signo positivo, porque $b > 0$.

#lectura[La relación lineal entre la distancia y el tiempo de entrega es directa y fuerte.]]

#tener[El coeficiente $r$ mide únicamente la relación *lineal*. Dos variables pueden estar fuertemente relacionadas de otra forma y presentar un $r$ cercano a cero; por eso, el análisis comienza siempre con el diagrama de dispersión.]

#video([Regresión lineal: diagrama de dispersión, recta de regresión y coeficiente de correlación con Excel], "https://youtu.be/9MYAIMWJRYs", dur: [3 min])[Paso a paso para construir el diagrama de dispersión, agregar la recta de regresión con su ecuación y obtener $b$, $a$, $hat(Y)$, $r$, $r^2$ y $S_e$ con las funciones de Excel y la herramienta Regresión.]

#leer([Lind, D., Marchal, W. y Wathen, S. _Estadística aplicada a los negocios y la economía_.], [Capítulo 13: regresión lineal y correlación], "https://drive.google.com/drive/u/0/folders/1BniWiQ1WdP2yTPKjgXw_fOFuGjnzXSGE")[Diagrama de dispersión, coeficiente de correlación, recta de mínimos cuadrados, error estándar de estimación y coeficiente de determinación, con ejemplos de negocios.]

#sec("2.8", [Correlación no implica causalidad], min: 10)

#pregunta("Recursos humanos")[Las empresas que más invierten en capacitación son las que tienen mayores ganancias. ¿La capacitación genera las ganancias?]

La correlación entre dos variables no prueba que una sea causa de la otra. Existen al menos tres situaciones en las que puede observarse una correlación sin que exista esa relación causal:
- *Dirección incorrecta.* La relación causal puede tener el sentido inverso: las empresas con mayores ganancias pueden destinar más recursos a la capacitación.
- *Tercera variable.* Ambas variables dependen de una tercera. En una ciudad, los días con mayores ventas de helados son también los de más consultas en las guardias, no porque el consumo de helados genere consultas, sino porque ambas aumentan con la temperatura. Del mismo modo, en los incendios, a mayor cantidad de bomberos enviados se registran mayores daños: ambas variables dependen de la magnitud del incendio.
- *Tendencia común en el tiempo.* Dos series que crecen a lo largo del tiempo presentan correlaciones elevadas, como las ventas en pesos corrientes y los seguidores de una cuenta en redes sociales. Al deflactar las ventas con el IPC, la correlación puede disminuir considerablemente.

#tener(titulo: [UNA PREGUNTA ÉTICA])[Una correlación mal interpretada puede conducir a decisiones injustas o costosas: recortar un programa, atribuir responsabilidades a un área o invertir donde no corresponde. Antes de afirmar una relación causal, es necesario analizar qué otras variables podrían explicar la relación y si los datos disponibles permiten distinguir su efecto.]

#sec("2.9", [El modelo de regresión y sus supuestos], min: 20, video: 3)

#pregunta("Obra social")[Una obra social estimó el gasto mensual en medicamentos de sus afiliados según la edad. ¿La recta se equivoca lo mismo con un afiliado de 25 años que con uno de 75?]

Los datos con los que se estima la recta constituyen, en general, una muestra. Para la población se postula un modelo:

#formula([Modelo de regresión lineal simple], $Y = alpha + beta X + epsilon$)

$alpha$ y $beta$ son los *parámetros* del modelo: características de la población, desconocidas. $a$ y $b$ son sus *estimadores*, calculados con la muestra; el valor que toman en una muestra en particular es el *estimado*. $epsilon$ es el *término de error*: da cuenta de la variabilidad de $Y$ que no explica la relación lineal con $X$. Como $epsilon$ no se observa, se lo analiza a través de los residuos $e_i$.

#tabla(([], [Supuesto], [Cómo se analiza]), ([1], [Linealidad], [Diagrama de dispersión; residuos sin forma de curva.]),
    ([2], [El error tiene media cero], [Los residuos de mínimos cuadrados suman siempre cero.]),
    ([3], [Varianza constante (homocedasticidad)], [Gráfico de residuos: la dispersión no cambia con $X$ o con $hat(Y)$.]),
    ([4], [Independencia de los errores], [Los residuos no muestran patrones según el orden o los grupos de datos.]),
    ([5], [Distribución normal del error], [Se retoma en las unidades de probabilidad e inferencia.]),
  titulo: [Supuestos del modelo de regresión lineal simple], fuente: [Elaboración propia de la cátedra.], alinear: (center, left, left), columnas: (0.6cm, 4cm, 1fr))

#ejemplo("Obra social")[Con 20 afiliados de entre 22 y 79 años, la recta estimada del gasto mensual en medicamentos (en miles de \$) según la edad es $hat(Y) = 13,3 + 0,36 X$, con $r^2 approx 0,40$.

#figura([Residuos de la recta del gasto mensual en medicamentos según la edad de 20 afiliados de una obra social. Septiembre de 2026],
  dispersion(ED.zip(RES), xmin: 20, xmax: 80, xpaso: 10, ymin: -20, ymax: 20, ypaso: 5,
    ancho: 10cm, alto: 4.4cm, xlab: [X: edad del afiliado (años)], ylab: [Residuo (miles de \$)], radio: 3pt, cero: true),
  fuente: [Área de prestaciones de la obra social (datos ficticios).])

#lectura[La dispersión de los residuos aumenta con la edad: el error de la recta es reducido para los afiliados jóvenes y considerablemente mayor para los de más edad. No se verifica el supuesto de varianza constante. Para la obra social, un único margen de error no resulta válido para todos los afiliados: la estimación del gasto de los afiliados mayores es menos precisa.]]

#tener[Los errores pueden no ser independientes aunque los datos no estén ordenados en el tiempo. Si las unidades forman grupos que comparten un factor no incluido en el modelo (sucursales de una misma zona, clientes de un mismo canal de compra), los residuos de un mismo grupo tienden a parecerse entre sí. Con datos mensuales o anuales, la dependencia en el tiempo se estudia en la unidad de Series.]

#sec("2.10", [Asociación entre atributos: coeficiente de contingencia], min: 25)

#pregunta("Cooperativa eléctrica")[Una cooperativa quiere promover el pago de la factura por la app. ¿El medio de pago que eligen los asociados depende de la zona donde viven?]

Cuando al menos una de las variables está medida en escala nominal, no corresponde estimar una recta ni calcular $r$. La relación se analiza mediante una *tabla de contingencia*.

#ejemplo("Cooperativa eléctrica")[La cooperativa relevó el medio de pago de la factura de septiembre de 2026 en una muestra de 400 asociados.

#tabla(([Medio de pago], [Urbana], [Periurbana], [Rural], [Total]), ([Débito automático], [120], [35], [15], [170]),
    ([App], [40], [40], [25], [105]),
    ([Ventanilla], [20], [30], [75], [125]),
    ([Total], [180], [105], [115], [400]),
  titulo: [Asociados de una cooperativa eléctrica según medio de pago de la factura, por zona. Septiembre de 2026], fuente: [Área comercial de la cooperativa (datos ficticios).], total: true, columnas: (3.4cm, 2cm, 2cm, 2cm, 1.6cm))

Como las zonas tienen distinta cantidad de asociados, se comparan los porcentajes calculados sobre el total de cada categoría de la variable explicativa (la zona):

#tabla(([Medio de pago], [Urbana], [Periurbana], [Rural]), ([Débito automático], [66,7], [33,3], [13,0]),
    ([App], [22,2], [38,1], [21,7]),
    ([Ventanilla], [11,1], [28,6], [65,2]),
    ([Total], [100,0], [100,0], [100,0]),
  titulo: [Asociados de una cooperativa eléctrica según medio de pago de la factura (%), por zona. Septiembre de 2026], fuente: [Elaboración propia a partir de los datos del área comercial.], total: true, columnas: (3.4cm, 2cm, 2cm, 2cm))

#lectura[Las distribuciones por columna difieren notablemente: en la zona urbana predomina el débito automático y en la rural, el pago en ventanilla. El medio de pago está asociado con la zona.]]

#tener[Si no hubiera asociación, todas las columnas se parecerían a la distribución del total. Esa es la idea de las *frecuencias esperadas*: las que se tendrían si las variables fueran independientes.]

#recurso([¿Hay asociación?], "https://servicios.unl.edu.ar/aulavirtual/fce/pluginfile.php/216942/mod_resource/content/1/3_tablero_asociacion.html", etiqueta: ([AULA VIRTUAL], [TABLERO \ INTERACTIVO]))[Se trabaja en grupos en la clase 4: filtrar por categoría en dos casos de Grano Litoral y ver cuándo cambia el reparto de la otra variable (asociación) y cuándo no (independencia).]

#formula([Frecuencia esperada], $e_(i j) = ("total de la fila" i dot "total de la columna" j) / n$)
#formula([Estadístico ji cuadrado], $chi^2 = sum_(i=1)^f sum_(j=1)^c (o_(i j) - e_(i j))^2 / e_(i j)$)

donde $o_(i j)$ es la frecuencia observada en la fila $i$ y la columna $j$, $f$ es la cantidad de filas y $c$, la cantidad de columnas. El estadístico $chi^2$ es mayor o igual que cero y crece cuanto más se alejan las frecuencias observadas de las esperadas. Su valor depende de $n$, por eso se usa una medida relativa:

#formula([Coeficiente de contingencia de Pearson], $C = sqrt(chi^2 / (chi^2 + n))$)
#formula([Valor máximo de C], $C_"máx" = sqrt((k - 1) / k)$)

donde $k$ es la menor cantidad de categorías entre las dos variables. $C$ toma valores entre 0 (sin asociación) y $C_"máx"$; el cociente $C \/ C_"máx"$ va de 0 a 1 y permite comparar tablas de distinto tamaño.

#ejemplo("Cooperativa eléctrica")[Frecuencias esperadas: por ejemplo, para débito automático en la zona urbana, $e_(1 1) = 170 dot 180 \/ 400 = 76,5$. Todas las esperadas superan 5.
$ chi^2 = (120 - 76,5)^2 / (76,5) + (35 - 44,6)^2 / (44,6) + dots + (75 - 35,9)^2 / (35,9) approx 123,97 $
$ C = sqrt((123\,97) / (123\,97 + 400)) approx 0,49 wide C_"máx" = sqrt(2 \/ 3) approx 0,82 wide C \/ C_"máx" approx 0,60 $

#lectura[Existe una asociación moderada entre la zona y el medio de pago. Para promover el uso de la app, la cooperativa no debería aplicar la misma estrategia en todas las zonas: en la zona rural, el esfuerzo debería dirigirse a quienes pagan en ventanilla.]]

#tener[Se recomienda que cada celda tenga al menos 5 observaciones *esperadas*. Si alguna tiene menos, se agrupan categorías vecinas que tengan sentido juntas (por ejemplo, «seguro que no» con «probablemente no»). Al agrupar se gana estabilidad, pero se pierde detalle.]

#sec("2.11", [Correlación por rangos de Spearman], min: 20, video: 3)

#pregunta("Fundación")[Dos evaluadores de una fundación ordenaron ocho proyectos comunitarios del mejor al peor. ¿Tienen criterios parecidos?]

Cuando las dos variables están medidas en escala ordinal, o una es ordinal y la otra numérica, interesa únicamente el orden. Los valores se reemplazan por sus *rangos* (el lugar que ocupan en el ordenamiento) y se mide la concordancia entre ambos ordenamientos.

#defi("Coeficiente de correlación por rangos de Spearman")[Es el coeficiente de correlación lineal aplicado a los rangos. Cuando no hay empates, se calcula como
#formula([Coeficiente de Spearman], $r_s = 1 - (6 sum_(i=1)^n d_i^2) / (n (n^2 - 1))$)<f-spearman>
donde $d_i$ es la diferencia entre los rangos de la unidad $i$ en las dos variables.]

El coeficiente de Spearman mide la intensidad y el sentido de la concordancia entre los órdenes de dos variables, y toma valores entre $-1$ (discordancia perfecta) y $1$ (concordancia perfecta).

#ejemplo("Fundación")[
#tabla(([Proyecto], [Evaluadora 1], [Evaluador 2], [$d_i$], [$d_i^2$]), ([A], [1], [2], [−1], [1]), ([B], [2], [1], [1], [1]), ([C], [3], [4], [−1], [1]), ([D], [4], [3], [1], [1]),
    ([E], [5], [7], [−2], [4]), ([F], [6], [5], [1], [1]), ([G], [7], [8], [−1], [1]), ([H], [8], [6], [2], [4]),
    ([Total], [], [], [0], [14]),
  titulo: [Rangos asignados por dos evaluadores a ocho proyectos comunitarios de una fundación santafesina. Convocatoria 2026], fuente: [Comité de evaluación de la fundación (datos ficticios).], total: true, ancho: 10cm, columnas: (1.8cm, 2.2cm, 2.2cm, 1.2cm, 1.2cm))

$ r_s = 1 - (6 dot 14) / (8 (64 - 1)) = 1 - 84 / 504 approx 0,83 $

#lectura[Existe una concordancia alta entre los dos evaluadores: ordenan los proyectos de manera similar. La fundación cuenta con evidencia de que los criterios de evaluación se aplican de forma consistente.]]

#tener[Cuando hay empates, a cada valor empatado se le asigna el promedio de los rangos que ocupan (si dos valores comparten los lugares 2 y 3, a ambos les corresponde 2,5). Con empates la fórmula @f-spearman es aproximada; el valor exacto se obtiene calculando $r$ entre los rangos. En Excel: JERARQUIA.MEDIA para los rangos y COEF.DE.CORREL entre ellos.]

#video([Asociación de atributos], "https://youtu.be/b18Q8vzyzbo", dur: [3 min])[Paso a paso para armar una tabla de contingencia con una tabla dinámica, calcular las frecuencias esperadas y obtener los valores de $chi^2$ y $C$]

#leer([Lind, D., Marchal, W. y Wathen, S. _Estadística aplicada a los negocios y la economía_.], [Capítulos 15 y 16: métodos no paramétricos (tablas de contingencia y análisis de datos ordinales)], "https://drive.google.com/drive/u/0/folders/1BniWiQ1WdP2yTPKjgXw_fOFuGjnzXSGE")[Amplía el análisis de tablas de contingencia y el coeficiente de correlación por rangos.]

#pagebreak(weak: true)
#sec("2.12", [¿Qué incorporamos al tablero construido en la Unidad 1?], min: 20)

En la Unidad 1, el tablero de la semana del 14 al 20 de septiembre se construyó con dos reglas: que entrara en una sola pantalla y que estuviera escrito en el lenguaje de la dueña. Para incorporar lo trabajado en esta unidad se agregaron dos gráficos y, para respetar la primera regla, se quitó «¿Cómo nos pagan?». En la versión interactiva del aula virtual se puede filtrar por canal, día y hora, mover la cantidad de productos para estimar el monto y tocar una compra para ver su error: #link("https://aula-virtual/pegar-enlace-tablero-u2")[ir al tablero]

#tablero()

#ttl[Para trabajar en clase, en grupos: analicen las decisiones que se tomaron.]
+ Para que el tablero siga entrando en una pantalla se quitó «¿Cómo nos pagan?». ¿Se perdió información? ¿Dónde aparece ahora? ¿Qué otro gráfico podría haberse quitado y con qué consecuencias?
+ La recta se estimó solo con las compras del salón; con las 925 compras, $r approx 0,16$. Filtren por canal: ¿por qué se debilita la relación lineal al mezclar los canales? ¿Qué supuesto del modelo está en juego?
+ La ordenada al origen es $-125$ y el tablero no la interpreta. ¿Por qué? Muevan la cantidad de productos hasta 9 o 10: ¿qué muestra el tablero y por qué no da un valor estimado?
+ La cantidad de productos toma valores enteros y muchos puntos coinciden, por eso se separaron levemente en sentido horizontal. ¿Qué se gana con esa decisión y qué riesgo tiene? ¿Qué alternativa propondrían?
+ El texto dice que la cantidad de productos «explica el 87 % de la variación del monto». ¿Es una traducción fiel de $r^2$ para la dueña? ¿Podría leerse como una relación de causa y efecto? Propongan otra redacción.
+ El tablero informa $C \/ C_"máx" approx 0,47$ entre el canal de venta y el medio de pago. Verifíquenlo con Excel y calculen el coeficiente sin PedidosYa. Si PedidosYa figura con el 100 % de los pagos en QR por la forma en que se registran, ¿se trata de una asociación o de un efecto del registro de los datos? ¿Qué valor corresponde informar?
+ El tablero traduce $b$ y $r^2$ en frases y muestra $C \/ C_"máx"$ en una escala de 0 a 1, con los valores técnicos en letra chica. ¿Qué medidas deberían figurar en un informe técnico y cuáles en el tablero de la dueña? ¿Por qué?
+ ¿Qué decisión de gestión puede apoyar cada gráfico nuevo? Pensando en el local de Ciudad Universitaria, ¿agregarían o cambiarían alguno? ¿Cuál quitarían para que siga entrando en una pantalla?

#ideas-clave(
  [Las relaciones de la gestión son estadísticas, no determinísticas: la recta da un promedio estimado y siempre deja un error.],
  [Antes de calcular, se define cuál es la variable explicativa y cuál la explicada, y se mira el diagrama de dispersión.],
  [La recta de mínimos cuadrados es la que hace mínima la suma de los errores al cuadrado y pasa por $(overline(X) ; overline(Y))$.],
  [La pendiente se interpreta como cambio promedio estimado; la interpretación de la ordenada es válida solo si tiene sentido; nunca se extrapola fuera del rango observado de la variable explicativa.],
  [$s_e$ dice cuánto se equivoca la recta en las unidades de $Y$; $r^2$, qué proporción de la variación explica; $r$, la intensidad y el sentido de la relación lineal.],
  [Correlación no implica causalidad: antes de afirmar una causa, se analiza el contexto],
  [Los gráficos de residuos permiten analizar si se cumplen los supuestos del modelo.],
  [Con variables ambas en escalas nominales se usa el coeficiente de contingencia; con ordinales, el de Spearman.Si las variables no tienen la misma escala debe bajarse la medición a la escala inferior],
  [Cada resultado obtenido con IA se verifica con el software y las conclusiones se analizan de manera crítica}],
)
