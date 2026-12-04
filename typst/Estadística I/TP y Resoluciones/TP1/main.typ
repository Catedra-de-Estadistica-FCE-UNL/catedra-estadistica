#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
#show: tp.with(asignatura: "ei", numero: 1, unidad: 1, titulo: [Estadística descriptiva], resolucion: false, resoluciones: "mostaza")
#let p = colores("ei")

#consignas[
  Un economista mide para entender y para recomendar: precios, salarios, recaudación, deuda, concentración de mercados. En este trabajo vas a recorrer los temas de la Unidad 1 en distintos ámbitos del trabajo del economista. En cada actividad, empezá por preguntarte *para qué* se hace el análisis y qué conclusión depende de él.
  - El trabajo es *individual* y está pensado para unas *20 horas de trabajo autónomo*. Cada actividad indica un tiempo estimado.
  - No se entrega: se corrige en clase en la fecha del cronograma. Las dudas se suben al *Espacio Colaborativo*.
  - Registrá todos los procedimientos y argumentos. Los cálculos son un medio: lo importante es *interpretar en el contexto económico*.
  - Cada tabla o gráfico que construyas lleva título, encabezados en contexto, unidades y fuente.
  - Junto al título de cada actividad se indican los *resultados de aprendizaje* que trabaja, tal como se enuncian al comienzo del Cuaderno Interactivo de Estudio.
  - *Demostraciones para justificar.* Varias actividades presentan los pasos de una demostración: tenés que escribir, al lado de cada paso, su justificación (una definición, una propiedad de la sumatoria o del cálculo, o una propiedad ya demostrada). Otras piden ordenar pasos, detectar errores o dar contraejemplos.
  - #semaforo-ia(declaracion: [Si usás IA, anotá una breve *declaración de uso*: qué herramienta, para qué la usaste y qué verificaste por tu cuenta. Controlá siempre los resultados con un software estadístico, como InfoStat.])
]

#aviso-resoluciones()

// =================== ACTIVIDAD 1 ===================
#actividad(titulo: [Antes de medir: ¿qué queremos saber?], tiempo: [1 h], ra: (1,), ia: "rojo")
#contexto(para: [Tres equipos de economistas necesitan datos para responder una pregunta. Antes de mirar un número, hay que tener claro qué se mide, en quiénes y si los datos sirven para la pregunta.])[
#sit("i")[*Banco Central.* Para analizar la competencia entre bancos, el área de estudios registró el 1 de octubre de 2026 la tasa nominal anual (%) que ofrecía para plazos fijos a 30 días cada uno de los bancos que operan en el país.]
#sit("ii")[*Consultora de precios.* Para anticipar el dato de inflación, una consultora relevó por internet, durante la primera semana de octubre de 2026, el precio de 300 productos de los sitios de venta en línea de tres supermercados de la ciudad de Santa Fe.]
#sit("iii")[*Observatorio de empleo.* Para estudiar la inserción laboral de los jóvenes, encuestó en septiembre de 2026 a 500 jóvenes de 18 a 29 años del aglomerado Gran Santa Fe, elegidos al azar a partir de un listado de viviendas, y registró su nivel educativo alcanzado.]
]
+ Para cada situación, definí la variable estadística, la escala de medición (si no está explícita, la más alta que puede usarse), el tipo de dato y la unidad experimental. Indicá si los datos son poblacionales o muestrales y definí la población o la muestra.
+ En la situación ii), ¿la muestra es representativa de los precios que pagan los hogares de Santa Fe? Señalá dos limitaciones del relevamiento.
+ En la situación iii), un periodista titula: «La mitad de los jóvenes santafesinos no terminó el secundario». ¿Qué tendría que verificar antes de publicarlo, además del dato?
+ Clasificá los datos de cada situación como transversales, longitudinales o de panel. ¿Qué cambiaría en la situación i) si la tasa se registrara todos los días durante un año?
#solucion[
#inc[a]
#tabla(([], [Variable estadística], [Escala y tipo de dato], [Unidad experimental], [Población o muestra]), ([i)], [Tasa nominal anual (%) para plazos fijos a 30 días ofrecida por los bancos que operan en la Argentina el 1/10/2026.], [Numérica; cuantitativo continuo], [El banco], [Población: las tasas de todos los bancos ese día.]),
  ([ii)], [Precio (en \$) de los productos en los sitios en línea de tres supermercados de Santa Fe, primera semana de octubre de 2026.], [Numérica; cuantitativo continuo], [El producto relevado], [Muestra: los 300 precios relevados.]),
  ([iii)], [Nivel educativo alcanzado por los jóvenes de 18 a 29 años del Gran Santa Fe, septiembre de 2026.], [Ordinal; cualitativo], [El joven encuestado], [Muestra aleatoria: los 500 niveles educativos registrados.]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, left, left, left, left), columnas: (0.8cm, 1fr, 2.1cm, 2.2cm, 3.4cm))

#inc[b] No necesariamente. Solo incluye tres supermercados y sus precios en línea: quedan afuera los comercios de cercanía, las ferias y los precios en góndola (que pueden diferir), y los 300 productos pueden no reflejar lo que efectivamente consumen los hogares (sus ponderaciones).

#inc[c] Que la proporción surge de una muestra aleatoria (tiene error de muestreo), que corresponde al Gran Santa Fe y no a toda la provincia, y que el nivel «secundario incompleto» incluye a jóvenes de 18 años que todavía están cursando. También, el período y la fuente.

#inc[d] Los tres son transversales: muchas unidades en un mismo momento. Si la tasa de cada banco se registrara todos los días durante un año, serían datos de panel (las mismas unidades en muchos momentos); la tasa de un solo banco a lo largo del año sería una serie de tiempo (longitudinal).
]

