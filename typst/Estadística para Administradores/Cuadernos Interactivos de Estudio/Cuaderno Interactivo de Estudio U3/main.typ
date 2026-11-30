#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: cuaderno.with(asignatura: "ea", unidad: 3, titulo: [Series de tiempo: anticipar el comportamiento de variables de gestión], guiones: false, formulas-con-unidad: true)
#let p = colores("ea")

// Datos y figuras propias de este cuaderno
#let AN = range(2015, 2026).map(str)
#let AY = (4343, 4186, 4559, 4655, 4828, 5010, 5049, 5339, 5459, 5918, 5866)
#let QL = ("22-T1", "T2", "T3", "T4", "23-T1", "T2", "T3", "T4", "24-T1", "T2", "T3", "T4", "25-T1", "T2", "T3", "T4")
#let QY = (210.9, 160.1, 194.5, 162.8, 224.8, 173.3, 208.9, 180.3, 239.8, 182.2, 229.5, 189.5, 252.3, 192.0, 237.9, 205.7)
#let QMMC = (none, none, 183.81, 187.20, 190.65, 194.64, 198.70, 201.69, 205.38, 209.10, 211.81, 214.60, 216.88, 219.95, none, none)
#let QYD = (180.02, 182.06, 182.51, 184.29, 191.88, 197.07, 196.02, 204.11, 204.69, 207.20, 215.35, 214.52, 215.35, 218.34, 223.23, 232.86)
#let sum(a) = a.fold(0, (x, y) => x + y)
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
  set text(font: "Source Sans 3", fill: rgb("#1f2933"))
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
    #grid(columns: (1.65fr, 1fr), column-gutter: 4pt,
      tcard(nuevo: true)[#ttit([¿Cómo viene la tienda online?], s: [(millones de \$ de sept. 2026, por trimestre)], nuevo: true)
        #let QY = (2.6, 3.1, 4.1, 3.4, 4.3, 4.8, 6.4, 5.4, 7.0, 8.0, 10.2, 8.2, 11.2, 11.9, 14.8, 10.6, 12.7, 11.6)
        #let FC = (11.6, 16.63, 12.69, 15.43, 16.12)
        #let W = 9.5cm
        #let H = 3.2cm
        #let L = 0.45cm
        #let n = 22
        #let X(i) = L + (W - L) * (i + 0.5) / n
        #let Y(v) = H - 0.35cm - (H - 0.45cm) * v / 18
        #block(width: W, height: H, below: 2pt)[
          #place(top + left, dx: X(18) - (W - L) / n / 2, dy: Y(18), box(width: (W - L) / n * 4, height: Y(0) - Y(18), fill: rgb("#fff5f4")))
          #for v in (0, 6, 12, 18) {
            place(top + left, dx: L, dy: Y(v), line(length: W - L, stroke: 0.4pt + rgb("#eef1f4")))
            place(top + left, dx: 0pt, dy: Y(v) - 3pt, box(width: L - 2pt, align(right, text(size: 5.4pt, fill: TMUTE, str(v)))))
          }
          #for (i, l) in ("22-T2", "23-T1", "T4", "T3", "T2", "26-T1", "26-T4", "T3").enumerate() { place(top + left, dx: X(i * 3) - 0.4cm, dy: H - 0.3cm, box(width: 0.8cm, align(center, text(size: 5pt, fill: TMUTE, l)))) }
          #for i in range(17) { place(top + left, line(start: (X(i), Y(QY.at(i))), end: (X(i + 1), Y(QY.at(i + 1))), stroke: 1.1pt + TB)) }
          #for i in range(4) { place(top + left, line(start: (X(17 + i), Y(FC.at(i))), end: (X(18 + i), Y(FC.at(i + 1))), stroke: (paint: p.acento, thickness: 1.1pt, dash: "dashed"))) }
          #for (i, v) in QY.enumerate() { place(top + left, dx: X(i) - 1.2pt, dy: Y(v) - 1.2pt, circle(radius: 1.2pt, fill: TB)) }
          #for i in range(1, 5) { place(top + left, dx: X(17 + i) - 1.4pt, dy: Y(FC.at(i)) - 1.4pt, circle(radius: 1.4pt, fill: p.acento)) }
          #place(top + left, dx: X(18), dy: Y(1.5), text(size: 5pt, fill: p.acento)[pronóstico])
        ]
        #text(size: 6.2pt)[El cuarto trimestre es temporada alta (*+16,8 %*) y el primero, baja (*−14,9 %*). Para 2026-T4 se esperan unos *\$ 16,6 M*.]],
      tcard[#ttit([¿Cómo nos pagan?], s: [(% de las compras)])
        #v(2pt)
        #for (l, p) in (([Efectivo], 18), ([Débito], 26), ([Crédito], 13), ([QR / billetera], 43)) [
          #grid(columns: (1.6cm, 1fr), align: horizon, text(size: 6.4pt, fill: TMUTE, l),
            box(width: 100%)[#box(width: 75% * p / 43, height: 9pt, fill: TB, radius: 1pt) #h(2pt) #text(size: 6pt)[#p %]])
          #v(4pt)
        ]])
    #v(1pt)
    #text(size: 5.8pt, fill: TMUTE)[La serie de la tienda online abarca de 2022 a 2026 y no cambia con los filtros de la semana · Organización y datos ficticios · Estadística para Administradores · FCE-UNL]
  ]
}

