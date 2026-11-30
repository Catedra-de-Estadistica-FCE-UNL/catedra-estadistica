#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: tp.with(asignatura: "ea", numero: 1, unidad: 1, titulo: [Estadística descriptiva], resolucion: true, resoluciones: "mostaza")
#let p = colores("ea")

#consignas[
  Toda organización (una pyme, un hospital, una cooperativa, un club, un municipio) mide para decidir. En este trabajo vas a recorrer los temas de la Unidad 1 en organizaciones distintas: en cada actividad, empezá por preguntarte *para qué* se hace el estudio y qué decisión depende de él.
  - El trabajo es *individual* y está pensado para unas *20 horas de trabajo autónomo*. Cada actividad indica un tiempo estimado.
  - No se entrega: se corrige en clase en la fecha del cronograma. Las dudas se suben al *Espacio Colaborativo*.
  - Registrá todos los procedimientos y argumentos. Lo importante es *interpretar en el contexto*: los cálculos son un medio, no el fin.
  - Cada tabla o gráfico que construyas lleva título, encabezados en contexto, unidades y fuente.
  - Junto al título de cada actividad se indican los *resultados de aprendizaje* (RA1 a RA7) que trabaja, tal como se enuncian al comienzo del Cuaderno Interactivo de Estudio de la unidad.
  - #semaforo-ia(declaracion: [Si usás IA, anotá una breve *declaración de uso*: qué herramienta, para qué la usaste y qué verificaste por tu cuenta. Mantené siempre una mirada crítica sobre los resultados y controlalos con un software estadístico, como InfoStat.])
]

#aviso-resoluciones()

// =================== ACTIVIDAD 1 ===================
#actividad(titulo: [Antes de medir: ¿qué queremos saber?], tiempo: [1 h], ra: (1, 2, 3), ia: "rojo")
#contexto(para: [Tres organizaciones necesitan datos para decidir. Antes de mirar un solo número, hay que tener claro qué se mide, en quiénes y si los datos sirven para la decisión.])[
#sit("i")[*Hospital público de Santa Fe.* La Dirección quiere reorganizar los turnos del personal de la guardia. Durante marzo de 2026 registró, en cada atención de la guardia, la categoría de triaje asignada (rojo: emergencia; naranja: muy urgente; amarillo: urgente; verde: poco urgente; azul: no urgente).]
#sit("ii")[*Cooperadora de la FCE-UNL.* Quiere fijar el precio del menú del buffet. El martes 7 de abril de 2026, entre las 12 y las 14 horas, encuestó a 150 estudiantes que estaban en el buffet y les preguntó cuánto es lo máximo que pagarían por el menú.]
#sit("iii")[*Municipalidad de Santa Fe.* Quiere saber en qué áreas reforzar las cuadrillas. Tomó todos los reclamos que ingresaron por la línea 0800 en el primer semestre de 2026 y registró el tipo de reclamo (alumbrado, residuos, baches, arbolado, otros).]
]
+ Para cada situación, definí la variable estadística, el tipo de escala de medición utilizada (si no está explícita, la más alta que puede usarse), el tipo de dato (cualitativo o cuantitativo) y la unidad experimental. Indicá si los datos son poblacionales o muestrales y definí la población o la muestra, según corresponda.
+ Respondé: en la situación i), ¿por qué la unidad experimental no es «el paciente»?
+ Respondé: en la situación ii), ¿la muestra es representativa? Justificá.
+ En la situación iii), un concejal afirma: «Con estos datos sabemos qué tan conformes están los vecinos con el servicio». ¿Qué le responderías?
+ Para cada organización, proponé otra variable, con una escala de medición distinta de la que definiste en a), que sirva para la misma decisión. Explicá qué aporta.

#solucion[
#inc[a]
#tabla(([], [Variable estadística], [Escala y tipo de dato], [Unidad experimental], [Población o muestra]), ([i)], [Categoría de triaje asignada en cada atención de la guardia de un hospital público de Santa Fe en marzo de 2026.], [Ordinal; cualitativo], [La atención], [Población: las categorías de todas las atenciones de marzo de 2026.]),
  ([ii)], [Monto máximo (en \$) que pagarían por el menú del buffet los estudiantes de la FCE-UNL, abril de 2026.], [Numérica; cuantitativo], [El estudiante encuestado], [Muestra: los 150 montos declarados el 7 de abril.]),
  ([iii)], [Tipo de reclamo ingresado por la línea 0800 de la Municipalidad de Santa Fe en el primer semestre de 2026.], [Nominal; cualitativo], [El reclamo], [Población: los tipos de todos los reclamos del semestre.]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, left, left, left, left), columnas: (0.8cm, 1fr, 2.1cm, 2.2cm, 3.4cm))

#inc[b] Porque se registró la categoría en cada atención: un mismo paciente puede ir varias veces a la guardia en el mes y cada visita se cuenta por separado. Para organizar los turnos interesa la carga de atenciones, no la cantidad de personas.

#inc[c] No. Es una muestra por conveniencia: solo responden quienes estaban en el buffet un martes entre las 12 y las 14. Quedan afuera los estudiantes de otros días y turnos y los que no usan el buffet, que quizás no lo usan justamente por el precio.