// =================== ACTIVIDAD 2 ===================
#actividad(titulo: [El informe de coyuntura], tiempo: [1 h], ra: (1, 2), ia: "rojo")
#contexto(para: [El área de estudios de una cámara empresaria prepara su informe trimestral de coyuntura. Con él, la comisión directiva va a decidir qué reclamos llevar al gobierno provincial.])[
Para el informe, un pasante cargó en una IA la columna «principal problema» de la encuesta a las pymes asociadas (tercer trimestre de 2026) y obtuvo esta tabla:
#align(center, box(width: 6cm, tabla(([x], [f]), ([Presión tributaria], [64]), ([Costo financiero], [38]), ([Caída de ventas], [52]), ([Costo laboral], [26]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right), columnas: (1fr, auto))))
El informe incluye, además, estos tres gráficos:
#grafico([Gráfico A · Pymes según destino principal de sus ventas. Tercer trimestre de 2026], torta((("Mercado local", 61.5, p.primario), ("Resto del país", 30, p.acento), ("Exportación", 8.5, rgb("#8fa89a")))), [Encuesta de coyuntura de la cámara.])
#grafico([Gráfico B · Pymes según medidas que tomaron frente a la caída de ventas (%). Tercer trimestre de 2026], barras-h((("Redujo stock", 58), ("Postergó inversiones", 47), ("Redujo horas extra", 31), ("Suspendió personal", 12), ("Ninguna", 9))), [Encuesta de coyuntura de la cámara.], obs: [cada pyme podía indicar más de una medida.])
#grafico([Gráfico C · Ventas reales del conjunto de las pymes (índice, 2.º trim. 2025 = 100), por trimestre], barras-v((("3.er trim. 25", 97.2), ("4.º trim. 25", 95.8), ("1.er trim. 26", 93.1), ("2.º trim. 26", 94.4), ("3.er trim. 26", 92.6)), max: 100, ancho-barra: 1.1cm), [Encuesta de coyuntura de la cámara.])
]
+ ¿Qué le falta a la tabla de la IA para que la comisión la entienda sin ayuda? Reconstruila completa.
+ ¿En qué orden van las filas? ¿Tiene sentido una columna de frecuencias acumuladas?
+ Para cada gráfico (A, B y C), indicá la variable o las variables y la unidad experimental. ¿Representa una distribución de frecuencias? Justificá.
+ El gráfico C tiene un problema que puede exagerar la caída de las ventas si alguien lo rehace con otro software. ¿Cuál es y qué regla de presentación hay que respetar?
#solucion[
#inc[a] Le faltan el título («Distribución de las pymes asociadas a la cámara según principal problema. Tercer trimestre de 2026»), encabezados en contexto («Principal problema», «Cantidad de pymes», «% de pymes») en lugar de «x» y «f», la fila de total (180 pymes), los porcentajes y la fuente. Porcentajes: presión tributaria 35,6; caída de ventas 28,9; costo financiero 21,1; costo laboral 14,4.

#inc[b] La variable es nominal: el orden lo elige quien presenta (conviene de mayor a menor frecuencia, como arriba). No tiene sentido acumular, porque las categorías no tienen un orden propio.

#inc[c]
- *A.* Destino principal de las ventas (nominal); unidad: la pyme. Sí es una distribución de frecuencias: cada pyme está en una sola categoría y los porcentajes suman 100.
- *B.* Medidas tomadas (nominal, respuesta múltiple); unidad: la pyme. No es una distribución de frecuencias: cada pyme podía indicar más de una medida y los porcentajes suman 157 %.
- *C.* Índice de ventas reales del conjunto de las pymes; unidad: el trimestre. No es una distribución de frecuencias: es una serie de tiempo y la altura de cada barra es el valor del índice, no una cantidad de casos.

#inc[d] Si el eje vertical del índice no empieza en cero (por ejemplo, en 90), una caída de 97,2 a 92,6 (−4,7 %) se vería como un derrumbe. En un gráfico de barras, el eje de los valores representados por las barras debe empezar en cero; para mostrar la evolución con un eje recortado corresponde un gráfico de líneas, aclarándolo.
]

// =================== ACTIVIDAD 3 ===================
#actividad(titulo: [¿Creció la recaudación?], tiempo: [1,5 h], ra: (2, 3), ia: "verde-claro")
#contexto(para: [El ministerio de economía de un municipio santafesino debe informar al Concejo si la recaudación propia acompañó la inflación, antes de discutir la ordenanza tributaria de 2027.])[
#ttl[Recaudación propia del municipio (millones de \$ corrientes), por tributo. Años 2024 y 2025]
#tabla(([Tributo], [2024], [2025]), ([Tasa general de inmuebles], [820], [1.050]), ([Derecho de registro e inspección], [1.240], [1.710]), ([Otros], [310], [380]), ([Total], [2.370], [3.140]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right, right), columnas: (1fr, 2.6cm, 2.6cm))
#obs[Los precios al consumidor aumentaron un 31,5 % entre diciembre de 2024 y diciembre de 2025 (INDEC). A efectos de la actividad, usá esa variación para deflactar.] \
#fuente[Secretaría de Hacienda del municipio (datos ficticios).]
]
+ Calculá la variación nominal y la variación real de cada tributo y del total, usando $r = (1 + n) \/ (1 + pi) - 1$. Representá las variaciones reales en un gráfico adecuado e interpretá.
+ Un concejal afirma: «La tasa de inmuebles subió 28 % y la inflación fue 31,5 %: perdió 3,5 puntos». Justificá cada paso de la demostración siguiente y explicá por qué el concejal exagera la pérdida.
#pasos((
  $r = (1 + n) / (1 + pi) - 1$,
  $= ((1 + n) - (1 + pi)) / (1 + pi)$,
  $= (n - pi) / (1 + pi)$,
  $(n - pi) - r = (n - pi) - (n - pi) / (1 + pi) = (n - pi) dot pi / (1 + pi)$,
))
3. A partir del último paso, ¿cuándo es una buena aproximación $r approx n - pi$? ¿Por qué en la Argentina de los últimos años conviene no usarla?
#solucion[
#inc[a]
#tabla(([Tributo], [Var. nominal], [2025 a precios de 2024], [Var. real]), ([Tasa general de inmuebles], [+28,0 %], [1.050 / 1,315 ≈ 798,5], [−2,6 %]),
  ([Derecho de registro e inspección], [+37,9 %], [1.710 / 1,315 ≈ 1.300,4], [+4,9 %]),
  ([Otros], [+22,6 %], [380 / 1,315 ≈ 289,0], [−6,8 %]),
  ([Total], [+32,5 %], [3.140 / 1,315 ≈ 2.387,8], [+0,8 %]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right, right, right), columnas: (1fr, 2.4cm, 3.2cm, 2.4cm))