En las unidades anteriores se trabajó, en general, con datos observados en un mismo momento. Sin embargo, buena parte de la información de una organización se registra período tras período: las ventas de cada trimestre, los asociados de cada año, las consultas de cada mes. Cuando los datos se ordenan en el tiempo, aparecen preguntas propias: ¿la variable crece o decrece en el largo plazo?, ¿hay meses o trimestres que se repiten año a año por encima o por debajo del resto?, ¿qué valor cabe esperar en los próximos períodos? En esta unidad se estudian herramientas para describir el comportamiento de una serie de tiempo, separar sus componentes y elaborar pronósticos, reconociendo los supuestos sobre los que se apoyan y sus límites.

#resultados(
  [Reconocer series de tiempo en problemas de gestión de distintas organizaciones, distinguirlas de los datos de corte transversal e identificar sus componentes.],
  [Expresar a precios constantes las series en moneda corriente antes de analizarlas.],
  [Estimar con software la tendencia lineal de una serie e interpretar sus coeficientes según la codificación del tiempo.],
  [Calcular e interpretar índices estacionales por el método de las medias móviles, incluido su ajuste, y obtener la serie desestacionalizada.],
  [Estimar la tendencia neta y elaborar pronósticos, reconociendo los supuestos en los que se apoyan y sus límites.],
  [Comunicar conclusiones para la toma de decisiones, verificando con software los resultados obtenidos con inteligencia artificial.],
)

#hoja-de-ruta()

#pagebreak()

#sec(none, [Sobre los ejemplos y la notación], min: 5, video: 0, oculta: true)
#tener(titulo: [SOBRE LOS EJEMPLOS])[Los ejemplos de este cuaderno se construyeron con fines didácticos a partir de situaciones habituales en distintas organizaciones, y son diferentes de los del caso Grano Litoral que se trabaja en las clases. Los datos son ficticios.]

#tener(titulo: [NOTACIÓN DE LA UNIDAD])[Se mantiene la notación de la Unidad 2: las variables sin subíndice van en mayúscula ($Y$, $hat(T)$, $overline(Y)$) y, con subíndice, en minúscula ($y_t$, $t$). El subíndice $t$ indica el período: $y_t$ es el valor observado de la serie en el período $t$. El tiempo se codifica con $t = 0$ en el primer período observado, $t = 1$ en el segundo, y así sucesivamente hasta $t = n - 1$; las sumatorias indican ese recorrido, por ejemplo, $sum_(t=0)^(n-1) y_t$.]

#block(fill: p.primario, inset: (x: 12pt, y: 7pt), width: 100%, above: 14pt)[#text(fill: white, weight: "bold", size: 12pt)[PARTE A · SERIES ANUALES]]

#sec("3.1", [¿Qué es una serie de tiempo?], min: 10)

#pregunta("Hospital público")[La dirección de un hospital tiene la cantidad de consultas de cada uno de los últimos diez años. ¿Qué puede saber con esos datos que no sabría con las consultas de un solo año?]

#defi("Serie de tiempo")[Es un conjunto de observaciones de una variable, registradas en períodos sucesivos de igual amplitud (años, trimestres, meses) y ordenadas cronológicamente. Se denota $y_t$, donde $t$ indica el período.]

Los datos con los que se trabajó hasta ahora eran, en general, *de corte transversal*: se observaban muchas unidades experimentales en un mismo momento, como los clientes encuestados en octubre o los envíos de un día. En una serie de tiempo se observa la misma variable a lo largo del tiempo, y el orden de los datos forma parte de la información: si se los desordena, se pierde lo que la serie dice sobre la evolución de la variable.