#inc[d] Que la variable registra el tipo de reclamo, no la conformidad, y que solo incluye a los vecinos que reclamaron (autoselección). Para conocer la conformidad habría que relevar el nivel de satisfacción en una muestra aleatoria de vecinos.

#inc[e] Ejemplos: i) tiempo de espera hasta la atención, en minutos (numérica); ii) frecuencia de uso del buffet: nunca, a veces, siempre (ordinal); iii) días hasta la resolución del reclamo (numérica) o grado de urgencia (ordinal). Cada una agrega información que la variable original no da.
]

// =================== ACTIVIDAD 2 ===================
#actividad(titulo: [La memoria anual del Banco de Alimentos], tiempo: [1 h], ra: (2, 4), ia: "rojo")
#contexto(para: [El Banco de Alimentos de Santa Fe presenta su memoria anual 2025 en la asamblea de asociados. Con ese informe, la comisión directiva quiere decidir una campaña para que más donantes se sumen a la donación mensual.])[
Para el informe, una voluntaria cargó en una IA la columna «frecuencia de donación» del registro de donantes de 2025 y obtuvo esta tabla:
#align(center, box(width: 5.5cm, tabla(([x], [f]), ([Mensual], [58]), ([Única vez], [112]), ([Semanal], [14]), ([Ocasional], [66]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right), columnas: (1fr, auto))))
El informe incluye, además, estos tres gráficos:
#grafico([Gráfico A · Donantes según medio de donación. Año 2025], torta((("Transferencia", 52.4, p.primario), ("Alimentos", 26, p.acento), ("Efectivo", 21.6, rgb("#c8891e")))), [Registro de donantes del Banco de Alimentos.])
#grafico([Gráfico B · Ex donantes según motivo por el que dejaron de donar (%). Año 2025], barras-h((("Situación económica", 61), ("No supo a dónde iban sus donaciones", 34), ("Dificultad con los medios de pago", 22), ("Otro", 12), ("Se mudó de ciudad", 9))), [Encuesta telefónica a 80 ex donantes, marzo de 2026.], obs: [cada persona podía indicar más de un motivo.])
#grafico([Gráfico C · Alimentos recibidos (miles de kg), por trimestre. Año 2025], barras-v((("1.er trim.", 38), ("2.º trim.", 52), ("3.er trim.", 47), ("4.º trim.", 71))), [Registro del depósito del Banco de Alimentos.])
]
+ Respondé: ¿qué le falta a la tabla de la IA para que la asamblea la entienda sin ayuda?
+ Respondé: ¿en qué orden van las filas? ¿Sería coherente agregar una columna con las frecuencias acumuladas?
+ Para cada gráfico (A, B y C), indicá la variable o las variables estudiadas y la unidad experimental. Respondé: ¿el gráfico representa una distribución de frecuencias? Justificá.

#solucion[
#inc[a] Le faltan el título (qué se describe, de quiénes, dónde y cuándo: «Distribución de los donantes del Banco de Alimentos de Santa Fe según frecuencia de donación. Año 2025»), los encabezados en contexto («Frecuencia de donación», «Cantidad de donantes») en lugar de «x» y «f», la fila de total (250 donantes), los porcentajes y la fuente.

#inc[b] Las filas no siguen ningún orden. La variable es ordinal, así que conviene ordenarlas por frecuencia: semanal (14; 5,6 %), mensual (58; 23,2 %), ocasional (66; 26,4 %), única vez (112; 44,8 %). Una vez ordenadas, sí es coherente agregar las frecuencias acumuladas, porque las categorías tienen orden.

#inc[c]
- *Gráfico A.* Variable: medio de donación (nominal). Unidad experimental: el donante. Sí es una distribución de frecuencias: los porcentajes suman 100 % y cada donante está en una sola categoría.
- *Gráfico B.* Variable: motivo por el que dejó de donar (nominal, respuesta múltiple). Unidad experimental: el ex donante encuestado. No es una distribución de frecuencias: cada persona podía indicar más de un motivo y los porcentajes suman 138 %. Cada barra indica el porcentaje de los 80 encuestados que mencionó ese motivo.
- *Gráfico C.* Variable: cantidad de alimentos recibidos (miles de kg) en cada trimestre. Unidad experimental: el trimestre. No es una distribución de frecuencias: es una serie de tiempo; la altura de cada barra es la cantidad de alimentos, no una cantidad de casos. Le falta además el eje con la escala.
]