Gráfico de barras bidireccional con las variaciones reales, el cero marcado, título y fuente. En términos reales, la recaudación total se mantuvo (+0,8 %) gracias al derecho de registro e inspección, que creció 4,9 %; la tasa de inmuebles y los otros tributos perdieron frente a la inflación.

#inc[b] Justificaciones: (1) definición de variación real (resultado de la proposición del cuaderno); (2) común denominador; (3) simplificación del numerador; (4) diferencia entre la aproximación y el valor exacto, sacando $(n - pi)$ como factor común. Para la tasa de inmuebles, $r = (0,28 - 0,315) \/ 1,315 approx -0,026$: perdió 2,6 %, no 3,5. La resta exagera porque no divide por $1 + pi$; la diferencia es $(n - pi) dot pi \/ (1 + pi) approx -0,0083$, casi un punto porcentual.

#inc[c] La diferencia entre $n - pi$ y $r$ es proporcional a $pi \/ (1 + pi)$: la aproximación es buena cuando la inflación es baja (con $pi = 0,02$ el error es de un 2 % de la brecha). Con inflaciones del 30 % o del 200 % anual, el error es grande y puede cambiar las conclusiones.
]

// =================== ACTIVIDAD 4 ===================
#actividad(titulo: [Productos financieros por cliente], tiempo: [1 h], ra: (2, 3), ia: "rojo")
#contexto(para: [Una cooperativa de crédito quiere diseñar un paquete de productos para los clientes que hoy usan pocos servicios.])[
#ttl[Clientes de la cooperativa según cantidad de productos financieros contratados (cuenta, tarjeta, préstamo, seguro, inversión, otros). Septiembre de 2026]
#tabla(([Cantidad de productos], [Cantidad de clientes], [Clientes con a lo sumo esa cantidad]), ([1], [18], [18]), ([2], [34], [52]), ([3], [30], [82]), ([4], [20], [102]), ([5], [12], [114]), ([6], [6], [120]), ([Total], [120], []),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (center, right, right), columnas: (1fr, 1fr, 1.5fr))
#fuente[Muestra aleatoria de la base de clientes de la cooperativa (datos ficticios).]
]
+ Definí la variable, su escala y el tipo de dato. ¿Qué gráfico corresponde?
+ Interpretá el 82 de la última columna.
+ Calculá el modo, la mediana y la media e interpretalos. ¿Qué significa una media que no es un número entero?
+ El gerente dice: «La mayoría de nuestros clientes tiene dos productos o menos». ¿Es correcto? ¿Y para todos los clientes de la cooperativa?
#solucion[
#inc[a] Cantidad de productos financieros contratados por los clientes de la cooperativa en septiembre de 2026; escala numérica; cuantitativo discreto. Corresponde un gráfico de bastones.

#inc[b] 82 clientes (68,3 %) tienen a lo sumo tres productos.

#inc[c] Modo: 2 productos (34 clientes). Mediana: $Pos Me = 121 \/ 2 = 60,5$; los datos 60.º y 61.º valen 3 (hay 52 clientes con a lo sumo 2 y 82 con a lo sumo 3), así que $Me = 3$. Media: $(1 dot 18 + 2 dot 34 + 3 dot 30 + 4 dot 20 + 5 dot 12 + 6 dot 6) \/ 120 = 352 \/ 120 approx 2,93$ productos. La media no tiene por qué ser un valor posible de la variable: si los 352 productos se repartieran por igual, cada cliente tendría 2,93.

#inc[d] No: 52 de 120 (43,3 %) tienen dos productos o menos, que no es la mayoría. Además, los datos son de una muestra aleatoria: la proporción en todos los clientes puede diferir algo.
]

// =================== ACTIVIDAD 5 ===================
#actividad(titulo: [¿Cuánto deben los deudores?], tiempo: [2 h], ra: (2, 3), ia: "verde-claro")
#contexto(para: [Un equipo de investigación económica analiza el endeudamiento de las familias con el sistema financiero para proponer una política de refinanciación.])[
#ttl[Deudores de una entidad financiera según monto de la deuda (miles de \$). Septiembre de 2026]
#tabla(([Deuda (miles de \$)], [Cantidad de deudores]), ([\[0 ; 100)], [520]), ([\[100 ; 300)], [410]), ([\[300 ; 500)], [160]), ([\[500 ; 1.000)], [80]), ([\[1.000 ; 3.000)], [30]), ([Total], [1.200]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right), columnas: (1fr, 3.5cm))
#fuente[Muestra de la cartera de la entidad (datos ficticios).] \
Un integrante del equipo graficó la tabla así:
#align(center, histograma((0, 20, 40, 60, 100, 200, 500), (420, 380, 210, 160, 90, 40), max: 450, paso: 100, ancho: 13cm, alto: 4cm,
    relleno: p.primario-medio.lighten(25%), borde: p.primario, ylab: [Cantidad de facturas], xlab: [Monto de la factura (miles de \$)], corte: false))
]
+ ¿Qué error tiene el gráfico? ¿Qué impresión equivocada produce? Construí el histograma correcto.
+ Justificá cada paso de la demostración de la propiedad del área y explicá por qué el histograma correcto la cumple y el incorrecto no.
#pasos((
  [Sea $d_i = f_i \/ A_i$ la altura del rectángulo de la clase $i$],
  $"Área"_i = d_i dot A_i = f_i / A_i dot A_i = f_i$,
  $sum_(i=1)^K "Área"_i = sum_(i=1)^K f_i = n$,
  $"Área"_i / (sum_j "Área"_j) = f_i / n = h_i$,
))
3. Calculá la media y la mediana aproximadas. ¿Qué forma tiene la distribución? ¿Qué medida describe mejor la deuda típica?
+ La política de refinanciación alcanzaría a quienes deben \$ 500.000 o más. ¿Qué porcentaje de los deudores son y, aproximadamente, qué porcentaje de la deuda total concentran? ¿Qué supuesto usaste?
#solucion[
#inc[a] Las clases tienen distinta amplitud y las alturas son las frecuencias: el rectángulo de \[1.000 ; 3.000) parece enorme por su ancho, aunque tiene solo 30 deudores, y el de \[100 ; 300) parece casi tan importante como el primero. En el histograma correcto la altura es la densidad: 5,2; 2,05; 0,8; 0,16 y 0,015 deudores por cada \$ 1.000 (o 43,33; 17,08; 6,67; 1,33 y 0,12 % por cada \$ 100.000). El primer rectángulo domina claramente.