#tabla(([Organización], [Serie], [Periodicidad]), ([Hospital público], [Consultas en la guardia], [Anual o mensual]),
    ([Cooperativa de servicios], [Asociados activos al cierre de cada año], [Anual]),
    ([Municipio], [Recaudación de la tasa general de inmuebles], [Trimestral]),
    ([Terminal de ómnibus], [Pasajeros que salen de la terminal], [Trimestral]),
    ([Empresa de servicios], [Llamadas al centro de atención], [Mensual]),
  titulo: [Ejemplos de series de tiempo en distintas organizaciones], fuente: [Elaboración propia de la cátedra.], alinear: (left, left, left), columnas: (3cm, 1fr, 2.6cm))

#concepto("Para qué sirve analizar una serie de tiempo")[El análisis de una serie de tiempo permite *describir* cómo evolucionó una variable, *separar* los movimientos que la componen (de largo plazo, estacionales, cíclicos e irregulares) y *pronosticar* sus valores en los períodos siguientes, bajo el supuesto de que el comportamiento observado se mantiene.]

#sec("3.2", [Componentes de una serie anual], min: 20)

#pregunta("Mutual")[La comisión directiva de una mutual anuncia en la asamblea que la recaudación por cuotas sociales creció un 13 % en los últimos dos años. ¿Es una buena noticia?]

Una serie de tiempo puede pensarse como el resultado de la combinación de distintos movimientos. En las series anuales se distinguen tres:

#defi("Componentes de una serie anual")[La *tendencia* ($T$) es el movimiento de largo plazo de la serie: su crecimiento, su disminución o su estabilidad a lo largo de muchos años. El *ciclo* ($C$) está formado por oscilaciones alrededor de la tendencia que duran más de un año y no tienen una duración fija, asociadas en general a las fases de expansión y recesión de la economía. La *irregularidad* ($I$) reúne los movimientos imprevisibles, de corta duración, debidos a hechos aislados: una inundación, un conflicto gremial, una medida de gobierno.]

#subsec[Antes de analizar: series en moneda corriente]

Cuando la serie se expresa en pesos, la primera tarea es verificar si los montos están en moneda corriente. En un contexto de inflación, una serie en pesos corrientes casi siempre crece, aunque la actividad de la organización no lo haga. Como se vio en la sección 1.7, para analizar la evolución real hay que expresar los montos a precios constantes:

#formula([Monto a precios constantes], $V_t^"const" = V_t^"corr" dot "IPC"_"ref" / "IPC"_t$)

#ejemplo("Mutual")[La mutual registró la recaudación anual por cuotas sociales entre 2021 y 2025.

#tabla(([Año], [A precios corrientes (millones de \$)], [IPC (base 2021 = 100)], [A precios constantes de 2025 (millones de \$)]), ([2021], [120], [100], [1.992]),
    ([2022], [210], [195], [1.788]),
    ([2023], [480], [600], [1.328]),
    ([2024], [1.150], [1.330], [1.435]),
    ([2025], [1.500], [1.660], [1.500]),
  titulo: [Recaudación anual por cuotas sociales de una mutual santafesina, a precios corrientes y a precios constantes de 2025. Años 2021 a 2025], fuente: [Tesorería de la mutual; IPC ilustrativo (datos ficticios).], columnas: (2.4cm, 3.2cm, 2.4cm, 3.4cm))

Por ejemplo, para 2021: $120 dot 1.660 \/ 100 = 1.992$ millones de pesos de 2025.

#figura([Recaudación anual por cuotas sociales de una mutual santafesina, a precios constantes de 2025. Años 2021 a 2025],
  lineas(("2021", "2022", "2023", "2024", "2025"), (v: (1992, 1788, 1328, 1435, 1500), color: p.primario, grosor: 1.4pt),
    min: 1000, max: 2200, paso: 200, ancho: 10cm, alto: 4cm, xlab: [Año], ylab: [Millones de \$ de 2025], sombra: (2, 4)),
  fuente: [Elaboración propia a partir de los datos de la tesorería.], obs: [El sombreado marca los dos últimos años.])

#lectura[A precios corrientes, la recaudación se multiplicó por más de doce. A precios constantes, en cambio, entre 2023 y 2025 creció alrededor de un 13 % (de 1.328 a 1.500 millones de pesos de 2025), pero sigue un 25 % por debajo de 2021. El anuncio de la comisión es cierto, pero incompleto: la mutual todavía no recuperó el poder de compra de su recaudación.]]

#tener(titulo: [ELEGIR LA VENTANA, ELEGIR LA CONCLUSIÓN])[Mostrar solo un tramo de una serie puede cambiar la conclusión: el repunte de los dos últimos años de la mutual oculta una caída de más largo plazo. Al leer o presentar una serie, conviene preguntarse por qué comienza y termina en esos períodos, y si un período más largo contaría otra historia.]

#sec("3.3", [Tendencia lineal y pronóstico], min: 30)