// =================== ACTIVIDAD 3 ===================
#actividad(titulo: [Dos sucursales, dos tamaños], tiempo: [1 h], ra: (2, 3, 4), ia: "verde-claro")
#contexto(para: [Una cadena santafesina de electrodomésticos quiere decidir qué capacitación dar al personal de atención al cliente de cada una de sus dos sucursales.])[
El área de atención al cliente tomó una muestra aleatoria de los reclamos registrados en el sistema de gestión de clientes (CRM) durante el primer semestre de 2026 y registró el motivo principal de cada uno.
#ttl[Reclamos de clientes según motivo principal, por sucursal. Primer semestre de 2026]
#tabla(([Motivo del reclamo], [Sucursal Centro], [Sucursal Norte]), ([Demora en la entrega], [30], [28]), ([Producto defectuoso], [42], [20]), ([Errores de facturación], [24], [16]), ([Atención del personal], [24], [16]), ([Total], [120], [80]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right, right), columnas: (1fr, 2.6cm, 2.6cm))
#fuente[Sistema de gestión de clientes (CRM) de la cadena.]
]
+ Definí la variable y las poblaciones estadísticas que intervienen.
+ La gerenta comercial afirma: «La demora en la entrega preocupa igual en las dos sucursales: 30 y 28 reclamos». Respondé: ¿estás de acuerdo? ¿Qué hay que comparar y por qué?
+ Construí el gráfico que te parezca más adecuado para comparar las dos sucursales. Respondé: ¿por qué elegiste ese gráfico y no dos gráficos de sectores?
+ Describí en un párrafo las semejanzas y diferencias entre las sucursales, pensando en qué capacitación necesita cada una.
+ Respondé: ¿se pueden extender estas conclusiones a todos los reclamos del semestre de cada sucursal? ¿Qué condición del relevamiento lo permite y qué tamaño de muestra te daría más confianza?

#solucion[
#inc[a] Variable: motivo principal del reclamo (nominal). Poblaciones: los motivos de todos los reclamos registrados en el CRM durante el primer semestre de 2026 en la sucursal Centro y en la sucursal Norte. Se observan dos muestras aleatorias, de 120 y de 80 reclamos.

#inc[b] No. Las muestras tienen distinto tamaño: hay que comparar frecuencias relativas. Demora en la entrega: 30/120 = 25,0 % en Centro y 28/80 = 35,0 % en Norte. La demora pesa más en la sucursal Norte.

#inc[c] Porcentajes. Centro: demora 25,0; producto defectuoso 35,0; facturación 20,0; atención 20,0. Norte: 35,0; 25,0; 20,0; 20,0. Corresponde un gráfico de barras comparadas (o barras segmentadas al 100 %) con porcentajes, eje desde cero, título, leyenda en los ejes y fuente. Dos gráficos de sectores obligan a comparar ángulos entre círculos distintos, y eso es mucho más difícil que comparar alturas sobre una misma escala.

#inc[d] En la sucursal Centro, el principal motivo es el producto defectuoso (35 %): conviene capacitar en control de productos, garantías y postventa. En la Norte, es la demora en la entrega (35 %): conviene capacitar en logística y en información al cliente sobre plazos. Los errores de facturación y la atención del personal pesan igual en las dos (20 %): esa capacitación puede ser común.

#inc[e] Sí, con cautela, porque los reclamos se eligieron al azar. Una muestra más grande reduce la variabilidad entre muestras y da más confianza en los porcentajes.
]

// =================== ACTIVIDAD 4 ===================
#actividad(titulo: [¿Facturamos más o menos que el año pasado?], tiempo: [1 h], ra: (2, 4), ia: "verde-claro")
#contexto(para: [El consejo de administración de una cooperativa de agua potable quiere saber si la actualización de las tarifas acompañó la inflación, antes de decidir un nuevo aumento.])[
#ttl[Facturación de la cooperativa (millones de \$ corrientes), por categoría de usuario. Septiembre de 2025 y septiembre de 2026]
#tabla(([Categoría de usuario], [Sept. 2025], [Sept. 2026]), ([Residencial], [180], [225]), ([Comercial], [60], [82]), ([Industrial], [40], [46]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right), columnas: (1fr, 2.6cm, 2.6cm))
#obs[El IPC de Santa Fe (nivel general) aumentó un 33,3 % entre septiembre de 2025 y septiembre de 2026, según el Instituto Provincial de Estadística y Censos (IPEC).] \
#fuente[Sistema de facturación de la cooperativa.]
]
+ Respondé: ¿qué variable o variables estadísticas se estudian? ¿Son comparables los montos de las dos columnas?
+ Representá las variaciones a precios constantes (utilizando el IPC como deflactor) en un gráfico adecuado. Interpretá: ¿qué categorías crecieron en términos reales y cuáles cayeron?

#solucion[
#inc[a] Se estudia la facturación de la cooperativa (millones de \$) por categoría de usuario, en septiembre de 2025 y en septiembre de 2026. Los montos no son directamente comparables: están en moneda corriente, y parte del aumento se debe solo a la suba de precios.

#inc[b] Se deflacta septiembre de 2026 con el IPC de Santa Fe: el factor es 1,333 (aumento del 33,3 %).
#tabla(([Categoría], [Var. a precios corrientes], [Sept. 2026 a precios de sept. 2025], [Var. a precios constantes]), ([Residencial], [+25,0 %], [225 / 1,333 ≈ 168,8], [−6,2 %]),
  ([Comercial], [+36,7 %], [82 / 1,333 ≈ 61,5], [+2,5 %]),
  ([Industrial], [+15,0 %], [46 / 1,333 ≈ 34,5], [−13,7 %]),
  ([Total], [+26,1 %], [353 / 1,333 ≈ 264,8], [−5,4 %]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right, right, right), columnas: (1fr, 2.4cm, 4cm, 2.2cm))