#inc[b] Justificaciones: (1) definición de densidad de clase; (2) área de un rectángulo (base por altura) y simplificación, $A_i > 0$; (3) linealidad de la sumatoria y suma de las frecuencias absolutas igual a $n$; (4) cociente de los resultados anteriores y definición de frecuencia relativa. En el gráfico correcto, la proporción del área de cada rectángulo es la proporción de deudores de la clase; en el incorrecto, el área de cada rectángulo es $f_i dot A_i$, que pondera las frecuencias por la amplitud y distorsiona la lectura.

#inc[c] Marcas de clase: 50, 200, 400, 750 y 2.000. Media $approx (50 dot 520 + 200 dot 410 + 400 dot 160 + 750 dot 80 + 2.000 dot 30) \/ 1.200 = 292.000 \/ 1.200 approx 243,3$ miles de pesos. Mediana: $n \/ 2 = 600$; hay 520 deudores con menos de 100 y 930 con menos de 300: $Me approx 100 + (600 - 520) \/ 410 dot 200 approx 139,0$ miles de pesos. La media supera con holgura a la mediana: asimetría a la derecha. La mediana describe mejor la deuda típica.

#inc[d] Son 110 deudores, el 9,2 %. Con las marcas de clase, deben aproximadamente $750 dot 80 + 2.000 dot 30 = 120.000$ miles de pesos, el 41,1 % de la deuda total estimada (292.000). Se supuso que cada deudor de una clase debe la marca de clase. Menos de uno de cada diez deudores concentra cuatro de cada diez pesos de deuda.
]

// =================== ACTIVIDAD 6 ===================
#actividad(titulo: [Demostraciones sobre la media], tiempo: [2 h], ra: (3,), ia: "rojo")
#contexto(para: [Las propiedades de la media que se usan todo el tiempo en economía (agregar regiones, comparar promedios) tienen que estar demostradas.])[
Un observatorio informa el ingreso medio por hogar de tres regiones: Norte (400 hogares encuestados, 920 mil pesos), Centro (250 hogares, 1.150 mil pesos) y Sur (350 hogares, 780 mil pesos).
]
+ Justificá cada paso de la demostración de que la suma de los desvíos respecto de la media es cero.
#pasos((
  $sum_(i=1)^n (x_i - overline(x)) = sum_(i=1)^n x_i - sum_(i=1)^n overline(x)$,
  $= sum_(i=1)^n x_i - n overline(x)$,
  $= sum_(i=1)^n x_i - n dot 1/n sum_(i=1)^n x_i = 0$,
))
2. Los siguientes pasos demuestran que la media de la unión de dos grupos es un promedio ponderado, pero están desordenados. Ordenalos y justificá cada uno.
    #block(inset: (left: 0.4cm, y: 4pt))[
      (A) $= n_1/n overline(x)_1 + n_2/n overline(x)_2$ #h(1fr) (B) $overline(x) = 1/n (sum_("grupo 1") x_i + sum_("grupo 2") x_i)$ \
      (C) $= 1/n (n_1 overline(x)_1 + n_2 overline(x)_2)$ #h(1fr) (D) $overline(x) = 1/n sum_("todos") x_i$]
+ Extendé la propiedad a tres grupos y calculá el ingreso medio de los 1.000 hogares. ¿Por qué no es el promedio simple de las tres medias?
+ ¿Vale una propiedad análoga para la mediana? Construí un contraejemplo con dos grupos de tres datos cada uno, con las mismas medianas en ambos casos, cuyas uniones tengan medianas distintas.
+ *Verdadero o falso.* «Si a un lote de $n$ datos se le agrega un dato igual a su media, la media no cambia y la varianza disminuye». Si es verdadero, demostralo; si es falso, da un contraejemplo.
#solucion[
#inc[a] (1) Linealidad de la sumatoria: la suma de una diferencia es la diferencia de las sumas. (2) $overline(x)$ es constante: sumarla $n$ veces da $n overline(x)$. (3) Definición de media y simplificación.

#inc[b] Orden: D, B, C, A. Justificaciones: D, definición de media; B, los datos se separan en dos grupos disjuntos que forman el conjunto (propiedad asociativa); C, definición de media de cada grupo: $sum_("grupo j") x_i = n_j overline(x)_j$; A, propiedad distributiva.

#inc[c] $overline(x) = sum_j (n_j \/ n) overline(x)_j = (400 dot 920 + 250 dot 1.150 + 350 dot 780) \/ 1.000 = 928,5$ mil pesos. El promedio simple de las tres medias (950) le da el mismo peso a cada región, aunque el Centro tiene menos hogares y el ingreso más alto.

#inc[d] No. Ejemplo: grupo 1 = {1, 2, 3}, grupo 2 = {4, 5, 6}: medianas 2 y 5, mediana de la unión $(3 + 4) \/ 2 = 3,5$. Grupo 1' = {1, 2, 3}, grupo 2' = {0, 5, 100}: medianas también 2 y 5, pero la unión {0, 1, 2, 3, 5, 100} tiene mediana $(2 + 3) \/ 2 = 2,5$. Con iguales medianas y tamaños, la mediana de la unión cambia: depende de todos los datos, no solo de las medianas.

#inc[e] #vf("V") Media: $(n overline(x) + overline(x)) \/ (n + 1) = overline(x)$. Varianza: la suma de cuadrados de los desvíos no cambia, porque el nuevo dato tiene desvío 0, pero se divide por $n + 1$: $s_"nueva"^2 = (n s^2) \/ (n + 1) < s^2$, siempre que $s^2 > 0$. (Si todos los datos eran iguales, la varianza sigue siendo 0.)
]