#pregunta("Cooperativa de agua potable")[Una cooperativa de agua potable tiene que decidir si amplía la planta potabilizadora. ¿Cuántos asociados cabe esperar dentro de dos años?]

Cuando la tendencia de una serie es aproximadamente lineal, puede estimarse con la recta de mínimos cuadrados de la Unidad 2, tomando el tiempo como variable explicativa.

#formula([Recta de tendencia], $hat(T) = a + b t$)
#formula([Pendiente], $b = (sum_(t=0)^(n-1) t thin y_t - n overline(t) thin overline(Y)) / (sum_(t=0)^(n-1) t^2 - n overline(t)^2)$)
#formula([Ordenada al origen], $a = overline(Y) - b overline(t)$)

Con $t = 0, 1, dots, n - 1$, el promedio de los códigos es $overline(t) = (n - 1) \/ 2$. La *ordenada al origen* $a$ es el valor de la tendencia estimado para el primer período observado, y la *pendiente* $b$ es el cambio promedio estimado de la tendencia por período.

#ejemplo("Cooperativa de agua potable")[La cooperativa registró la cantidad de asociados activos al 31 de diciembre de cada año.

#tabla(([Año], ..AN.map(a => a.slice(2))), ([$t$], ..range(11).map(str)),
    ([Asociados], ..AY.map(v => { let s = str(v); s.slice(0, 1) + "." + s.slice(1) })),
  titulo: [Asociados activos de una cooperativa de agua potable de la provincia de Santa Fe al 31 de diciembre de cada año. Años 2015 a 2025], fuente: [Padrón de la cooperativa (datos ficticios).], obs: [Años indicados con sus dos últimas cifras.], columnas: (1.9cm,) + (1.1cm,) * 11)

Con $n = 11$: $sum_(t=0)^(n-1) t = 55$, $overline(t) = 5$, $sum_(t=0)^(n-1) y_t = 55.212$, $overline(Y) approx 5.019,27$, $sum_(t=0)^(n-1) t thin y_t = 294.892$ y $sum_(t=0)^(n-1) t^2 = 385$.
$ b = (294.892 - 11 dot 5 dot 5.019\,27) / (385 - 11 dot 5^2) = (18.832) / (110) approx 171,2 #h(1cm) a = 5.019,27 - 171,2 dot 5 approx 4.163,3 $
La recta de tendencia es $hat(T) = 4.163,3 + 171,2 t$, con $t = 0$ en 2015, y $r^2 approx 0,96$.

#figura([Asociados activos y tendencia lineal de una cooperativa de agua potable de la provincia de Santa Fe. Años 2015 a 2025],
  lineas(AN, (v: AY, color: p.primario, grosor: 1.4pt), (v: range(11).map(t => 4163.3 + 171.2 * t), color: p.acento, grosor: 1.3pt, puntos: false),
    min: 4000, max: 6500, paso: 500, ancho: 10.5cm, alto: 4.4cm, xlab: [Año], ylab: [Asociados], cada: 2),
  fuente: [Elaboración propia a partir del padrón de la cooperativa.])
#referencias((([Asociados activos], p.primario), ([Tendencia lineal], p.acento)), linea: true)

- *Pendiente.* Se estima que la cantidad de asociados aumenta en promedio unos 171 por año.
- *Ordenada al origen.* La tendencia estimada para 2015 ($t = 0$) es de unos 4.163 asociados. Con esta codificación, $a$ siempre corresponde al primer período observado.
- *Pronóstico.* Para 2027, $t = 12$: $hat(T) = 4.163,3 + 171,2 dot 12 approx 6.218$ asociados.

#lectura[La serie tiene una tendencia creciente y bastante regular: la recta explica alrededor del 96 % de la variación del número de asociados. Si el comportamiento se mantiene, la cooperativa debería prever unos 6.200 asociados para fines de 2027 y evaluar la ampliación con ese horizonte.]]

#tener[El pronóstico extrapola la tendencia fuera del período observado: supone que las condiciones que la generaron se mantienen. Es razonable a corto plazo y pierde confiabilidad a medida que el horizonte se aleja; un pronóstico para 2040 con esta recta no tendría sustento. Si la codificación cambiara (por ejemplo, $t = 1$ en 2015), cambiaría la ordenada al origen, pero no la pendiente ni los pronósticos.]

#block(fill: p.primario, inset: (x: 12pt, y: 7pt), width: 100%, above: 14pt)[#text(fill: white, weight: "bold", size: 12pt)[PARTE B · SERIES DE PERÍODOS MENORES AL AÑO]]

#sec("3.4", [Aparece la estacionalidad], min: 10)

#pregunta("Terminal de ómnibus")[En la terminal de ómnibus de una ciudad turística, los pasajeros del primer trimestre superan siempre a los del segundo. ¿Significa que la terminal pierde pasajeros cada otoño?]