Gráfico adecuado: barras (horizontales o verticales) con las variaciones porcentuales a precios constantes, con el cero marcado y barras hacia ambos lados (positivas y negativas), título, leyenda en los ejes y fuente. Solo la categoría comercial creció en términos reales; la residencial y, sobre todo, la industrial cayeron, aunque en pesos corrientes todas aumentaron. Las tarifas no acompañaron la inflación en esas dos categorías.
]

// =================== ACTIVIDAD 5 ===================
#actividad(titulo: [¿Quién recibe crédito?], tiempo: [1 h], ra: (2, 3, 4, 5), ia: "rojo")
#contexto(para: [Una agencia de desarrollo regional abre una línea de crédito y quiere priorizar a las pymes que nunca accedieron al financiamiento.])[
#ttl[Pymes que se presentaron a la convocatoria según cantidad de créditos recibidos en los últimos cuatro años. Agosto de 2026]
#tabla(([Créditos recibidos], [Cantidad de pymes], [Pymes con a lo sumo esa cantidad]), ([0], [22], [22]), ([1], [25], [47]), ([2], [16], [63]), ([3], [9], [72]), ([4], [5], [77]), ([5], [3], [80]), ([Total], [80], []),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (center, right, right), columnas: (1fr, 1fr, 1.4fr))
#fuente[Formularios de inscripción de la agencia.]
]
+ Definí la variable, su escala de medición y el tipo de dato. Respondé: ¿los datos son de una muestra o de una población? ¿De cuál?
+ Respondé: ¿qué gráfico corresponde a esta distribución?
+ Interpretá el 63 de la última columna.
+ Obtené el modo y la mediana e interpretalos. El promedio es 1,49 créditos: respondé qué significa un valor que no es entero.
+ El director de la agencia afirma: «La mayoría de las pymes de la región nunca recibió un crédito». Señalá los dos errores de la afirmación.

#solucion[
#inc[a] Variable: cantidad de créditos recibidos en los últimos cuatro años. Escala numérica. Dato cuantitativo discreto. Son datos de una población: las 80 pymes que se presentaron a la convocatoria (no todas las pymes de la región).

#inc[b] Gráfico de bastones: la variable es discreta y toma pocos valores aislados.

#inc[c] 63 pymes (78,75 %) recibieron a lo sumo dos créditos en los últimos cuatro años.

#inc[d] Modo: 1 crédito (25 pymes). Mediana: $Pos Me = 81 \/ 2 = 40,5$; los datos 40.º y 41.º valen 1, así que $Me = 1$: al menos la mitad de las pymes recibió un crédito o ninguno. El promedio de 1,49 es un valor de resumen: si los 119 créditos se repartieran por igual, a cada pyme le tocarían 1,49. Que sea mayor que la mediana refleja una leve asimetría a la derecha.

#inc[e] 1) No es «la mayoría»: el 27,5 % (22 de 80) no recibió créditos. 2) Los datos son de las pymes que se presentaron a la convocatoria, no de todas las de la región (autoselección).
]

// =================== ACTIVIDAD 6 ===================
#actividad(titulo: [Facturas de montos muy distintos], tiempo: [1,5 h], ra: (4, 5, 6), ia: "verde-claro")
#contexto(para: [El dueño de una distribuidora mayorista de alimentos quiere conocer cómo se distribuyen los montos de sus facturas para lanzar un programa de beneficios para clientes grandes.])[
#ttl[Facturas emitidas según monto (miles de \$). Tercer trimestre de 2026]
#tabla(([Monto (miles de \$)], [Cantidad de facturas]), ([\[0 ; 20)], [420]), ([\[20 ; 40)], [380]), ([\[40 ; 60)], [210]), ([\[60 ; 100)], [160]), ([\[100 ; 200)], [90]), ([\[200 ; 500)], [40]), ([Total], [1.300]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), total: true, alinear: (left, right), columnas: (1fr, 3.5cm))
#fuente[Sistema de facturación de la distribuidora.] \
Un empleado graficó la tabla así:
#align(center, histograma((0, 20, 40, 60, 100, 200, 500), (420, 380, 210, 160, 90, 40), max: 450, paso: 100, ancho: 13cm, alto: 4cm,
    relleno: p.primario-medio.lighten(25%), borde: p.primario, ylab: [Cantidad de facturas], xlab: [Monto de la factura (miles de \$)], corte: false))
]
+ Respondé: ¿qué error tiene el gráfico? ¿Qué impresión equivocada puede llevarse el dueño al mirarlo? Realizá el gráfico adecuado.
+ El contador informa: «La factura típica es de unos \$ 51.000, que es el promedio». Calculá la mediana aproximada y comparala con la media. Respondé: ¿qué forma tiene la distribución? ¿Qué medida describe mejor la factura típica?
+ Respondé: ¿las medidas que calculaste a partir de esta tabla son exactas o aproximadas? ¿Qué supuesto se hace al calcularlas?
+ El dueño quiere estimar el total facturado en el trimestre. Respondé: ¿qué medida le sirve y por qué la mediana no? Estimá ese total.
+ El programa de beneficios sería para las facturas de \$ 100.000 o más. Respondé: ¿qué porcentaje de las facturas representan y, aproximadamente, qué porcentaje del monto total facturado? ¿Qué conclusión sacás para el programa?