// =================== ACTIVIDAD 7 ===================
#actividad(titulo: [Suma fija o porcentaje: la paritaria], tiempo: [1,5 h], ra: (3,), ia: "rojo")
#contexto(para: [En una paritaria, el sindicato y la cámara empresaria discuten cómo aumentar los salarios de los 400 trabajadores de una rama. El equipo económico del sindicato debe evaluar dos propuestas.])[
#ttl[Medidas descriptivas del salario bruto mensual (\$) de los trabajadores de la rama. Octubre de 2026]
#tabla(([Medida], [Valor (\$)]), ([Media aritmética], [1.400.000]), ([Mediana], [1.250.000]), ([Modo], [1.100.000]), ([Desviación estándar], [420.000]), ([Mínimo], [900.000]), ([Máximo], [3.200.000]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right), columnas: (1fr, 3.5cm))
#fuente[Registros de la rama (datos ficticios).] \
*Propuesta A (sindicato):* una suma fija de \$ 200.000 para cada trabajador. \
*Propuesta B (cámara):* un aumento del 15 % para cada trabajador.
]
+ Sin los datos individuales, completá una tabla con la media, la mediana, el modo, la desviación estándar, el rango y el coeficiente de variación actuales y con cada propuesta. Indicá la propiedad que usaste.
+ Justificá cada paso de la demostración siguiente, para una transformación $y_i = a + b x_i$ con $b > 0$ y $a + b overline(x) > 0$.
#pasos((
  $overline(y) = a + b overline(x) quad "y" quad s_y = |b| s_x = b s_x$,
  $CV_y = s_y / overline(y) dot 100 = (b s_x) / (a + b overline(x)) dot 100$,
  [Si $a = 0$: $CV_y = (b s_x) \/ (b overline(x)) dot 100 = CV_x$],
  [Si $b = 1$ y $a > 0$: $CV_y = s_x \/ (overline(x) + a) dot 100 < s_x \/ overline(x) dot 100 = CV_x$],
))
3. ¿Cuál de las dos propuestas le cuesta más a la cámara por mes? ¿Qué medida permite responder?
+ ¿A partir de qué salario un trabajador prefiere la propuesta B? ¿Qué propuesta reduce la desigualdad relativa entre los salarios? Argumentá qué otros criterios, además del estadístico, deberían pesar en la negociación.
#solucion[
#inc[a]
#tabla(([Medida], [Actual], [A (+ \$ 200.000)], [B (+ 15 %)]), ([Media aritmética], [1.400.000], [1.600.000], [1.610.000]),
  ([Mediana], [1.250.000], [1.450.000], [1.437.500]),
  ([Modo], [1.100.000], [1.300.000], [1.265.000]),
  ([Desviación estándar], [420.000], [420.000], [483.000]),
  ([Rango], [2.300.000], [2.300.000], [2.645.000]),
  ([Coeficiente de variación], [30,0 %], [26,3 %], [30,0 %]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right, right), columnas: (1fr, 2.6cm, 3cm, 3cm))
Propiedades: con $y = a + b x$, las medidas de posición se transforman como los datos ($a + b dot$ medida) y las de dispersión absoluta se multiplican por $|b|$; sumar una constante no las cambia.

#inc[b] (1) Efecto de una transformación lineal sobre la media y la desviación estándar (proposición del cuaderno); $|b| = b$ porque $b > 0$. (2) Definición de coeficiente de variación y reemplazo. (3) Simplificación de $b > 0$. (4) Con $b = 1$, el numerador no cambia y el denominador aumenta en $a > 0$: el cociente disminuye.

#inc[c] El costo total es $n dot overline(y)$: A cuesta $400 dot 200.000 = 80$ millones más por mes y B, $400 dot 0,15 dot 1.400.000 = 84$ millones más. B es más cara. La media permite responder, porque reconstruye el total.

#inc[d] B da más que A cuando $0,15 x > 200.000$, es decir, para salarios mayores que \$ 1.333.333: los trabajadores por encima de ese salario prefieren B. A reduce la desigualdad relativa (el CV baja de 30,0 % a 26,3 %); B la mantiene. Otros criterios: el poder adquisitivo de los salarios más bajos, la estructura de categorías del convenio (una suma fija achata las diferencias por calificación), la productividad y la situación de las empresas.
]

// =================== ACTIVIDAD 8 ===================
#actividad(titulo: [La varianza de la inflación], tiempo: [1,5 h], ra: (3, 8), ia: "verde-claro")
#contexto(para: [Para comparar la estabilidad de precios entre países, un equipo de investigación calcula la dispersión de la inflación mensual.])[
#ttl[Inflación mensual (%) de un país de la región. Enero a diciembre de 2025]
#align(center)[2,1 · 2,4 · 3,7 · 2,8 · 1,5 · 1,6 · 1,9 · 2,2 · 2,0 · 2,7 · 2,4 · 2,3]
#fuente[Instituto de estadística del país (datos ficticios).] \
Una IA respondió así cuando le pidieron que demostrara la fórmula de trabajo de la varianza:
#block(fill: p.primario-suave, stroke: 0.6pt + p.primario, radius: 3pt, inset: 10pt, width: 100%)[
  _(1)_ $s^2 = 1/n sum (x_i - overline(x))^2 = 1/n sum (x_i^2 - 2 x_i overline(x) + overline(x)^2)$ \
  _(2)_ $= 1/n sum x_i^2 - 2 overline(x) dot 1/n sum x_i + overline(x)^2$ \
  _(3)_ $= 1/n sum x_i^2 - 2 overline(x)^2 + overline(x)^2$ \
  _(4)_ $= 1/n sum x_i^2 + overline(x)^2$ #h(1fr) _«Por lo tanto, la varianza es la media de los cuadrados más el cuadrado de la media.»_]
]
+ Auditá la demostración: indicá qué pasos son correctos (y por qué) y cuál tiene un error. Corregilo.
+ Sin hacer cuentas, explicá por qué la conclusión de la IA no puede ser cierta (pensá en un lote con todos los datos iguales).
+ Calculá la media, la varianza (por definición y con la fórmula de trabajo), la desviación estándar y el coeficiente de variación. Comprobá con InfoStat: ¿obtenés la misma varianza? Explicá la diferencia usando $s'^2 = n \/ (n - 1) dot s^2$.
#solucion[
#inc[a] (1) Correcto: definición de varianza y cuadrado de un binomio. (2) Correcto: linealidad de la sumatoria, constantes fuera de ella y $1/n sum overline(x)^2 = overline(x)^2$. (3) Correcto: $1/n sum x_i = overline(x)$. (4) Incorrecto: $-2 overline(x)^2 + overline(x)^2 = -overline(x)^2$, no $+overline(x)^2$. La fórmula correcta es $s^2 = 1/n sum x_i^2 - overline(x)^2$.