Cuando los datos son trimestrales, cuatrimestrales, mensuales o de cualquier período menor al año, aparece un cuarto componente.

#defi("Variación estacional")[Es el movimiento de la serie que se repite con regularidad en los mismos períodos de cada año, debido al clima, al calendario, a las costumbres o a las normas: las vacaciones, las fiestas, el inicio de clases, los vencimientos impositivos. La cantidad de estaciones por año se indica con $L$: $L = 4$ en series trimestrales, $L = 3$ en cuatrimestrales, $L = 12$ en mensuales.]

#concepto("Modelo multiplicativo")[Se supone que el valor observado de la serie resulta del producto de sus componentes: $Y = T dot E dot C dot I$, donde $E$ es la variación estacional. En este modelo, la estacionalidad se expresa como un *porcentaje* de la tendencia: un trimestre con índice estacional de 117 % está, por efecto de la estación, un 17 % por encima del nivel que le correspondería por la tendencia-ciclo.]

#ejemplo("Terminal de ómnibus")[La terminal registró los pasajeros que salieron de ella en cada trimestre entre 2022 y 2025.

#tabla(([Año], [T1], [T2], [T3], [T4]), ([2022], [210,9], [160,1], [194,5], [162,8]),
    ([2023], [224,8], [173,3], [208,9], [180,3]),
    ([2024], [239,8], [182,2], [229,5], [189,5]),
    ([2025], [252,3], [192,0], [237,9], [205,7]),
  titulo: [Pasajeros que salieron de la terminal de ómnibus de una ciudad turística del Litoral, por trimestre (miles). Años 2022 a 2025], fuente: [Administración de la terminal (datos ficticios).], columnas: (2cm, 1.8cm, 1.8cm, 1.8cm, 1.8cm))

#figura([Pasajeros que salieron de la terminal de ómnibus de una ciudad turística del Litoral, por trimestre (miles). Años 2022 a 2025],
  lineas(QL, (v: QY, color: p.primario, grosor: 1.4pt),
    min: 140, max: 270, paso: 20, ancho: 11cm, alto: 4.4cm, xlab: [Año y trimestre], ylab: [Miles de pasajeros]),
  fuente: [Administración de la terminal (datos ficticios).])

#lectura[La serie combina una tendencia creciente con un patrón que se repite cada año: el primer trimestre (vacaciones de verano) y el tercero (vacaciones de invierno) están por encima de los otros dos. La caída del segundo trimestre no indica que la terminal pierda pasajeros, sino que es un efecto de la estación. Para evaluar la evolución de la terminal hay que separar ese efecto.]]

#recurso([Series paso a paso], "https://aula-virtual/pegar-enlace-series-paso-a-paso", etiqueta: ([AULA VIRTUAL], [HERRAMIENTA \ INTERACTIVA]))[Permite cargar una serie en Excel, indicar su periodicidad y el primer período observado, y ver cada paso: media móvil centrada, índice estacional con su ajuste, serie desestacionalizada, tendencia neta y pronóstico. Sirve para reproducir los ejemplos de las secciones 3.5 a 3.7 y para controlar el trabajo práctico.]

#sec("3.5", [Índice estacional por el método de las medias móviles], min: 35)

#pregunta("Terminal de ómnibus")[¿Cuánto más viaja la gente en verano que en el resto del año? ¿Cómo se mide ese efecto si al mismo tiempo la cantidad de pasajeros crece año a año?]

Para medir la variación estacional, primero hay que estimar la parte de la serie que no depende de la estación. Eso se logra con una media móvil de orden $L$: como promedia exactamente un año, cada estación aparece una sola vez y su efecto se compensa.

#defi("Media móvil centrada")[Es el promedio de $L$ valores consecutivos de la serie, ubicado en el centro de esos períodos. Elimina la variación estacional y gran parte de la irregularidad, y estima la tendencia-ciclo ($T dot C$). Si $L$ es impar, el promedio ya queda centrado en un período; si $L$ es par, queda ubicado entre dos períodos y se centra promediando dos medias móviles consecutivas.]

#formula([Media móvil centrada (L = 4)], $"MMC"_t = ("MM"_(t - 1\/2) + "MM"_(t + 1\/2)) / 2 , quad "MM"_(t - 1\/2) = (y_(t-2) + y_(t-1) + y_t + y_(t+1)) / 4$)
#formula([Razón a la media móvil], $r_t = y_t / "MMC"_t dot 100$)