#solucion[
#inc[a] Las clases tienen distinta amplitud y las alturas se dibujaron con las frecuencias: el rectángulo de \[200 ; 500) parece enorme por su área, aunque tiene solo 40 facturas, y el dueño puede creer que las facturas grandes son muchas. En el histograma correcto, la altura es la densidad (frecuencia / amplitud): 21; 19; 10,5; 4; 0,9 y 0,13 facturas por cada \$ 1.000. El rectángulo más alto es el de \[0 ; 20), y el área de cada rectángulo es proporcional a la cantidad de facturas.

#inc[b] $n \/ 2 = 650$. Hay 420 facturas menores de \$ 20.000 y 800 menores de \$ 40.000, de modo que la mediana está en \[20 ; 40): $Me approx 20 + (650 - 420) \/ 380 dot 20 approx 32,1$ miles de pesos. La media es $overline(x) approx 66.400 \/ 1.300 approx 51,1$ miles de pesos. Como la media supera con holgura a la mediana, la distribución es asimétrica a la derecha: unas pocas facturas muy grandes elevan el promedio. La mediana (unos \$ 32.000) describe mejor la factura típica.

#inc[c] Son aproximadas. Para la media se supone que todas las facturas de cada intervalo valen la marca de clase; para la mediana, que se reparten de manera uniforme dentro del intervalo.

#inc[d] La media, porque total = media × cantidad de facturas: $51,08 dot 1.300 approx 66.400$ miles de pesos, es decir, unos \$ 66,4 millones. La mediana no permite reconstruir el total: solo indica la posición central.

#inc[e] Son 90 + 40 = 130 facturas, el 10,0 %. Con las marcas de clase, representan unos $150 dot 90 + 350 dot 40 = 27.500$ miles de pesos, aproximadamente el 41 % del total facturado. Una de cada diez facturas concentra cerca de dos quintos de la facturación: el programa apunta a pocos clientes, pero de mucho peso.
]

// =================== ACTIVIDAD 7 ===================
#actividad(titulo: [Dos propuestas para un aumento], tiempo: [1 h], ra: (5,), ia: "rojo")
#contexto(para: [Una cooperativa de trabajo gráfica de 60 asociados debe decidir en asamblea cómo aumentar los retiros mensuales. El consejo de administración analiza dos propuestas.])[
#ttl[Medidas descriptivas del retiro mensual (\$) de los asociados. Octubre de 2026]
#tabla(([Medida], [Valor (\$)]), ([Media aritmética], [1.200.000]), ([Mediana], [1.050.000]), ([Modo], [950.000]), ([Desviación estándar], [380.000]), ([Mínimo], [750.000]), ([Máximo], [2.600.000]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right), columnas: (1fr, 3.5cm))
#fuente[Registro contable de la cooperativa.] \
*Propuesta A:* sumar \$ 150.000 al retiro de cada asociado. \
*Propuesta B:* aumentar un 12,5 % el retiro de cada asociado.
]
+ Sin los datos individuales, completá una tabla con el valor de cada medida (media, mediana, modo, desviación estándar, rango y coeficiente de variación) en la situación actual y con cada propuesta. Explicá qué propiedad usaste en cada caso.
+ El tesorero dice: «Las dos propuestas le cuestan lo mismo a la cooperativa». Respondé: ¿tiene razón? ¿Qué medida te permite verificarlo?
+ Respondé: ¿qué propuesta reduce la desigualdad relativa entre los retiros? ¿Con qué medida lo justificás y por qué no alcanza con la desviación estándar?
+ Respondé: ¿qué propuesta preferirían los asociados que retiran menos? ¿Y los que retiran más? Argumentá qué criterio, además del estadístico, debería considerar la asamblea.

#solucion[
#inc[a]
#tabla(([Medida], [Actual], [Propuesta A (+ \$ 150.000)], [Propuesta B (+ 12,5 %)]), ([Media aritmética], [1.200.000], [1.350.000], [1.350.000]),
  ([Mediana], [1.050.000], [1.200.000], [1.181.250]),
  ([Modo], [950.000], [1.100.000], [1.068.750]),
  ([Desviación estándar], [380.000], [380.000], [427.500]),
  ([Rango], [1.850.000], [1.850.000], [2.081.250]),
  ([Coeficiente de variación], [31,7 %], [28,1 %], [31,7 %]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right, right), columnas: (1fr, 2.6cm, 3cm, 3cm))
Propiedades: al sumar una constante a todos los datos, las medidas de posición aumentan en esa constante y las de dispersión absoluta no cambian. Al multiplicar todos los datos por una constante (1,125), las medidas de posición y de dispersión absoluta quedan multiplicadas por ella, y el coeficiente de variación no cambia.

#inc[b] Sí. En las dos propuestas la media pasa a \$ 1.350.000, y el total es $n dot overline(x)$: $60 dot 1.350.000 = 81.000.000$ en ambos casos (\$ 9.000.000 más por mes). La media permite verificarlo.