#inc[b] Si todos los datos valen $c$, la varianza es 0; pero con la fórmula de la IA daría $c^2 + c^2 = 2c^2 > 0$ (si $c != 0$). Una fórmula que da varianza positiva para datos sin variabilidad es falsa.

#inc[c] $sum x_i = 27,6$ y $overline(x) = 2,3$ %. Por definición, $sum (x_i - overline(x))^2 = 3,82$ y $s^2 = 3,82 \/ 12 approx 0,318$. Con la fórmula de trabajo, $sum x_i^2 = 67,30$ y $s^2 = 67,30 \/ 12 - 2,3^2 = 5,608 - 5,29 approx 0,318$. $s approx 0,564$ puntos porcentuales y $CV approx 24,5$ %. InfoStat informa por defecto $s'^2 = 3,82 \/ 11 approx 0,347$ ($s' approx 0,589$), porque divide por $n - 1$: $s'^2 = 12 \/ 11 dot 0,318$.
]

// =================== ACTIVIDAD 9 ===================
#actividad(titulo: [Alquileres en dos ciudades], tiempo: [2 h], ra: (2, 3), ia: "verde-claro")
#contexto(para: [Un equipo que asesora al gobierno provincial sobre política de vivienda compara el mercado de alquileres de dos ciudades.])[
#ttl[Alquiler mensual (miles de \$) de departamentos de dos ambientes publicados en portales inmobiliarios, por ciudad. Octubre de 2026]
#tabla(([Medida], [Ciudad A], [Ciudad B]), ([Avisos relevados], [120], [90]), ([Mínimo], [280], [300]), ([Primer cuartil], [380], [400]), ([Mediana], [430], [445]), ([Tercer cuartil], [500], [490]),
  ([Máximo], [1.150], [640]), ([Media aritmética], [462], [447]), ([Desviación estándar], [128], [70]),
  ([Coeficiente de asimetría $g_1$], [1,9], [0,3]), ([Coeficiente de curtosis $g_2$], [5,2], [−0,2]),
  ([Cinco alquileres más altos], [1.150; 890; 760; 690; 670], [640; 610; 600; 590; 585]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right), columnas: (1fr, 3cm, 3cm))
#fuente[Relevamiento de portales inmobiliarios (datos ficticios).]
]
+ Interpretá en el contexto la mediana y el tercer cuartil de la ciudad A.
+ Construí los diagramas de caja comparados. Mostrá cómo identificaste los valores alejados y muy alejados.
+ ¿En qué ciudad los alquileres son más heterogéneos? Usá una medida absoluta y una relativa.
+ Interpretá $g_1$ y $g_2$ de cada ciudad y relacionalos con la posición de la media y la mediana y con los valores atípicos.
+ Un funcionario quiere informar «el alquiler promedio» de la ciudad A para fijar un subsidio. ¿Qué medida le recomendarías y por qué? ¿Qué limitación tienen los datos de avisos publicados?
#solucion[
#inc[a] En la ciudad A, la mitad de los departamentos de dos ambientes se ofrecía a 430 mil pesos o menos; el 75 %, a 500 mil o menos, y uno de cada cuatro superaba los 500 mil.

#inc[b]
- *Ciudad A.* $RIC = 500 - 380 = 120$. A la izquierda: $380 - 180 = 200$, menor que el mínimo: no hay atípicos. Alejados a la derecha: entre $500 + 180 = 680$ y $500 + 360 = 860$: 690 y 760. Muy alejados: más de 860: 890 y 1.150. La cola derecha llega hasta 670.
- *Ciudad B.* $RIC = 490 - 400 = 90$. A la izquierda: $400 - 135 = 265$: no hay atípicos. Alejados a la derecha: entre $490 + 135 = 625$ y $490 + 270 = 760$: 640. No hay muy alejados. La cola derecha llega hasta 610.
Los dos diagramas se dibujan sobre una misma escala, con símbolos distintos para alejados y muy alejados.

#inc[c] En la ciudad A: desviación estándar de 128 frente a 70 mil pesos (o RIC de 120 frente a 90) y CV de $128 \/ 462 approx 27,7$ % frente a $70 \/ 447 approx 15,7$ %.

#inc[d] A: asimetría a la derecha marcada ($g_1 = 1,9$; media 462 mayor que la mediana 430) y leptocúrtica ($g_2 = 5,2$): colas pesadas, explicadas por los cuatro valores atípicos. B: casi simétrica ($g_1 = 0,3$; media y mediana muy cercanas) y levemente platicúrtica ($g_2 approx 0$): sin colas pesadas.

#inc[e] La mediana (430 mil pesos), porque no se ve afectada por los alquileres muy altos, que tiran la media hacia arriba. Limitaciones: los avisos son precios pedidos, no los efectivamente pactados; no incluyen los alquileres que se cierran sin publicar y pueden repetirse avisos de un mismo departamento.
]