Como $"MMC"_t$ estima $T dot C$, la razón $r_t$ conserva la variación estacional y la irregularidad. Para eliminar la irregularidad, se promedian las razones de una misma estación en los distintos años. Los $L$ promedios obtenidos deberían sumar $100 L$ (es decir, promediar 100 %), porque a lo largo de un año los efectos estacionales se compensan; como en general no lo hacen exactamente, se *ajustan*:

#formula([Índice estacional ajustado], $"IE"_j = overline(r)_j dot (100 L) / (sum_(j=1)^L overline(r)_j)$)

donde $overline(r)_j$ es el promedio de las razones de la estación $j$.

#ejemplo("Terminal de ómnibus")[
#tabla(([$t$], [Período], [$y_t$], [MM de orden 4 (entre $t - 1$ y $t$)], [$"MMC"_t$], [$r_t$ (%)]), ([0], [2022-T1], [210,9], [], [], []),
    ([1], [2022-T2], [160,1], [], [], []),
    ([2], [2022-T3], [194,5], [182,08], [183,81], [105,81]),
    ([3], [2022-T4], [162,8], [185,55], [187,20], [86,97]),
    ([4], [2023-T1], [224,8], [188,85], [190,65], [117,91]),
    ([5], [2023-T2], [173,3], [192,45], [194,64], [89,04]),
    ([6], [2023-T3], [208,9], [196,82], [198,70], [105,13]),
    ([7], [2023-T4], [180,3], [200,58], [201,69], [89,40]),
    ([8], [2024-T1], [239,8], [202,80], [205,38], [116,76]),
    ([9], [2024-T2], [182,2], [207,95], [209,10], [87,14]),
    ([10], [2024-T3], [229,5], [210,25], [211,81], [108,35]),
    ([11], [2024-T4], [189,5], [213,38], [214,60], [88,30]),
    ([12], [2025-T1], [252,3], [215,82], [216,88], [116,33]),
    ([13], [2025-T2], [192,0], [217,92], [219,95], [87,29]),
    ([14], [2025-T3], [237,9], [221,98], [], []),
    ([15], [2025-T4], [205,7], [], [], []),
  titulo: [Medias móviles y razones a la media móvil de los pasajeros de la terminal (miles)], fuente: [Elaboración propia a partir de los datos de la administración de la terminal.], columnas: (0.8cm, 1.6cm, 1.5cm, 2.6cm, 1.9cm, 2.1cm))

Por ejemplo, la primera media móvil promedia los cuatro trimestres de 2022: $(210,9 + 160,1 + 194,5 + 162,8) \/ 4 approx 182,08$, y queda ubicada entre $t = 1$ y $t = 2$. Centrándola: $"MMC"_2 = (182,08 + 185,55) \/ 2 approx 183,81$, y $r_2 = 194,5 \/ 183,81 dot 100 approx 105,81$ %.

#tabla(([Año], [T1], [T2], [T3], [T4], [Suma]), ([2022], [], [], [105,81], [86,97], []),
    ([2023], [117,91], [89,04], [105,13], [89,40], []),
    ([2024], [116,76], [87,14], [108,35], [88,30], []),
    ([2025], [116,33], [87,29], [], [], []),
    ([Promedio $overline(r)_j$], [117,00], [87,82], [106,43], [88,22], [399,47]),
    ([Índice estacional ajustado], [*117,16*], [*87,94*], [*106,57*], [*88,34*], [*400,00*]),
  titulo: [Razones a la media móvil por trimestre e índice estacional de los pasajeros de la terminal (%)], fuente: [Elaboración propia.], columnas: (3.6cm, 1.8cm, 1.8cm, 1.8cm, 1.8cm, 1.6cm))

Los promedios suman 399,47 y no 400: el factor de ajuste es $400 \/ 399,47 approx 1,0013$. Por ejemplo, $"IE"_1 = 117,00 dot 1,0013 approx 117,16$ %.

#lectura[Por efecto de la estación, en el primer trimestre salen de la terminal, en promedio, un 17,2 % más de pasajeros que los que corresponderían a la tendencia-ciclo, y en el tercero, un 6,6 % más. En el segundo y el cuarto, alrededor de un 12 % menos. La terminal puede usar estos índices para programar el personal, los servicios de limpieza y los contratos de los locales comerciales.]]

#tener[Los índices estacionales se calculan con al menos tres años completos de datos, para que cada promedio reúna varias razones. Por el modo en que se calculan, la media móvil no tiene valor en los primeros ni en los últimos $L \/ 2$ períodos de la serie.]

#sec("3.6", [Serie desestacionalizada], min: 10)

#pregunta("Terminal de ómnibus")[En el segundo trimestre de 2025 salieron 192 mil pasajeros, muchos menos que en el primero. ¿Fue un mal trimestre para la terminal?]