#inc[c] La propuesta A: el coeficiente de variación baja de 31,7 % a 28,1 %, mientras que con B se mantiene. La desviación estándar no alcanza porque mide la dispersión absoluta: con A no cambia y con B aumenta, pero lo que importa para la desigualdad relativa es la dispersión en relación con la media.

#inc[d] Quien retira menos de \$ 1.200.000 recibe con B menos de \$ 150.000, así que prefiere A; quien retira más de \$ 1.200.000 prefiere B. Además del criterio estadístico, la asamblea puede considerar la equidad y los principios cooperativos, el costo de vida de quienes retiran menos y el reconocimiento de tareas o responsabilidades distintas.
]

// =================== ACTIVIDAD 8 ===================
#actividad(titulo: [Esperas en dos sedes], tiempo: [1,5 h], ra: (3, 5, 6), ia: "verde-claro")
#contexto(para: [Una obra social tiene dos centros de atención al afiliado y quiere decidir en cuál reforzar el personal administrativo.])[
El sistema de turnos registra, para cada afiliado, el tiempo entre que saca el número y que lo llaman. Se analizaron todas las atenciones de un día hábil de octubre de 2026.
#ttl[Tiempo de espera (minutos) de los afiliados, por sede. Octubre de 2026]
#tabla(([Medida], [Sede Norte], [Sede Sur]), ([Atenciones], [180], [150]), ([Mínimo], [4], [6]), ([Primer cuartil], [12], [15]), ([Mediana], [18], [20]), ([Tercer cuartil], [27], [25]),
  ([Máximo], [95], [41]), ([Media aritmética], [22,4], [20,3]), ([Desviación estándar], [14,1], [7,2]), ([Cinco esperas más largas], [95; 71; 58; 52; 49], [41; 38; 37; 36; 36]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right), columnas: (1fr, 3cm, 3cm))
#fuente[Sistema de turnos de la obra social.]
]
+ Interpretá en el contexto la mediana y el tercer cuartil de la Sede Norte.
+ Construí los diagramas de caja comparados. Mostrá cómo identificaste los valores alejados y muy alejados.
+ Respondé: ¿en qué sede las esperas son más variables? Usá una medida absoluta y una relativa. ¿Llegan a la misma conclusión?
+ Respondé: ¿qué forma tiene cada distribución? ¿Cómo se refleja en la relación entre la media y la mediana?
+ El jefe de la Sede Norte propone borrar la espera de 95 minutos «porque arruina el promedio». Respondé: ¿qué le dirías? ¿Qué harías con ese dato?
+ Respondé: ¿se puede decidir dónde reforzar el personal con los datos de un solo día? ¿Qué agregarías al relevamiento?

#solucion[
#inc[a] Sede Norte: la mitad de los afiliados esperó 18 minutos o menos; el 75 % esperó 27 minutos o menos, y uno de cada cuatro esperó más de 27 minutos.

#inc[b]
- *Sede Norte.* $"RIC" = 27 - 12 = 15$. Límite izquierdo: $12 - 22,5 < 0$: no hay atípicos a la izquierda. Alejados a la derecha: entre $27 + 22,5 = 49,5$ y $27 + 45 = 72$: 52, 58 y 71. Muy alejado a la derecha: más de 72: 95. La cola derecha llega hasta 49 (no es atípico, porque es menor que 49,5); la izquierda, de 4 a 12.
- *Sede Sur.* $"RIC" = 25 - 15 = 10$. Límite izquierdo: $15 - 15 = 0$: no hay atípicos a la izquierda. Alejado a la derecha: entre $25 + 15 = 40$ y $25 + 30 = 55$: 41. No hay muy alejados. La cola derecha llega hasta 38; la izquierda, de 6 a 15.
Los dos diagramas se dibujan sobre una misma escala, con símbolos distintos para alejados y muy alejados.

#inc[c] En la Sede Norte. Medida absoluta: desviación estándar de 14,1 frente a 7,2 minutos (o RIC de 15 frente a 10). Medida relativa: coeficiente de variación de $14,1 \/ 22,4 approx 62,9 %$ frente a $7,2 \/ 20,3 approx 35,5 %$. Las dos llevan a la misma conclusión.

#inc[d] Norte: asimétrica a la derecha, con una cola larga y varios atípicos; por eso la media (22,4) supera claramente a la mediana (18). Sur: casi simétrica (la mediana queda a 5 minutos de cada cuartil), con una leve cola derecha; la media (20,3) y la mediana (20) prácticamente coinciden.

#inc[e] Que no se borra un dato porque «molesta»: es un valor muy alejado y hay que volver a la fuente. Si fue un error de registro, se corrige; si ocurrió, se investiga la causa (un trámite complejo, una falla del sistema, falta de personal en algún horario). Si el problema es que el promedio se distorsiona, conviene informar la mediana.

#inc[f] No. Un solo día puede no ser representativo: hay días de la semana, épocas del mes o del año con más demanda. Conviene relevar varias semanas, por día y franja horaria, junto con la cantidad de personal disponible y el tipo de trámite.
]