// =================== ACTIVIDAD 10 ===================
#actividad(titulo: [¿Cuán concentrado está el mercado?], tiempo: [2 h], ra: (2, 3), ia: "rojo")
#contexto(para: [La autoridad de defensa de la competencia analiza el mercado de un insumo industrial, en el que operan cinco empresas, antes de autorizar una fusión.])[
#ttl[Ventas de las empresas del mercado (millones de \$). Año 2025]
#tabla(([Empresa], [A], [B], [C], [D], [E]), ([Ventas], [40], [60], [100], [300], [500]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: center, columnas: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr))
#fuente[Autoridad de defensa de la competencia (datos ficticios).]
]
+ Construí la curva de Lorenz de las ventas y calculá el coeficiente de Gini con $G = 1 - 1/n sum_(k=1)^n (L_k + L_(k-1))$.
+ Justificá cada paso de la demostración de que, con $n$ empresas, el Gini nunca puede superar $1 - 1\/n$.
#pasos((
  [Las empresas se ordenan de menor a mayor: $L_k <= L_n = 1$ para todo $k$, y $L_0 = 0$],
  [El Gini es máximo cuando $sum_(k=1)^n (L_k + L_(k-1))$ es mínimo],
  [El mínimo se alcanza si $L_1 = dots = L_(n-1) = 0$ (una empresa concentra todas las ventas): la suma vale $L_n + L_(n-1) = 1$],
  $G_max = 1 - 1/n dot 1 = 1 - 1/n$,
))
3. *Verdadero o falso.* Demostrá o da un contraejemplo. (1) «Si las ventas de todas las empresas se expresan a precios de 2026, el Gini no cambia». (2) «Si todas las empresas aumentan sus ventas en 100 millones, el Gini no cambia».
+ Las empresas A y B quieren fusionarse. Calculá el Gini después de la fusión. ¿Aumentó o disminuyó? ¿Significa que la fusión reduce la concentración del mercado? ¿Qué mide el Gini y qué no?
#solucion[
#inc[a] Total: 1.000. Proporciones acumuladas de ventas: $L = (0,04; 0,10; 0,20; 0,50; 1)$ para $p = (0,2; 0,4; 0,6; 0,8; 1)$. $sum (L_k + L_(k-1)) = 0,04 + 0,14 + 0,30 + 0,70 + 1,50 = 2,68$ y $G = 1 - 2,68 \/ 5 = 0,464$.

#inc[b] (1) Definición de proporción acumulada con las unidades ordenadas: es creciente, empieza en 0 y termina en 1. (2) En la fórmula, la suma resta: $G$ es mayor cuanto menor es la suma. (3) Los $L_k$ son no negativos y $L_n = 1$: el menor valor posible de la suma es 1, cuando todos los $L_k$ anteriores son 0. (4) Reemplazo en la fórmula de cálculo. Con cinco empresas, $G_max = 0,8$.

#inc[c] (1) #vf("V") Expresar a precios de 2026 es multiplicar todas las ventas por la misma constante positiva: las proporciones acumuladas $L_k$ no cambian (la constante se simplifica) y el Gini tampoco. (2) #vf("F") Con ventas 140, 160, 200, 400 y 600: $L = (0,093; 0,200; 0,333; 0,600; 1)$ y $G approx 0,309 < 0,464$. Sumar una constante reduce la desigualdad relativa.

#inc[d] Con A + B = 100: ventas 100, 100, 300 y 500; $L = (0,1; 0,2; 0,5; 1)$ y $G = 1 - (0,1 + 0,3 + 0,7 + 1,5) \/ 4 = 0,35$. El Gini baja, aunque el mercado pasa a tener una empresa menos y es más concentrado. El Gini mide la desigualdad entre las empresas que están, no la cantidad de competidores; para evaluar una fusión se usan medidas de concentración como la participación de las mayores empresas o el índice de Herfindahl-Hirschman.
]

// =================== ACTIVIDAD 11 ===================
#actividad(titulo: [¿Quién accede al crédito?], tiempo: [2 h], ra: (2, 3), ia: "verde-claro")
#contexto(para: [Un ministerio de producción quiere saber si el acceso al crédito bancario de las pymes depende del sector, para diseñar una línea de garantías.])[
#ttl[Pymes según sector y acceso a crédito bancario en el último año. Septiembre de 2026]
#tabla(([Sector], [Accedió], [No accedió], [Total]), ([Industria], [48], [52], [100]), ([Comercio], [30], [70], [100]), ([Servicios], [22], [78], [100]), ([Total], [100], [200], [300]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right, right, right), columnas: (1fr, 2.6cm, 2.6cm, 2cm))
#fuente[Encuesta a pymes del ministerio (datos ficticios).]
]
+ Obtené las distribuciones condicionales del acceso al crédito según el sector y la distribución marginal. Representalas en un gráfico adecuado. ¿Hay asociación?
+ Calculá las frecuencias esperadas bajo independencia, el valor $chi^2$, el coeficiente de contingencia $C$ y $C \/ C_max$. Interpretá.
+ Justificá cada paso de la demostración de que, si se duplican todas las frecuencias de la tabla, $chi^2$ se duplica y $C$ no cambia.
#pasos((
  $e'_(i j) = ((2 f_(i dot))(2 f_(dot j))) / (2 n) = 2 e_(i j)$,
  $chi'^2 = sum_i sum_j (2 f_(i j) - 2 e_(i j))^2 / (2 e_(i j)) = 2 sum_i sum_j (f_(i j) - e_(i j))^2 / e_(i j) = 2 chi^2$,
  $C' = sqrt((2 chi^2) / (2 chi^2 + 2 n)) = sqrt(chi^2 / (chi^2 + n)) = C$,
))
4. ¿Qué conclusión sacás sobre el uso de $chi^2$ para medir la intensidad de la asociación?
+ El ministerio también ordenó siete ramas industriales según productividad y según salario medio. Calculá el coeficiente de Spearman e interpretalo.
    #align(center, tabla(([Rama], [1], [2], [3], [4], [5], [6], [7]), ([Rango por productividad], [2], [3], [5], [1], [7], [4], [6]), ([Rango por salario medio], [2], [3], [5], [1], [7], [6], [4]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left,) + (center,) * 7, columnas: (3.4cm, 0.8cm, 0.8cm, 0.8cm, 0.8cm, 0.8cm, 0.8cm, 0.8cm)))
#solucion[
#inc[a] Accedieron al crédito: 48 % de las pymes industriales, 30 % de las comerciales y 22 % de las de servicios, frente a 33,3 % del total (marginal). Gráfico de barras comparadas (o apiladas al 100 %) por sector. Las condicionales difieren: hay asociación.

#inc[b] Como cada sector tiene 100 pymes, las esperadas son 33,33 (accedió) y 66,67 (no accedió) en todas las filas. Aportes: industria 6,453 y 3,227; comercio 0,333 y 0,167; servicios 3,853 y 1,927. $chi^2 approx 15,96$; $C = sqrt("15,96" \/ "315,96") approx 0,225$; con $q = 2$, $C_max approx 0,707$ y $C \/ C_max approx 0,32$. La asociación es moderada a débil: el acceso al crédito es mayor en la industria y menor en servicios.