#defi("Serie desestacionalizada")[Es la serie que resulta de eliminar la variación estacional. Muestra cómo habría evolucionado la variable si no existiera el efecto de la estación, y permite comparar períodos consecutivos.]

#formula([Serie desestacionalizada], $y_t^d = y_t / "IE"_j dot 100$)

donde $"IE"_j$ es el índice estacional de la estación a la que pertenece el período $t$.

#ejemplo("Terminal de ómnibus")[Para el segundo trimestre de 2025: $y_(13)^d = 192,0 \/ 87,94 dot 100 approx 218,34$ miles de pasajeros. Para el primero: $y_(12)^d = 252,3 \/ 117,16 dot 100 approx 215,35$.

#figura([Pasajeros que salieron de la terminal de ómnibus de una ciudad turística del Litoral, serie observada y desestacionalizada (miles). Años 2022 a 2025],
  lineas(QL, (v: QY, color: rgb("#9fb7cf"), grosor: 1.2pt), (v: QYD, color: p.primario, grosor: 1.4pt),
    min: 140, max: 270, paso: 20, ancho: 11cm, alto: 4.4cm, xlab: [Año y trimestre], ylab: [Miles de pasajeros]),
  fuente: [Elaboración propia a partir de los datos de la administración de la terminal.])
#referencias((([Serie observada], rgb("#9fb7cf")), ([Serie desestacionalizada], p.primario)), linea: true)

#lectura[Una vez eliminado el efecto de la estación, el segundo trimestre de 2025 (218,3 mil) supera al primero (215,4 mil): no fue un mal trimestre, sino un trimestre de temporada baja. La serie desestacionalizada muestra un crecimiento sostenido de los pasajeros.]]

#sec("3.7", [Tendencia neta y pronóstico], min: 30)

#pregunta("Terminal de ómnibus")[La terminal tiene que negociar los contratos de las empresas de transporte para 2026. ¿Cuántos pasajeros cabe esperar en cada trimestre?]

#defi("Tendencia neta")[Es la recta de mínimos cuadrados ajustada a la serie desestacionalizada. Se llama *neta* porque se estima una vez eliminado el efecto estacional, que de otro modo distorsionaría la recta según la estación en la que comienza y termina la serie.]

#formula([Tendencia neta], $hat(T) = a + b t$)
#formula([Pronóstico], $hat(y)_t = hat(T)_t dot "IE"_j / 100$)

La recta se calcula con las fórmulas (3-3) y (3-4), reemplazando $y_t$ por $y_t^d$. Para pronosticar, se prolonga la tendencia neta y se le devuelve el efecto de la estación multiplicando por el índice estacional correspondiente.

#ejemplo("Terminal de ómnibus")[Con los 16 trimestres ($t = 0$ en 2022-T1): $overline(t) = 7,5$, $overline(Y^d) approx 203,09$, $sum_(t=0)^(n-1) t thin y_t^d approx 25.513,99$ y $sum_(t=0)^(n-1) t^2 = 1.240$.
$ b = (25.513\,99 - 16 dot 7\,5 dot 203\,09) / (1.240 - 16 dot 7\,5^2) approx (1.142\,74) / (340) approx 3,361 #h(1cm) a = 203,09 - 3,361 dot 7,5 approx 177,89 $
La tendencia neta es $hat(T) = 177,89 + 3,361 t$, con $r^2 approx 0,97$.

#tabla(([Trimestre], [$t$], [Tendencia neta $hat(T)_t$], [$"IE"_j$ (%)], [Pronóstico $hat(y)_t$]), ([2026-T1], [16], [231,66], [117,16], [271,4]),
    ([2026-T2], [17], [235,02], [87,94], [206,7]),
    ([2026-T3], [18], [238,38], [106,57], [254,0]),
    ([2026-T4], [19], [241,74], [88,34], [213,5]),
  titulo: [Pronóstico de los pasajeros que saldrán de la terminal de ómnibus, por trimestre (miles). Año 2026], fuente: [Elaboración propia.], columnas: (2.2cm, 1cm, 3.4cm, 2.2cm, 2.6cm))

Por ejemplo, para el primer trimestre de 2026: $hat(T)_(16) = 177,89 + 3,361 dot 16 approx 231,66$ y $hat(y)_(16) = 231,66 dot 117,16 \/ 100 approx 271,4$ miles de pasajeros.