// =================== ACTIVIDAD 9 ===================
#actividad(titulo: [Un tablero para el club], tiempo: [2,5 h], ra: (2, 3, 7), ia: "verde")
#contexto(para: [Un club social y deportivo de barrio quiere un tablero de indicadores para tomar mejores decisiones en cada nivel de la organización.])[
Estos son los indicadores candidatos:
+ Cantidad de socios activos, mes a mes.
+ Porcentaje de socios con la cuota al día.
+ Porcentaje de socios morosos, por categoría (infantil, cadete, activo, vitalicio).
+ Asistencia diaria al gimnasio, por franja horaria.
+ Ocupación de las canchas, por turno.
+ Recaudación mensual a precios constantes.
+ Satisfacción de los socios (de 1 a 5), según 30 socios que respondieron una encuesta publicada en Instagram.
+ Tiempo de respuesta a los reclamos (mediana, en días).
]
+ Clasificá cada indicador según el nivel de decisión al que sirve: estratégico (comisión directiva), táctico (tesorería, coordinación de deportes) u operativo (secretaría, encargado del gimnasio). Justificá dos de tus elecciones.
+ Elegí los tres indicadores más útiles para la comisión directiva. Para cada uno, indicá qué tabla, gráfico o medida usarías para mostrarlo.
+ Analizá el indicador 7 y respondé: ¿es confiable? ¿Qué problema de representatividad tiene? Proponé otra forma de relevar la satisfacción.
+ Pedile a una IA: «Proponé un tablero de indicadores de una página para la comisión directiva de un club de barrio, con los indicadores que consideres necesarios». Revisá su propuesta y respondé: ¿cada indicador tiene período, población, unidad y fuente? ¿Hay alguno que pueda inducir a error? ¿Qué le falta? Indicá qué IA usaste.

#solucion[
#inc[a] Una clasificación posible: estratégico (comisión directiva): 1, 2 y 6; táctico (tesorería, coordinación de deportes): 3, 5 y 7; operativo (secretaría, encargado del gimnasio): 4 y 8. Por ejemplo, la recaudación a precios constantes (6) sirve para decisiones de largo plazo, como fijar la cuota o invertir; la asistencia diaria al gimnasio por franja (4) sirve para organizar los turnos del personal. Hay otras clasificaciones válidas si están justificadas.

#inc[b] Por ejemplo: socios activos mes a mes (1), con un gráfico de líneas; porcentaje de socios con la cuota al día (2), como indicador con su evolución y su meta; recaudación mensual a precios constantes (6), con un gráfico de líneas de los montos deflactados con el IPC de Santa Fe.

#inc[c] No es confiable. Es una muestra pequeña (30 socios) y autoseleccionada: responden solo quienes siguen la cuenta de Instagram y quieren contestar, que pueden ser los más conformes o los más disconformes. Habría que encuestar a una muestra aleatoria del padrón de socios, de todas las categorías, por un medio que llegue a todos.

#inc[d] Respuesta abierta. Se espera que verifiquen si cada indicador está definido en tiempo y espacio (período, población, unidad de medida y fuente), que detecten indicadores que pueden inducir a error (montos en moneda corriente, porcentajes sin base, ejes de frecuencia cortados, promedios donde convendría la mediana) y que señalen lo que falta según los niveles de decisión. Deben indicar qué IA usaron.
]

// =================== ACTIVIDAD 10 ===================
#actividad(titulo: [Verdadero o falso], tiempo: [2 h], ra: (2, 3, 4, 5, 6), ia: "rojo")
#contexto(para: [Volvemos a Grano Litoral: la dueña recibe todos los meses estadísticas automáticas de las plataformas y necesita leerlas bien. Además, repasamos lo trabajado en clase con otras hojas de la base.])[
Indicá si cada afirmación es verdadera o falsa y justificá. Si es falsa, reescribila para que sea verdadera. Las afirmaciones a) a e) usan la hoja *Plataformas* (septiembre de 2026); las afirmaciones f) a j), las hojas *Tickets* y *Encuesta* y lo trabajado en el guion de clase.
#vof("a")[«En Instagram, Grano Litoral tiene 8.420 seguidores. La «cantidad de seguidores» es una variable estadística medida en escala numérica, cuya unidad experimental es la cuenta de Grano Litoral.»]
#vof("b")[«Según la edad de los seguidores de Instagram (13–17: 1 %; 18–24: 14 %; 25–34: 27 %; 35–44: 24 %; 45–54: 18 %; 55–64: 11 %; 65 y más: 5 %), la franja de 25 a 34 años es también la que tiene más seguidores por año de edad.»]
#vof("c")[«En PedidosYa, el 14 % de los pedidos superó los 15 minutos de preparación. Por lo tanto, el tercer cuartil del tiempo de preparación es mayor que 15 minutos.»]
#vof("d")[«La tienda online registró 4.870 sesiones en Google Analytics en septiembre: la visitaron 4.870 personas distintas.»]
#vof("e")[«En el perfil de Google del local Centro, «café ciudad universitaria» aparece entre las búsquedas más frecuentes, con 260 búsquedas. Eso indica que hay 260 personas interesadas en un café frente a la Ciudad Universitaria.»]
#vof("f")[«Para que se noten más las diferencias entre las franjas horarias en el gráfico de barras de los tickets del local Centro (hoja Tickets), se puede cortar el eje de la cantidad de tickets en 40.»]
#vof("g")[«En la encuesta a clientes, la tienda online tiene la mayor desviación estándar del gasto en la última compra (\$ 17.436). Sin embargo, en términos relativos, el gasto más variable es el de los clientes del local Centro.»]
#vof("h")[«La media de los montos de los tickets del salón calculada con la tabla de intervalos de clase coincide exactamente con la que se obtiene con los 661 montos de la hoja Tickets.»]
#vof("i")[«En la encuesta, la espera de 25 minutos de un cliente del local aumenta la media y la desviación estándar del tiempo de espera, pero casi no modifica la mediana (3,9 minutos).»]
#vof("j")[«En la simulación de la clase 4, cuanto más grande es la muestra de tickets, más se parecen entre sí los histogramas de distintas muestras y más se parecen a la distribución de los montos de todos los tickets.»]
]