#inc[c] (1) Definición de frecuencia esperada con totales duplicados; se simplifica un 2. (2) Definición de $chi^2$; el factor $2^2$ del numerador sobre el 2 del denominador deja un 2, que sale de la sumatoria. (3) Definición de $C$; se simplifica el factor 2.

#inc[d] $chi^2$ crece con el tamaño de la muestra aunque la asociación sea la misma (las proporciones no cambiaron): no sirve para comparar intensidades entre tablas con distinto $n$. Para eso se usa $C$ (o $C \/ C_max$).

#inc[e] $d = (0; 0; 0; 0; 0; -2; 2)$, $sum d_i^2 = 8$ y $r_s = 1 - 6 dot 8 \/ (7 dot 48) approx 0,86$. Asociación positiva fuerte: las ramas más productivas tienden a pagar mejores salarios; solo las ramas 6 y 7 invierten su orden.
]

// =================== ACTIVIDAD 12 ===================
#actividad(titulo: [Verdadero o falso con el Panel Bursátil Litoral], tiempo: [2 h], ra: (2, 3), ia: "rojo")
#contexto(para: [Volvemos al caso de las clases: el comité del fondo de inversión recibe afirmaciones sobre las empresas del panel y necesita saber cuáles son correctas antes de decidir.])[
Indicá si cada afirmación es verdadera o falsa y justificá con los datos de la base o con las propiedades de la unidad. Si es falsa, reescribila para que sea verdadera. Salvo aclaración, los datos son del ejercicio 2025.
#vof("a")[«El ROE promedio de las empresas del panel (13,56 %) supera a la mediana (10,2 %): la distribución del ROE es asimétrica a la derecha.»]
#vof("b")[«Las empresas de capital extranjero son el 20 % de las empresas del panel; por lo tanto, concentran el 20 % de las ventas.»]
#vof("c")[«El cociente P90 / P10 de las ventas es 23,8: la empresa que más vende vende 23,8 veces lo que vende la que menos vende.»]
#vof("d")[«Como las ventas están en pesos corrientes, para calcular el coeficiente de Gini de las ventas de 2025 primero hay que deflactarlas.»]
#vof("e")[«Si las ventas se expresan en dólares, el coeficiente de variación de las ventas de cada sector no cambia.»]
#vof("f")[«El ROE promedio de las 20 empresas de energía (7 empresas, 11,2 %), bancos (8 empresas, 26,0 %) y construcción (5 empresas, 5,6 %) es $(11,2 + 26,0 + 5,6) \/ 3 approx 14,3$ %.»]
#vof("g")[«Con $Q_3 = 16,5$ % y $RIC = 9,7$, los ROE de 47,6 % y 61,3 % son valores muy alejados.»]
#vof("h")[«En 2023, el 58 % de las empresas cerró con pérdida; por lo tanto, la mediana del margen neto de 2023 es negativa.»]
#vof("i")[«La media del ROE calculada con la tabla de intervalos de clase (14,00 %) coincide con la media calculada con los 50 datos.»]
#vof("j")[«El Gini del empleo (0,434) es menor que el de las ventas (0,621): el empleo está menos concentrado entre las empresas del panel que las ventas.»]
]
#solucion[
#inc[a] #vf("V") La media mayor que la mediana indica una cola hacia los valores altos: tres agroindustriales y un banco con ROE muy elevados.

#inc[b] #vf("F") La unidad experimental es la empresa, no el peso vendido: las 10 extranjeras venden el 17,5 % del total. Reescritura: «…son el 20 % de las empresas y concentran el 17,5 % de las ventas».

#inc[c] #vf("F") El cociente compara percentiles, no extremos: la empresa que deja por debajo al 90 % vende 23,8 veces lo que la que deja por debajo al 10 %. La más grande vende unas 500 veces lo que la más chica (18.851,9 contra 37,5 miles de millones).

#inc[d] #vf("F") Por la invariancia de escala, multiplicar todas las ventas de un año por la misma constante (deflactar) no cambia la curva de Lorenz ni el Gini.

#inc[e] #vf("V") Pasar a dólares es $y = x \/ "TC"$ ($a = 0$, $b > 0$): la media y el desvío se dividen por el mismo número y el CV no cambia.

#inc[f] #vf("F") La media de la unión es el promedio ponderado: $(7 dot 11,2 + 8 dot 26,0 + 5 dot 5,6) \/ 20 approx 15,7$ %. Reescritura: «…es el promedio de las tres medias ponderado por la cantidad de empresas de cada sector, aproximadamente 15,7 %».

#inc[g] #vf("V") El límite de valores muy alejados es $Q_3 + 3 dot RIC = 16,5 + 29,1 = 45,6$ %; 47,6 y 61,3 lo superan.

#inc[h] #vf("V") Si más de la mitad de las empresas tiene margen neto negativo, el dato central del lote ordenado es negativo (la mediana del margen neto de 2023 fue −1,1 %).

#inc[i] #vf("F") Con la tabla se supone que todas las empresas de cada intervalo tienen la marca de clase: el resultado (14,00 %) es una aproximación de la media exacta (13,56 %).

#inc[j] #vf("V") Un Gini menor indica una curva de Lorenz más cercana a la diagonal: el empleo se reparte de manera más pareja que las ventas (las empresas de capital intensivo venden mucho con relativamente pocos empleados).
]

#block(breakable: false, above: 12pt, width: 100%,
  box(stroke: 0.8pt + p.recurso, radius: 3pt, width: 100%, clip: true,
    grid(columns: (2.2cm, 1fr), fill: (p.recurso, p.recurso-suave), inset: ((x: 3pt, y: 8pt), (x: 10pt, y: 8pt)), align: (center + horizon, left + horizon),
      text(fill: white, weight: "bold", size: 7.5pt)[AULA \ VIRTUAL #line(length: 70%, stroke: 0.6pt + white) BASE DE DATOS],
      [#text(fill: p.recurso, weight: "bold", size: 11.5pt)[Panel Bursátil Litoral: base de datos de las empresas] \
       Las hojas Empresas y Macro reúnen los datos que se usan en la Actividad 12 y en los guiones de clase. \
       #text(fill: p.recurso, weight: "bold", size: 9pt)[Disponible en el aula virtual →]])))