#figura([Pasajeros que salieron de la terminal de ómnibus de una ciudad turística del Litoral (2022 a 2025) y pronóstico (2026), por trimestre (miles)],
  lineas(QL + ("26-T1", "T2", "T3", "T4"), (v: QY + (none,) * 4, color: p.primario, grosor: 1.4pt), (v: (none,) * 15 + (205.7, 271.4, 206.7, 254.0, 213.5), color: p.acento, trazo: (paint: p.acento, thickness: 1.4pt, dash: "dashed")), (v: range(20).map(t => 177.89 + 3.361 * t), color: p.secundario, grosor: 0.9pt, puntos: false),
    min: 140, max: 280, paso: 20, ancho: 11.5cm, alto: 4.4cm, xlab: [Año y trimestre], ylab: [Miles de pasajeros], cada: 2),
  fuente: [Elaboración propia a partir de los datos de la administración de la terminal.])
#referencias((([Serie observada], p.primario), ([Pronóstico], p.acento), ([Tendencia neta], p.secundario)), linea: true)

#lectura[Descontado el efecto estacional, se estima que los pasajeros aumentan en promedio unos 3.360 por trimestre. Si la tendencia y el patrón estacional se mantienen, en 2026 saldrían de la terminal unos 271 mil pasajeros en el primer trimestre y unos 207 mil en el segundo: los contratos y el personal deberían prever esa diferencia entre temporadas.]]

#tener[Si se ajustara la recta a la serie original, sin desestacionalizar, la pendiente dependería de la estación con la que comienza y termina la serie: en este ejemplo, terminar en un cuarto trimestre (temporada baja) haría parecer que el crecimiento es menor.]

#pagebreak(weak: true)
#sec("3.8", [¿Qué incorporamos al tablero?], min: 20)

#text(size: 9.5pt)[El tablero de esta unidad vuelve al de la semana de la Unidad 1 y le incorpora solo una serie de tiempo: las ventas trimestrales de la tienda online, con su pronóstico. La regresión y la asociación de la Unidad 2 no se incluyeron. En la versión interactiva del aula virtual, el botón «Sin estación» muestra la serie desestacionalizada y la tendencia neta: #link("https://servicios.unl.edu.ar/aulavirtual/fce/pluginfile.php/216981/mod_resource/content/1/Tablero_Grano_Litoral_U3.html")[#text(fill: p.recurso, weight: "bold")[ir al tablero →]]]

#v(2pt)
#tablero()
#v(1pt)

#text(size: 9.5pt, weight: "bold", fill: p.primario)[Para trabajar en clase, en grupos: analicen las decisiones que se tomaron.]
#v(-2pt)
#set enum(spacing: 5pt, indent: 0pt)
#text(size: 9.3pt)[
+ La regresión y la asociación de la Unidad 2 no se incluyeron en este tablero. ¿Por qué un tablero no acumula todo lo que se analizó? ¿Con qué criterio elegirían qué mostrar?
+ El tablero describe una semana y la serie abarca casi cinco años. ¿Tiene sentido mostrarlas juntas? ¿Por qué la serie no cambia con los filtros de canal u hora?
+ La serie está en millones de pesos de septiembre de 2026. ¿Qué vería la dueña si estuviera en pesos corrientes?
+ El texto dice que el cuarto trimestre es «temporada alta (+16,8 %)». ¿Respecto de qué? ¿Es lo mismo que decir que vende un 16,8 % más que el tercero? Propongan una redacción precisa.
+ Con el botón «Sin estación», el último trimestre (2026-T3) baja incluso sin el efecto estacional. ¿Qué le preguntarían a la dueña antes de confiar en el pronóstico?
+ El pronóstico se muestra con línea punteada y fondo de otro color. ¿Por qué importa esa diferencia? ¿Agregarían alguna advertencia?
+ ¿Hasta qué trimestre mostrarían el pronóstico? ¿Por qué no hasta 2030?
+ Si se abre el local de Ciudad Universitaria, ¿qué serie agregarían para seguir sus resultados y qué quitarían para que el tablero siga entrando en una pantalla?
]

#ideas-clave(
  [En una serie de tiempo el orden de los datos es información: se observa la misma variable período tras período.],
  [Una serie en moneda corriente se expresa a precios constantes antes de analizarla; y se mira completa, porque la ventana elegida puede cambiar la conclusión.],
  [La tendencia se estima con la recta de mínimos cuadrados; con $t = 0$ en el primer período, $a$ es la tendencia de ese período y $b$, el cambio promedio por período.],
  [La media móvil de orden $L$ elimina la estacionalidad; la razón a la media móvil, promediada por estación y ajustada, da el índice estacional.],
  [La serie desestacionalizada permite comparar períodos consecutivos; sobre ella se estima la tendencia neta.],
  [El pronóstico es la tendencia neta multiplicada por el índice estacional: vale a corto plazo y bajo el supuesto de que el comportamiento se mantiene.],
  [Cada resultado obtenido con IA se verifica con el software.],
)