#solucion[
#inc[a] #vf("F") 8.420 es un único valor: la cantidad de seguidores de la cuenta en septiembre de 2026 funciona como un indicador, no como una variable observada en un conjunto de unidades. Reescritura posible: «Si se estudia la edad de los seguidores, la variable es la edad de cada seguidor (escala numérica) y la unidad experimental es el seguidor».

#inc[b] #vf("V") Con clases de distinta amplitud hay que comparar densidades (% por año de edad): 13–17: 0,2; 18–24: 2,0; 25–34: 2,7; 35–44: 2,4; 45–54: 1,8; 55–64: 1,1; 65 y más (cerrada en 75): 0,5. La franja de 25 a 34 años tiene la mayor densidad.

#inc[c] #vf("F") Si el 14 % superó los 15 minutos, el 86 % tardó 15 minutos o menos: 15 minutos es aproximadamente el percentil 86. El tercer cuartil (percentil 75) es menor o igual que 15 minutos. Reescritura: «…el tercer cuartil del tiempo de preparación es menor que 15 minutos».

#inc[d] #vf("F") La unidad experimental es la sesión, no la persona: una misma persona puede abrir varias sesiones. Reescritura: «La tienda online registró 4.870 sesiones en septiembre; la cantidad de personas distintas que la visitaron fue menor o igual».

#inc[e] #vf("F") La unidad es la búsqueda, no la persona: una misma persona puede buscar varias veces, y buscar no implica interés en comprar. Reescritura: «Se registraron 260 búsquedas de "café ciudad universitaria"; esto sugiere interés, pero no indica cuántas personas están interesadas».

#inc[f] #vf("F") El eje de las frecuencias nunca se corta: cortarlo rompe la proporcionalidad entre la altura de las barras y la cantidad de tickets, y exagera las diferencias entre franjas. Reescritura: «Para comparar las franjas horarias, el eje de la cantidad de tickets debe empezar en cero».

#inc[g] #vf("V") Coeficientes de variación: local Centro, $10.077 \/ 16.548 approx 61 %$; tienda online, $17.436 \/ 53.047 approx 33 %$; PedidosYa, $5.368 \/ 18.008 approx 30 %$. La desviación mide la dispersión absoluta; para comparar grupos con promedios tan distintos se usa el CV.

#inc[h] #vf("F") Con la tabla se supone que todos los tickets de cada clase valen la marca de clase: la media es aproximada. Reescritura: «…es una aproximación de la que se obtiene con los 661 montos».

#inc[i] #vf("V") La media y la desviación estándar usan los valores de todos los datos; la mediana depende solo de la posición, así que un valor alejado casi no la modifica.

#inc[j] #vf("V") La variabilidad entre muestras disminuye al aumentar el tamaño muestral: los histogramas de muestras grandes se parecen más entre sí y a la distribución de todos los tickets.
]

#block(breakable: false, above: 12pt, width: 100%,
  box(stroke: 0.8pt + p.recurso, radius: 3pt, width: 100%, clip: true,
    grid(columns: (2.2cm, 1fr), fill: (p.recurso, p.recurso-suave), inset: ((x: 3pt, y: 8pt), (x: 10pt, y: 8pt)), align: (center + horizon, left + horizon),
      text(fill: white, weight: "bold", size: 7.5pt)[AULA \ VIRTUAL #line(length: 70%, stroke: 0.6pt + white) BASE DE DATOS],
      [#text(fill: p.recurso, weight: "bold", size: 11.5pt)[Grano Litoral: bases de datos de la organización] \
       La hoja Plataformas reúne las estadísticas de Instagram, del perfil de Google, de Google Analytics (tienda online) y del portal de socios de PedidosYa. \
       #link("https://docs.google.com/spreadsheets/d/1P1Es4kDll5pMkXQn6T_7wjvlbrzxLC1WmDXrpbFq8T8/edit?usp=sharing")[#text(fill: p.recurso, weight: "bold", size: 9pt)[Ir al recurso →]]])))
