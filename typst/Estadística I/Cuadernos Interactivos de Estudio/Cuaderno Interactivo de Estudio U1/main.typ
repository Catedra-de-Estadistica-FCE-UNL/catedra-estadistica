#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: cuaderno.with(asignatura: "ei", unidad: 1, titulo: [Estadística descriptiva: mirar los datos para analizar la economía], formulas-con-unidad: true)

La economía se mide todo el tiempo: precios, salarios, ventas, empleo, exportaciones, tasas de interés. Pero un millón de registros, por sí solos, no dicen nada. En esta unidad van a aprender a ordenarlos, resumirlos y mostrarlos para convertirlos en información, y a demostrar por qué funcionan las medidas que usamos para resumirlos. Es el primer paso del pensamiento estadístico: entender la variabilidad antes de modelizarla.

#resultados(
  [Formular preguntas económicas que puedan responderse con datos; definir variables estadísticas a partir de fuentes primarias y secundarias, identificar su escala de medición y distinguir población estadística y muestra.],
  [Presentar datos económicos en tablas y gráficos elaborados con software, con título, encabezados contextualizados, rótulos y fuente.],
  [Calcular e interpretar medidas de tendencia central, posición, dispersión y forma, demostrar sus propiedades y analizar la asociación entre atributos.],
  [Comunicar resultados en informes técnicos con argumentación lógica, uso crítico de la IA y del software, valorando la potencia y las limitaciones del método estadístico.],
  [Trabajar en equipo en el análisis de problemas económicos con datos y autorregular el propio aprendizaje mediante procesos metacognitivos.],
  numeros: (1, 2, 3, 8, 9),
)

#hoja-de-ruta()

#sec(none, [Actividad introductoria], min: 5, video: 5, oculta: true)
#video([Actividad introductoria: Mirar para decidir], "https://www.youtube.com/watch?v=K-4O2y_YFNU&t=25s", dur: [5 min])[Un video para empezar: qué preguntas de la administración se responden con estadística descriptiva, con casos de empresas, del sector público y de organizaciones sociales.]



#tener(titulo: [SOBRE LOS EJEMPLOS])[Los ejemplos de este cuaderno recorren distintos ámbitos del trabajo del economista (una consultora, un observatorio de empleo, el área de estudios de una cámara empresaria, un ministerio, una mesa de análisis financiero). Salvo que la fuente indique un organismo oficial, los datos son ficticios.]

#tener(titulo: [SOBRE LAS DEMOSTRACIONES])[En esta asignatura las propiedades se demuestran. Cada demostración se presenta como una sucesión de pasos y, al lado de cada uno, su justificación: una definición, una propiedad de la sumatoria o del cálculo, o una propiedad ya demostrada. Los recuadros *Para argumentar* proponen actividades con distintos formatos (completar justificaciones, dar contraejemplos, decidir si un enunciado es verdadero o falso, auditar una demostración hecha por IA). Resuélvanlas antes de la clase y suban las dudas al Espacio Colaborativo.]

#sec("1.1", [¿Qué es la estadística y para qué sirve en economía?], min: 10)

#pregunta("En la consultora")[Una consultora debe informar a un cliente si los salarios de una actividad «le ganaron» a la inflación en el último año. Tiene acceso a miles de registros de liquidaciones de sueldos. ¿Por dónde empieza?]

#defi("Estadística")[Es una disciplina científica que se ocupa de la obtención, orden y análisis de un conjunto de datos variables, con el fin de obtener explicaciones y estimaciones sobre fenómenos observados bajo situaciones de incertidumbre.]

#defi("Estadística descriptiva e inferencial")[La *estadística descriptiva* es el conjunto de técnicas para organizar, resumir y presentar los datos, con el fin de caracterizarlos de manera informativa.

La *estadística inferencial* es el conjunto de métodos utilizados para conocer alguna característica de una población, basándose en los datos de una muestra.]

Esta unidad trabaja con la estadística descriptiva. Es la puerta de entrada de un recorrido que sigue con la probabilidad (unidades 3 y 4), la inferencia (Estadística II) y la modelización econométrica (Econometría I y II): antes de estimar un modelo, un economista mira los datos, detecta errores y valores atípicos, y entiende cómo varían.

#sec("1.2", [Variable estadística, indicadores y fuentes de datos económicos], min: 15)

#pregunta("Observatorio de empleo")[Un observatorio regional quiere describir el mercado de trabajo del Gran Santa Fe. ¿Qué características de cada persona conviene registrar? ¿Cómo se pasa de esos registros a la tasa de desocupación que publican los diarios?]

#defi("Variable estadística")[Es la característica que se desea estudiar, *definida en tiempo y espacio*.]

#defi("Unidad experimental")[Es el objeto portador de la variable: la persona, el hogar, la empresa, el producto o la transacción en la que se observa la característica.]

No es lo mismo hablar de «el salario» que de «el salario bruto mensual de los asalariados registrados del sector privado de la provincia de Santa Fe en septiembre de 2026». Definir una variable en tiempo y espacio significa precisar qué se observa, en quiénes, dónde y cuándo: es lo que permite comparar.

#tabla(([Ámbito], [Unidad experimental], [Variable estadística (definida en tiempo y espacio)]), ([Consultora de precios], [Producto relevado], [Precio de góndola (en \$) de la yerba mate de 1 kg en los supermercados de la ciudad de Santa Fe la primera semana de octubre de 2026.]),
    ([Observatorio de empleo], [Persona de 14 años o más], [Condición de actividad (ocupada, desocupada, inactiva) de las personas del aglomerado Gran Santa Fe en el tercer trimestre de 2026.]),
    ([Cámara empresaria], [Pyme industrial], [Cantidad de empleados de las pymes industriales asociadas a una cámara santafesina al 30 de junio de 2026.]),
    ([Ministerio de economía provincial], [Municipio], [Recaudación de la tasa general de inmuebles por habitante (en \$) de los municipios de la provincia en 2025.]),
    ([Mesa de análisis financiero], [Banco], [Tasa nominal anual (%) ofrecida para plazos fijos a 30 días por los bancos que operan en la Argentina el 1 de octubre de 2026.]),
    ([Comercio exterior], [Empresa exportadora], [Valor exportado (en millones de US\$ FOB) por las empresas exportadoras radicadas en Santa Fe en 2025.]),
  titulo: [Ejemplos de variables estadísticas en el trabajo del economista], fuente: [Elaboración propia de la cátedra.], alinear: (left, left, left), columnas: (2.8cm, 2.3cm, 1fr))

#subsec[De la variable al indicador]
Los datos de una variable rara vez se analizan uno por uno: se los resume en *indicadores*, que permiten comparar regiones, seguir una situación en el tiempo o evaluar una política.

#defi("Indicador")[Es una medida que resume el comportamiento de una o más variables estadísticas (un porcentaje, un promedio, una tasa, un coeficiente), también definida en tiempo y espacio, y que se utiliza para evaluar, monitorear o comparar una situación.]

#tabla(([Variable estadística], [Indicador construido a partir de ella], [Ejemplo de uso]), ([Condición de actividad de cada persona del aglomerado (tercer trimestre de 2026)], [Tasa de desocupación: desocupados / población económicamente activa · 100], [Seguir el mercado de trabajo]),
    ([Precio de cada producto de una canasta (mes a mes)], [Variación mensual del índice de precios], [Medir la inflación]),
    ([Ingreso per cápita de cada hogar (trimestre)], [Coeficiente de Gini, cociente entre deciles], [Medir la desigualdad]),
    ([Ventas de cada empresa de un sector (año)], [Participación de las cuatro mayores empresas en las ventas], [Medir la concentración de un mercado]),
  titulo: [Relación entre variables estadísticas e indicadores económicos], )

#tener[Si la variable no está bien definida en tiempo y espacio, el indicador tampoco lo estará, por lo que no se podrá interpretar, comparar ni brindar información para el análisis económico.]

#subsec[Fuentes de datos económicos]
#defi("Datos primarios y secundarios")[Los datos son *primarios* cuando quien investiga los releva directamente para su estudio. Son *secundarios* cuando provienen de registros o publicaciones elaborados por otros con otros fines.]

Una encuesta propia o un relevamiento de precios hecho por la consultora generan datos primarios.

Buena parte del trabajo del economista se apoya en fuentes secundarias: el Instituto Nacional de Estadística y Censos (INDEC: precios, Encuesta Permanente de Hogares, cuentas nacionales, comercio exterior), el Instituto Provincial de Estadística y Censos de Santa Fe (IPEC), el Banco Central de la República Argentina (tasas, agregados monetarios, tipo de cambio), el Ministerio de Economía (finanzas públicas), la Comisión Nacional de Valores (estados contables de las empresas que cotizan) y organismos internacionales (Banco Mundial, CEPAL, FMI).

#defi("Datos transversales, longitudinales y de panel")[Los datos son *transversales* cuando se observan muchas unidades en un mismo momento; *longitudinales*, cuando se observa una unidad a lo largo del tiempo; y *de panel*, cuando se observan las mismas unidades en varios momentos.]

Las ventas de las empresas de un sector en 2025 son datos transversales; la inflación mensual de la Argentina desde 2017, datos longitudinales; y las ventas de las mismas empresas entre 2019 y 2025, datos de panel. En esta asignatura trabajamos con datos transversales; las series de tiempo se analizan en Econometría.

#tener[Un indicador proviene del análisis estadístico de una variable. Antes de usar un dato secundario hay que leer su metodología: qué se midió, en quiénes, con qué cobertura y desde cuándo. Un cambio de metodología puede parecer un cambio en la economía.]

#sec("1.3", [Escalas de medición y tipos de datos], min: 10)

#pregunta("Mesa de análisis financiero")[Las calificadoras de riesgo asignan a cada bono una nota: AAA, AA, A, BBB… ¿Se puede calcular la «calificación promedio» de una cartera de bonos?]

Las escalas de medición se presentan en *orden de inclusión*: cada una cumple las propiedades de la anterior y agrega una nueva.

#defi("Escala nominal")[Los valores son etiquetas o nombres de los atributos de la variable. Las categorías son mutuamente excluyentes y exhaustivas.]

La rama de actividad de una empresa, la provincia de residencia o el régimen de tenencia de la vivienda se miden en escala nominal: cada unidad pertenece a una sola categoría, y las categorías no tienen un orden.

#defi("Escala ordinal")[Cumple la propiedad de la escala nominal y, además, permite establecer un orden o jerarquía entre las categorías.]

La calificación crediticia de un bono, el nivel educativo alcanzado o la expectativa de ventas de una pyme (caerán, se mantendrán, crecerán) se miden en escala ordinal: AAA está por encima de AA, pero no se puede decir cuánto.

#defi("Escala numérica")[Cumple las propiedades de la escala ordinal y, además, la distancia entre valores se expresa en términos de una unidad de medición fija, que tiene un significado.]

El salario en pesos, la tasa de interés en puntos porcentuales o la cantidad de empleados se miden en escala numérica: la diferencia entre una tasa del 30 % y una del 32 % es la misma que entre una del 40 % y una del 42 %.

#defi("Variable cuantitativa discreta y continua")[Una variable cuantitativa es *discreta* cuando solo puede tomar valores aislados, en general enteros, como la cantidad de empleados de una empresa; es *continua* cuando puede tomar cualquier valor de un intervalo de números reales, como el ingreso de un hogar o una tasa de interés.]

#tabla(([Tipo de dato], [Escala de medición], [Ejemplo económico]), ([Cualitativo], [Nominal u ordinal], [Rama de actividad; nivel educativo]),
    ([Cuantitativo discreto], [Numérica], [Cantidad de perceptores de ingreso del hogar; cantidad de empleados]),
    ([Cuantitativo continuo], [Numérica], [Ingreso per cápita familiar; tasa de interés]),
  titulo: [Tipo de dato según la escala de medición], fuente: [Cátedra de Estadística, FCE-UNL.], alinear: (left, left, left), columnas: (2.8cm, 3.4cm, 1fr))

#tener[La escala de medición define qué se puede hacer con los datos: qué tablas, qué gráficos y qué medidas tienen sentido. Con variables medidas en escala ordinal, como la calificación crediticia, no se calcula un promedio, pero sí se puede informar la categoría más frecuente.]

#tener[Que una categoría esté codificada con un número (en una base, «1 = Argentina, 2 = Extranjera») no la vuelve numérica: el promedio de esos códigos no significa nada.]

#sec("1.4", [Población estadística y muestra], min: 10)

#pregunta("Observatorio de empleo")[La Encuesta Permanente de Hogares no entrevista a todos los hogares del país. ¿Cómo puede, entonces, informar la tasa de desocupación de todo el aglomerado?]

En el lenguaje cotidiano, y en demografía, _población_ es el conjunto de personas que habitan un territorio. En estadística, el término tiene un sentido distinto.

#defi("Población estadística")[Es el conjunto de todas las medidas, repetidas o no, experimentales o ideales, de la característica que se desea investigar, en un proceso de medición sobre todos los elementos que son portadores de dicha característica, mediante una escala predefinida, identificando el tiempo y el espacio con precisión.]

#defi("Muestra")[Es un subconjunto de datos de la población estadística.]

#ejemplo("Encuesta Permanente de Hogares")[La Encuesta Permanente de Hogares (EPH) del INDEC releva, cada trimestre, una muestra de hogares de los principales aglomerados urbanos del país, entre ellos el Gran Santa Fe. Los hogares del aglomerado son las *unidades experimentales*; con ellos pueden definirse varias *variables* y, por cada una, una *población estadística diferente*:
- los ingresos totales familiares de los hogares del Gran Santa Fe en el tercer trimestre de 2026;
- la cantidad de perceptores de ingreso de esos hogares;
- el régimen de tenencia de sus viviendas.
Los datos de los hogares efectivamente encuestados forman una *muestra* de cada una de esas poblaciones.

#lectura[Que la tasa de desocupación de la EPH sea confiable depende de que la muestra sea *representativa*: los hogares se seleccionan al azar con un diseño probabilístico, y en cantidad suficiente.]]

#defi("Muestra representativa")[Es aquella que reproduce, de manera aproximada, las características de la población estadística de la que proviene. Para evitar sesgos, los datos deben seleccionarse al azar; además, la cantidad debe ser suficiente, porque muestras distintas de una misma población pueden dar resultados distintos, y esa variabilidad disminuye a medida que aumenta el tamaño de la muestra.]

#tener[En la clase se explora la representatividad con una simulación.]

#tener[Que un conjunto de datos sea población o muestra depende de la pregunta. Las 50 empresas del Panel Bursátil Litoral son la población si la pregunta es sobre esas empresas, pero no son una muestra representativa de las empresas argentinas: son grandes y cotizan en bolsa. La teoría del muestreo se desarrolla en Estadística II.]

#sec("1.5", [Presentación de datos: tablas], min: 25, video: 4)

#pregunta("Ministerio de economía")[El ministerio necesita saber cómo se distribuyen los hogares según la cantidad de personas que aportan ingresos. ¿Cómo se presenta esa información para que se entienda sin leer la base?]

Una *tabla de distribución de frecuencias* muestra los valores o categorías de la variable y la cantidad de veces que se observa cada uno. Para que se entienda por sí sola:
- *Título arriba*, que comience con «Distribución de…» y diga qué se describe, de quiénes, dónde y cuándo.
- *Encabezados en contexto*: no «frecuencia», sino «Cantidad de hogares», «% de empresas».
- *Fuente abajo* y, cuando haga falta, una *observación* (una definición, un cambio de criterio, valores perdidos).
- Porcentajes con *un decimal* y fila de *total*.

Sea una variable con $k$ categorías o valores observados en $n$ unidades.

#defi("Frecuencia absoluta")[Es la cantidad de veces que se observa el valor o la categoría $i$ de la variable. Se simboliza $f_i$.]

Como cada unidad pertenece a una sola categoría, $sum_(i=1)^k f_i = n$.

#defi("Frecuencia relativa")[Es el cociente entre la frecuencia absoluta y la cantidad total de datos: $h_i = f_i \/ n$. Multiplicada por 100 se obtiene la *frecuencia relativa porcentual*.]

#defi("Frecuencia acumulada creciente")[Es la cantidad de datos que tienen un valor *menor* que el de la fila o, según se defina, *menor o igual* que (es decir, «a lo sumo») ese valor. En el segundo caso, para la fila $j$, $F_j = sum_(i=1)^j f_i$.]

Como hay dos formas de acumular, el encabezado de la columna debe decir cuál se usa: «Cantidad de hogares con menos perceptores», «Cantidad de empresas con a lo sumo esa cantidad». Si se acumula en el otro sentido (cuántos datos tienen un valor *mayor que* el de la fila, o *al menos* ese valor), la frecuencia acumulada es *decreciente*. Acumular solo tiene sentido cuando las categorías tienen un orden.

#prop("Las frecuencias relativas suman 1", [Para cualquier tabla con $k$ categorías y $n$ datos, $sum_(i=1)^k h_i = 1$.],
  (
    ($sum_(i=1)^k h_i = sum_(i=1)^k f_i / n$, [Definición de frecuencia relativa]),
    ($= 1/n sum_(i=1)^k f_i$, [$1 \/ n$ es constante: sale de la sumatoria]),
    ($= 1/n dot n = 1 quad square$, [La suma de las frecuencias absolutas es $n$]),
  ), cierre: [Por la misma razón, si se acumula con «menor o igual», la última frecuencia acumulada es $F_k = n$ y el último porcentaje acumulado es 100.])

#ejemplo("Ministerio de economía")[
#tabla(([Cantidad de perceptores], [Cantidad de hogares], [% de hogares], [Cantidad de hogares con menos perceptores]), ([1], [14], [23,3], [0]), ([2], [26], [43,3], [14]), ([3], [12], [20,0], [40]), ([4], [6], [10,0], [52]), ([5], [2], [3,3], [58]),
    ([Total], [60], [99,9], []),
  titulo: [Distribución de los hogares de una muestra del aglomerado Gran Santa Fe según la cantidad de perceptores de ingreso. Tercer trimestre de 2026], fuente: [Relevamiento del área de estudios del ministerio (datos ficticios).], obs: [Los porcentajes no suman 100,0 por redondeo.], total: true, alinear: (center, center, center, center), columnas: (2.6cm, 2.3cm, 2.1cm, 3.6cm))

#lectura[Dos de cada tres hogares (40 de 60) tienen uno o dos perceptores: en ellos, la pérdida de un ingreso compromete gran parte del presupuesto familiar.]]

#argumentar("contradicción aparente")[En la tabla anterior los porcentajes suman 99,9. ¿Contradice eso la proposición? Expliquen con la definición de frecuencia relativa por qué la suma exacta es 1, y en qué paso de la construcción de la tabla aparece la diferencia.]

#subsec[Datos agrupados en intervalos de clase]
Cuando una variable cuantitativa toma muchos valores distintos, los valores se agrupan en *intervalos de clase* $\[L_i ; L_(i+1))$, que incluyen el límite inferior y excluyen el superior. La *amplitud* es $A_i = L_(i+1) - L_i$ y la *marca de clase* es el punto medio $m_i = (L_i + L_(i+1)) \/ 2$. Si todos los intervalos tienen la misma amplitud, las clases son *homogéneas*. Cuando no hay un criterio previo (por ejemplo, tramos fijados por una norma tributaria), una regla empírica para la cantidad de intervalos es la *regla de Sturges*:

#formula([Regla de Sturges], $K = [1 + 3,322 dot log_(10) n]$ )

donde $K$ es la cantidad de intervalos de clase y $n$, la cantidad de datos. Los corchetes simbolizan la parte entera, y la amplitud se elige de modo que los límites sean valores accesibles de leer. La expresión es equivalente a $K = [1 + log_2 n]$: como $3,322 approx 1 \/ log_(10) 2$, por la propiedad de cambio de base $3,322 dot log_(10) n approx log_(10) n \/ log_(10) 2 = log_2 n$, que también puede calcularse como $ln n \/ ln 2$.

#ejemplo("Observatorio de empleo")[Se registró el salario bruto (en miles de \$) de 150 asalariados registrados de una rama de actividad de la provincia en septiembre de 2026. El menor salario fue de 612 y el mayor, de 2.985. Con la regla de Sturges, $K = [ 1 + 3,322 dot log_(10) 150]$ , es decir, 8 intervalos. Como los datos van de 612 a 2.985, se toman intervalos de amplitud 300 desde 600 hasta 3.000: $(3.000 - 600) \/ 8 = 300$.
#tabla(([Salario bruto (miles de \$)], [Cantidad de asalariados], [% de asalariados], [Cantidad de asalariados con salario menor al límite inferior]), ([\[600 ; 900)], [9], [6,0], [0]), ([\[900 ; 1.200)], [21], [14,0], [9]), ([\[1.200 ; 1.500)], [34], [22,7], [30]), ([\[1.500 ; 1.800)], [31], [20,7], [64]),
    ([\[1.800 ; 2.100)], [23], [15,3], [95]), ([\[2.100 ; 2.400)], [15], [10,0], [118]), ([\[2.400 ; 2.700)], [10], [6,7], [133]), ([\[2.700 ; 3.000)], [7], [4,7], [143]),
    ([Total], [150], [100,0], []),
  titulo: [Distribución de los asalariados registrados de una rama de actividad de la provincia de Santa Fe según salario bruto. Septiembre de 2026], fuente: [Registros administrativos de la rama (datos ficticios).], total: true, alinear: (center, center, center, center), columnas: (2.9cm, 2.5cm, 2.3cm, 3.4cm))

#lectura[Uno de cada cinco asalariados (30 de 150) cobra menos de 1,2 millones de pesos, y solo el 11,3 % supera los 2,4 millones.]]

#video([Regla de Sturges], "https://youtu.be/FoUuLmJL_zY", dur: [4 min])[Tratamiento de datos agrupados en intervalos de clase: cuándo agrupar, con criterio previo o con reglas empíricas, y cómo se aplica la regla de Sturges.]

#sec("1.6", [Presentación de datos: gráficos y propiedad del área], min: 35, video: 16)

#pregunta("Distribución del ingreso")[Los tramos de ingreso que publica un organismo tienen distinta amplitud: de 0 a 200 mil pesos, de 200 a 400, …, de 1 a 2 millones. Si se grafican con barras de igual ancho, ¿qué se distorsiona?]

El gráfico adecuado depende del tipo de dato. Como las tablas, todo gráfico debe entenderse por sí solo: *título* («Distribución de…», o «Evolución de…» cuando se muestran observaciones a lo largo del tiempo), *leyenda en los ejes* (la variable con su unidad; la frecuencia en contexto), *leyenda de las series* cuando hay más de un grupo, *fuente* y, si hace falta, *observación*.

#tabla(([Tipo de datos], [Gráfico], [Qué representa]), ([Cualitativos], [De sectores (circular)], [El ángulo central (y el área) es proporcional a la frecuencia de cada categoría]),
    ([Cualitativos], [De barras simples, comparadas (agrupadas), segmentadas o bidireccionales], [El área de cada barra es proporcional a la frecuencia; con ancho constante, la longitud refleja la frecuencia]),
    ([Cuantitativos dato a dato], [De bastones / escalonado], [Frecuencias sin acumular / acumuladas]),
    ([Cuantitativos agrupados], [Histograma y polígono / ojiva], [El área es proporcional a la frecuencia / frecuencias acumuladas]),
  titulo: [Gráficos adecuados según el tipo de datos], fuente: [Cátedra de Estadística, FCE-UNL.], alinear: (left, left, left), columnas: (3.4cm, 4.4cm, 1fr))

#tener[Los gráficos de una distribución de frecuencias pueden construirse con frecuencias absolutas, relativas o relativas porcentuales. Como unas se obtienen de las otras dividiendo por $n$ (y multiplicando por 100), la forma del gráfico es la misma: solo cambia la escala del eje que representa las frecuencias. Para comparar distribuciones de conjuntos de datos con distinta cantidad de observaciones conviene usar frecuencias relativas, porque las absolutas dependen del tamaño de cada conjunto.]

#ejemplo("Cámara empresaria: sectores y barras simples")[
#figura([Distribución de las pymes industriales asociadas a una cámara empresaria santafesina según expectativa de ventas para el próximo trimestre. Septiembre de 2026],
  columnas(
    torta((("Caerán", 35), ("Se mantendrán", 40), ("Crecerán", 25))),
    barras(([Caerán], [Se mantendrán], [Crecerán]), (35, 40, 25),
      ylab: [% de pymes], max: 50, paso: 10, ancho: 6.4cm, alto: 3.8cm, dec: 1),
    anchos: (1fr, 1fr), alinear: horizon),
  fuente: [Encuesta de coyuntura de la cámara (datos ficticios).])

#lectura[Los dos gráficos muestran la misma distribución de las 60 pymes industriales. En el de sectores, el ángulo de cada porción es proporcional al porcentaje de pymes; en el de barras, la altura. Las barras permiten comparar mejor categorías con porcentajes parecidos (35 % y 40 %) y respetan el orden de la variable ordinal.]]

#ejemplo("Cámara empresaria: barras comparadas")[
#figura([Distribución de las pymes asociadas a una cámara empresaria santafesina según expectativa de ventas para el próximo trimestre, por sector. Septiembre de 2026],
  barras(("Caerán", "Se mantendrán", "Crecerán"), (35, 40, 25), (20, 45, 35),
    leyenda: ([Industria (60 pymes)], [Comercio (40 pymes)]), ylab: [% de pymes], xlab: [Expectativa de ventas para el próximo trimestre],
    max: 50, paso: 10, ancho: 11cm, alto: 4.4cm, dec: 1, ancho-barra: 1.1cm),
  fuente: [Encuesta de coyuntura de la cámara (datos ficticios).])

#lectura[Como los sectores tienen distinta cantidad de pymes, se comparan porcentajes. El saldo de expectativas (% que espera crecer menos % que espera caer) es de −10 puntos en la industria y de +15 en el comercio: el pesimismo se concentra en la industria.]]

#ejemplo("Ministerio de economía: gráfico de bastones")[
#figura([Distribución de los hogares de una muestra del aglomerado Gran Santa Fe según la cantidad de perceptores de ingreso. Tercer trimestre de 2026],
  bastones((1, 2, 3, 4, 5), (14, 26, 12, 6, 2), max: 30, paso: 5, ancho: 9cm,
    ylab: [Cantidad de hogares], xlab: [Cantidad de perceptores de ingreso del hogar]),
  fuente: [Relevamiento del área de estudios del ministerio (datos ficticios).])

#lectura[Los bastones finos y separados indican que la variable es discreta. El valor más frecuente es 2 perceptores por hogar.]]

#subsec[Histograma con clases heterogéneas: la densidad]
En un histograma, *el área de cada rectángulo es proporcional a la frecuencia*. Si las clases son homogéneas, la altura puede ser la frecuencia (o el porcentaje), porque todas las bases son iguales. Si no lo son, la altura debe ser la *densidad de clase*.

#formula([Densidad de clase], caso: [en porcentaje, $d_i = (100 dot h_i) \/ A_i$], $d_i = f_i / A_i$)<f-densidad>

#prop("Propiedad del área", [En un histograma construido con la densidad porcentual, el área total es 100 y el área de cada rectángulo es el porcentaje de datos de su clase, cualesquiera sean las amplitudes.],
  (
    ($"Área"_i = d_i dot A_i = (100 dot h_i) / A_i dot A_i$, [Área de un rectángulo; definición de densidad @f-densidad]),
    ($= 100 dot h_i$, [Simplificación ($A_i > 0$)]),
    ($sum_(i=1)^K "Área"_i = 100 sum_(i=1)^K h_i = 100 quad square$, [Linealidad de la sumatoria; las frecuencias relativas suman 1]),
  ))

#ejemplo("Distribución del ingreso")[
#tabla(([Ingreso per cápita (miles de \$)], [Cantidad de hogares], [% de hogares], [Amplitud], [Densidad (% por cada \$ 100 mil)]), ([\[0 ; 200)], [38], [19,0], [200], [9,50]), ([\[200 ; 400)], [52], [26,0], [200], [13,00]), ([\[400 ; 600)], [44], [22,0], [200], [11,00]),
    ([\[600 ; 1.000)], [46], [23,0], [400], [5,75]), ([\[1.000 ; 2.000)], [20], [10,0], [1.000], [1,00]),
    ([Total], [200], [100,0], [], []),
  titulo: [Distribución de los hogares de una muestra de un aglomerado según ingreso per cápita familiar. Tercer trimestre de 2026], fuente: [Relevamiento de hogares (datos ficticios).], obs: [La amplitud de la densidad se expresa en cientos de miles de pesos: por ejemplo, $23,0 \/ 4 = 5,75$.], total: true, alinear: (center, center, center, center, center), columnas: (3.1cm, 2.3cm, 2.1cm, 1.9cm, 3cm))
#figura([Distribución de los hogares de una muestra de un aglomerado según ingreso per cápita familiar. Tercer trimestre de 2026],
  histograma((0, 200, 400, 600, 1000, 2000), (9.5, 13.0, 11.0, 5.75, 1.0), etiquetas: true, max: 14, paso: 2, miles: 4,
    ylab: [% de hogares por cada \$ 100 mil], xlab: [Ingreso per cápita familiar (en miles de \$)]),
  fuente: [Relevamiento de hogares (datos ficticios).])

#lectura[Con barras de igual ancho, el tramo de 600 a 1.000 mil pesos (23 %) parecería tan poblado como el de 200 a 400 (26 %). Con la densidad se ve que, por cada 100 mil pesos de ingreso, en el segundo tramo hay más del doble de hogares: la distribución se concentra en los ingresos bajos y tiene una cola larga hacia la derecha.]]

#tener[*El eje de las frecuencias nunca se corta*: si no empieza en cero, la comparación entre barras se distorsiona. El eje de la variable cuantitativa sí puede cortarse cuando los datos están lejos del cero; el corte se marca sobre el eje con dos trazos oblicuos paralelos (\/\/), ubicados entre el origen y el primer valor representado, y se aclara en una observación.]

#video([Propiedad de los gráficos de distribución de frecuencia], "https://youtu.be/SU4M15eCkSM", dur: [9 min])[Por qué el área es proporcional a la cantidad de datos en los gráficos de sectores, de barras, en el histograma y en el polígono de frecuencias, con clases homogéneas y heterogéneas.]
#video([Cómo mentir con estadísticas… en Ciencias Económicas], "https://youtu.be/Qr6ID9hgeIw", dur: [2 min])[Cuatro trampas habituales al presentar datos, entre ellas cortar el eje de las frecuencias, y las buenas prácticas para no caer en ellas.]
#video([Tutorial: tablas y gráficos en InfoStat], "https://youtu.be/HaalGx2kREU", dur: [5 min])[Paso a paso para construir tablas de distribución de frecuencias, gráficos de barras, de sectores e histogramas con el software InfoStat.]

#sec("1.7", [Montos en el tiempo: moneda corriente y moneda constante], min: 15)

#pregunta("Consultora")[El salario básico de un convenio colectivo pasó de \$ 1.100.000 en diciembre de 2024 a \$ 1.380.000 en diciembre de 2025. ¿Los trabajadores ganaron un 25 % de poder adquisitivo?]

Con inflación, un mismo peso compra menos a medida que pasa el tiempo. Un monto está *en moneda corriente* (valores nominales) cuando está medido en pesos de cada período, y *en moneda constante* (valores reales) cuando está medido en pesos de un mismo período de referencia. Para pasar de uno a otro se *deflacta*, dividiendo por un índice de precios como el IPC. Los números índice y la deflactación se estudian formalmente en la Unidad 2; acá interesa una relación que se usa todo el tiempo.

#prop("Variación real", [Si un monto nominal varía en una proporción $n$ entre dos períodos y los precios varían en una proporción $pi$, la variación real del monto es $r = (1 + n) \/ (1 + pi) - 1$.],
  (
    ($r = (V_1 \/ P_1) / (V_0 \/ P_0) - 1$, [Definición de variación del monto deflactado ($V \/ P$)]),
    ($= (V_1 \/ V_0) / (P_1 \/ P_0) - 1$, [Álgebra de cocientes]),
    ($= (1 + n) / (1 + pi) - 1 quad square$, [Definición de variación relativa: $V_1 \/ V_0 = 1 + n$, $P_1 \/ P_0 = 1 + pi$]),
  ), cierre: [De aquí, $r = (n - pi) \/ (1 + pi)$: la resta $n - pi$ es una buena aproximación de $r$ solo cuando la inflación es baja.])

#ejemplo("Consultora")[El salario varió $n = 1.380 \/ 1.100 - 1 approx 0,2545$ (25,5 %). Los precios al consumidor subieron un 31,5 % entre diciembre de 2024 y diciembre de 2025 (INDEC), de modo que
$ r = ("1,2545") / ("1,315") - 1 approx -0,046 . $

#lectura[El salario real cayó un 4,6 %. La resta $25,5 - 31,5 = -6$ puntos exagera la caída, porque con una inflación del 31,5 % la aproximación $r approx n - pi$ deja de ser buena.]]

#tener[El título o el encabezado debe indicar siempre si los montos están a precios corrientes o constantes, y de qué período. Comparar montos de distintos años sin deflactar es una de las formas más habituales de presentar datos económicos de manera engañosa.]

#sec("1.8", [Medidas de tendencia central], min: 35)

#pregunta("Cámara empresaria")[Un informe dice que «la pyme promedio de la cámara facturó 363 millones de pesos en 2025». Si siete de las nueve pymes facturaron menos de 211 millones, ¿qué tan representativa es esa cifra?]

En lo que sigue, $x_1, dots, x_n$ son los datos observados y $x_((1)) <= x_((2)) <= dots <= x_((n))$, el lote ordenado (estadísticos de orden).

#defi("Moda (Mo)")[Es el valor de la variable que se presenta con mayor frecuencia.]

Puede haber más de una moda o ser única. Se puede calcular en cualquier escala de medición, y puede no ser representativa del lote.

#defi("Mediana (Me)")[Es el valor que ocupa la posición central del lote ordenado:
#formula([Posición de la mediana], caso: [datos sin agrupar], $Pos Me = (n + 1) / 2$)<f-pos-me>]

Si $n$ es impar, la posición es un número entero y la mediana es el dato que ocupa esa posición: con $n = 9$, $Me = x_((5))$. Si $n$ es par, la posición cae entre dos datos y la mediana es el promedio de los dos valores centrales: con $n = 10$, $Pos Me = 5,5$ y $Me = (x_((5)) + x_((6))) \/ 2$. Es la misma interpolación que se usa para los percentiles (sección 1.9). La mediana se puede calcular desde la escala ordinal, puede no ser representativa y no se ve afectada por valores extremos.

#defi("Media aritmética")[Es el promedio aritmético de los datos: la suma de todos los datos dividida por la cantidad de datos.
#formula([Media aritmética], caso: [datos sin agrupar], $overline(x) = 1/n sum_(i=1)^n x_i$)<f-media>]

La media requiere escala numérica y es afectada por valores extremos.

#ejemplo("Cámara empresaria")[Facturación anual (en millones de \$) de las nueve pymes metalúrgicas asociadas a una cámara en 2025, ya ordenadas:
#lote(120, 135, 150, 160, 170, 185, 210, 690, 1450)
La media es $overline(x) = 3.270 \/ 9 approx 363,3$ millones. La posición de la mediana es $(9 + 1) \/ 2 = 5$, de modo que $Me = x_((5)) = 170$ millones.

#lectura[Siete de las nueve pymes facturan menos que el promedio: las dos más grandes lo empujan hacia arriba. Para describir a la pyme típica, la mediana (170 millones) es más adecuada; la media sirve, en cambio, para reconstruir el total ($9 dot 363,3 approx 3.270$ millones).]]

#subsec[Propiedades de la media aritmética]

#prop("La suma de los desvíos respecto de la media es cero", [Para cualquier lote de datos, $sum_(i=1)^n (x_i - overline(x)) = 0$.],
  (
    ($sum_(i=1)^n (x_i - overline(x)) = sum_(i=1)^n x_i - sum_(i=1)^n overline(x)$, [Linealidad de la sumatoria]),
    ($= sum_(i=1)^n x_i - n dot overline(x)$, [$overline(x)$ es constante: se suma $n$ veces]),
    ($= sum_(i=1)^n x_i - n dot 1/n sum_(i=1)^n x_i = 0 quad square$, [Definición de media @f-media]),
  ), cierre: [La media es el *punto de equilibrio* del lote. Consecuencia: salvo que todos los datos sean iguales, siempre hay datos por debajo de la media.])

#prop("La media minimiza la suma de los desvíos cuadráticos", [La función $g(c) = sum_(i=1)^n (x_i - c)^2$ alcanza su mínimo absoluto en $c = overline(x)$.],
  (
    ($g'(c) = sum_(i=1)^n 2 (x_i - c) dot (-1) = -2 sum_(i=1)^n (x_i - c)$, [Derivada de una suma; regla de la cadena]),
    ($g'(c) = 0 <==> sum_(i=1)^n x_i - n c = 0 <==> c = overline(x)$, [Condición de primer orden; despeje y definición de media]),
    ($g''(c) = 2n > 0$, [Criterio de la derivada segunda: mínimo local]),
    ([$g$ es una parábola convexa: el mínimo es absoluto $quad square$], [Función cuadrática con coeficiente principal $n > 0$]),
  ), cierre: [Si hay que resumir un lote con un único número y el costo de equivocarse es el error al cuadrado, el mejor número es la media. Es la idea del método de mínimos cuadrados que se usa en Econometría.])

#prop("Media de la unión de dos grupos", [Si un grupo de $n_1$ datos tiene media $overline(x)_1$ y otro de $n_2$ datos tiene media $overline(x)_2$, la media del conjunto ($n = n_1 + n_2$) es $overline(x) = n_1/n overline(x)_1 + n_2/n overline(x)_2$.],
  (
    ($overline(x) = 1/n sum_("todos") x_i = 1/n (sum_("grupo 1") x_i + sum_("grupo 2") x_i)$, [Definición de media; los grupos son disjuntos]),
    ($= 1/n (n_1 overline(x)_1 + n_2 overline(x)_2)$, [Definición de media de cada grupo]),
    ($= n_1/n overline(x)_1 + n_2/n overline(x)_2 quad square$, [Propiedad distributiva]),
  ), cierre: [La media del conjunto es un *promedio ponderado* de las medias de los grupos, con pesos iguales a la proporción de datos de cada uno. La propiedad se extiende a $k$ grupos.])

#ejemplo("Observatorio de empleo")[En un relevamiento, los 1.200 hogares de la zona norte de una ciudad tienen un ingreso medio de 950 mil pesos y los 800 de la zona sur, de 1.240 mil. El ingreso medio de los 2.000 hogares es
$ overline(x) = 1.200 / 2.000 dot 950 + 800 / 2.000 dot 1.240 = 570 + 496 = 1.066 "mil pesos" . $

#lectura[El promedio simple de los dos promedios (1.095 mil) sobrestima el ingreso medio, porque le da el mismo peso a la zona sur, que tiene menos hogares.]]

#subsec[Media y mediana con datos agrupados]
Con la tabla agrupada, cada intervalo se trata como un grupo cuyos datos se resumen en su marca de clase: por la proposición anterior, la media es el promedio ponderado de las marcas de clase. El resultado es una *aproximación*.

#formula([Media], caso: [datos agrupados], $overline(x) approx 1/n sum_(i=1)^K m_i f_i = sum_(i=1)^K m_i h_i$)
#formula([Mediana], caso: [datos agrupados], $Me approx L_i + (n\/2 - F_(i-1)) / f_i dot A_i$)<f-mediana-agrupados>

En @f-mediana-agrupados, $\[L_i ; L_(i+1))$ es el intervalo que contiene la posición central, $F_(i-1)$ la cantidad de datos menores que $L_i$, $f_i$ su frecuencia y $A_i$ su amplitud. La fórmula supone que los datos se reparten uniformemente dentro del intervalo.

#ejemplo("Observatorio de empleo")[Con la tabla de salarios de la sección 1.5 (marcas de clase 750, 1.050, …, 2.850):
$ sum_(i=1)^8 m_i f_i &= 750 dot 9 + 1.050 dot 21 + 1.350 dot 34 + 1.650 dot 31 \
 &+ 1.950 dot 23 + 2.250 dot 15 + 2.550 dot 10 + 2.850 dot 7 = 249.900 $
y $overline(x) approx 249.900 \/ 150 = 1.666$ miles de pesos. Para la mediana, $n \/ 2 = 75$: hay 64 asalariados con salario menor que 1.500 y 95 con salario menor que 1.800, de modo que $Me approx 1.500 + (75 - 64) \/ 31 dot 300 approx 1.606,5$ miles de pesos.

#lectura[La mitad de los asalariados de la rama cobra menos de 1,61 millones; la media (1,67 millones) es algo mayor, por la cola de salarios altos.]]

#argumentar("contraejemplo")[¿Vale para la mediana una propiedad como la de la media de la unión de dos grupos? Es decir, ¿la mediana de la unión puede calcularse siempre a partir de las medianas y los tamaños de los grupos? Construyan un contraejemplo con dos grupos de tres datos cada uno que tengan las mismas medianas y tamaños, pero cuyas uniones tengan medianas distintas.]

#tener[La mediana también resuelve un problema de optimización: minimiza $sum |x_i - c|$, la suma de los desvíos *absolutos*. Pueden intentar justificarlo analizando cómo cambia esa suma cuando $c$ se mueve un poco hacia la izquierda o hacia la derecha de un dato.]

#sec("1.9", [Medidas de posición], min: 20)

#pregunta("Consultora de precios")[En un mes, ¿qué variación de precios no fue superada por el 75 % de los rubros de la canasta? ¿Y cuáles fueron los rubros que más aumentaron?]

#defi("Medida de posición")[Es aquella que caracteriza al lote de datos en cuanto a la proporción de datos que queda por debajo y por encima de ella. Se ubica en una determinada posición dentro del lote ordenado, independientemente de los valores que este contenga. Son medidas de posición los percentiles, los cuartiles, los deciles y la mediana.]

#defi("Percentiles, cuartiles y deciles")[Los *percentiles* son 99 valores de la variable que dividen al lote ordenado en 100 partes, cada una con aproximadamente el 1 % de las observaciones: $P_i$ deja por debajo aproximadamente el $i$ % de los datos y por encima, el $(100 - i)$ %. Los *cuartiles* son tres valores que dividen al lote ordenado en cuatro partes, cada una con aproximadamente el 25 % de las observaciones: $Q_1 = P_25$, $Q_2 = Me = P_50$ y $Q_3 = P_75$. Los *deciles* son nueve valores que lo dividen en diez partes: $D_1 = P_10$, $D_2 = P_20$, …, $D_9 = P_90$.]

#figura(none,
  particion((25, 25, 25, 25), cortes: ($Q_1 = P_25$, $Me = P_50$, $Q_3 = P_75$), extremos: ($x_((1))$, $x_((n))$)),
  epigrafe: [Los cuartiles dividen el lote ordenado, del menor dato $x_((1))$ al mayor $x_((n))$, en cuatro partes con aproximadamente la misma cantidad de datos.])

#formula([Posición de un percentil], caso: [datos sin agrupar], $Pos P_i = ((n + 1) dot i) / 100$)

Si la posición $p$ no es entera, se interpola linealmente entre los estadísticos de orden vecinos: con $p = k + r$, $k$ entero y $0 < r < 1$, $P_i = x_((k)) + r dot (x_((k+1)) - x_((k)))$.

#ejemplo("Consultora de precios")[Variación mensual de precios (%) de los 19 rubros de una canasta relevada por una consultora en septiembre de 2026, ya ordenadas:
#lote(0.8, 1.1, 1.3, 1.5, 1.6, 1.8, 1.9, 2.0, 2.1, 2.2, 2.3, 2.5, 2.6, 2.8, 3.0, 3.3, 3.6, 6.4, 9.8, dec: 1)

Como $n + 1 = 20$:
- $Pos Q_1 = 20 dot 25 \/ 100 = 5$, entonces $Q_1 = x_((5)) = 1,6$ %. Aproximadamente el 25 % de los rubros aumentó 1,6 % o menos.
- $Pos Me = 10$, entonces $Me = x_((10)) = 2,2$ %; $Pos Q_3 = 15$, entonces $Q_3 = x_((15)) = 3,0$ %.
- $Pos P_10 = 2$, entonces $P_10 = 1,1$ %; $Pos P_90 = 18$, entonces $P_90 = 6,4$ %.
- $Pos P_33 = 20 dot 33 \/ 100 = 6,6$, entonces $P_33 = x_((6)) + 0,6 dot (x_((7)) - x_((6))) = 1,8 + 0,6 dot 0,1 = 1,86$ %.

#lectura[La mitad de los rubros aumentó 2,2 % o menos y tres de cada cuatro, 3 % o menos. Los dos rubros por encima del percentil 90 (6,4 % y 9,8 %) explican buena parte de la variación del índice: en la sección 1.11 vamos a ver si son valores atípicos.]]

#tener[En economía, los cocientes entre percentiles son medidas de desigualdad muy usadas: por ejemplo, $P_90 \/ P_10$ indica cuántas veces mayor es el ingreso que deja por debajo al 90 % de los hogares que el que deja por debajo al 10 %. A diferencia de la media, no se ven afectados por unos pocos ingresos extremadamente altos.]

#sec("1.10", [Medidas de dispersión], min: 30)

#pregunta("Mesa de análisis financiero")[Un bono y una acción rindieron, en promedio, un 2 % mensual durante el último año. ¿Da lo mismo invertir en cualquiera de los dos?]

#defi("Rango")[Es la distancia entre el mayor y el menor valor del lote: $x_((n)) - x_((1))$.]

El rango solo usa dos valores y es muy sensible a un valor alejado.

#defi("Varianza")[Es la suma de los cuadrados de los desvíos de cada dato respecto de la media aritmética, dividida por $n - 1$:
#formula([Varianza], caso: [datos sin agrupar], $s^2 = 1/(n - 1) sum_(i=1)^n (x_i - overline(x))^2$)<f-varianza>]

La varianza mide cuánto se alejan, en promedio, los datos de la media. Como se calcula con los desvíos al cuadrado, se expresa en la unidad de la variable al cuadrado.

#defi("Desviación estándar y coeficiente de variación")[La *desviación estándar* es la raíz cuadrada de la varianza; el *coeficiente de variación* expresa la desviación estándar como porcentaje de la media:
#formula([Desviación estándar], $s = sqrt(s^2)$)
#formula([Coeficiente de variación], caso: [$overline(x) > 0$], $CV = s / overline(x) dot 100$)]

La desviación estándar se expresa en la unidad de la variable; el coeficiente de variación no tiene unidad. Por eso se usa para comparar la variabilidad de lotes con medias distintas o con distintas unidades (por ejemplo, precios de quesos por kilo y de leches por litro).

#tener[La varianza se divide por $n - 1$ y no por $n$ porque, cuando los datos son una muestra, así estima mejor la varianza de la población; por qué, se demuestra en Estadística II. Es la versión que informa InfoStat por defecto; con muchos datos, la diferencia entre dividir por $n$ o por $n - 1$ es pequeña.]

#prop("Fórmula de trabajo de la varianza", [$s^2 = 1/(n - 1) (sum_(i=1)^n x_i^2 - n overline(x)^2)$.],
  (
    ($s^2 = 1/(n - 1) sum_(i=1)^n (x_i^2 - 2 x_i overline(x) + overline(x)^2)$, [Definición de varianza; desarrollo del cuadrado de un binomio]),
    ($= 1/(n - 1) (sum_(i=1)^n x_i^2 - 2 overline(x) sum_(i=1)^n x_i + n overline(x)^2)$, [Linealidad de la sumatoria; constantes fuera de ella]),
    ($= 1/(n - 1) (sum_(i=1)^n x_i^2 - 2 n overline(x)^2 + n overline(x)^2) = 1/(n - 1) (sum_(i=1)^n x_i^2 - n overline(x)^2) quad square$, [Definición de media @f-media: $sum x_i = n overline(x)$]),
  ), cierre: [Como $s^2 >= 0$, resulta $sum x_i^2 >= n overline(x)^2$, es decir, una desigualdad útil: la media de los cuadrados nunca es menor que el cuadrado de la media.])

#ejemplo("Mesa de análisis financiero")[Rendimientos mensuales (%) de un bono y de una acción entre octubre de 2025 y septiembre de 2026:
#lote(1.8, 2.1, 1.9, 2.4, 2.0, 2.2, 1.7, 2.3, 2.0, 2.1, 1.9, 1.6, dec: 1, rotulo: [Bono])
#lote(5.2, -3.1, 4.0, 6.5, -2.4, 3.3, -4.0, 7.1, 1.2, -1.5, 4.6, 3.1, dec: 1, rotulo: [Acción])
En ambos casos $sum x_i = 24$ y $overline(x) = 2$ %. Con la fórmula de trabajo: para el bono, $sum x_i^2 = 48,62$ y $s^2 = (48,62 - 12 dot 2^2) \/ 11 approx 0,0564$; para la acción, $sum x_i^2 = 212,42$ y $s^2 = (212,42 - 48) \/ 11 approx 14,95$.
#tabla(([Activo], [Rendimiento medio], [Rango], [Varianza], [Desviación estándar], [Coeficiente de variación]), ([Bono], [2,0], [0,8], [0,06], [0,24], [11,9 %]), ([Acción], [2,0], [11,1], [14,95], [3,87], [193,3 %]),
  titulo: [Medidas de resumen de los rendimientos mensuales (%) de un bono y una acción. Octubre de 2025 a septiembre de 2026], fuente: [Mesa de análisis (datos ficticios).], columnas: (2cm, 2cm, 1.8cm, 1.8cm, 2.4cm, 2.4cm))

#lectura[Con el mismo rendimiento medio, la acción tuvo una dispersión dieciséis veces mayor: rindió entre −4 % y 7,1 % por mes. En finanzas, la desviación estándar de los rendimientos es la medida más usada del *riesgo*; un inversor con aversión al riesgo preferiría el bono.]]

#subsec[Transformaciones lineales]
Pasar de pesos a dólares, de miles a millones, o sumar un monto fijo a todos los salarios son *transformaciones lineales* de los datos: $y_i = a + b x_i$.

#prop("Efecto de una transformación lineal", [Si $y_i = a + b x_i$ para todo $i$, entonces $overline(y) = a + b overline(x)$ y $s_y = |b| dot s_x$.],
  (
    ($overline(y) = 1/n sum_(i=1)^n (a + b x_i) = 1/n (n a + b sum_(i=1)^n x_i) = a + b overline(x)$, [Definición de media; linealidad de la sumatoria]),
    ($y_i - overline(y) = (a + b x_i) - (a + b overline(x)) = b (x_i - overline(x))$, [Resultado anterior]),
    ($s_y^2 = 1/(n - 1) sum_(i=1)^n b^2 (x_i - overline(x))^2 = b^2 s_x^2$, [Definición de varianza; $b^2$ sale de la sumatoria]),
    ($s_y = sqrt(b^2 s_x^2) = |b| dot s_x quad square$, [Raíz cuadrada de un producto; $sqrt(b^2) = |b|$]),
  ))

#ejemplo("Observatorio de empleo")[Los salarios de la sección 1.5 tienen media 1.666 y desviación estándar 540,5 miles de pesos (calculadas con los datos agrupados), con $CV approx 32,4$ %.
- *En dólares*, con un tipo de cambio supuesto de 1.450 \$ por dólar ($a = 0$, $b = 1 \/ 1.450$): media $approx 1,149$ y desvío $approx 0,373$ miles de US\$; el CV sigue siendo 32,4 %.
- *Con un aumento de suma fija* de 100 mil pesos para todos ($a = 100$, $b = 1$): la media pasa a 1.766, el desvío no cambia y el CV baja a 30,6 %.

#lectura[Un aumento de suma fija no cambia la dispersión absoluta de los salarios, pero reduce la relativa: achica las diferencias en proporción al salario.]]

#argumentar("auditar una demostración hecha por IA")[Una IA respondió: «Si $y = a + b x$, entonces $s_y = b dot s_x$ y, en consecuencia, $CV_y = CV_x$ para cualquier $a$ y $b$: el coeficiente de variación nunca cambia al transformar los datos». Identifiquen los dos errores, corríjanlos y demuestren para qué valores de $a$ y $b$ el CV sí se mantiene.]

#sec("1.11", [Forma de la distribución y diagrama de caja], min: 25)

#pregunta("Consultora de precios")[Dos rubros de la canasta (tarifas y transporte) aumentaron mucho más que el resto. ¿Son un error de relevamiento, un caso aislado o el síntoma de un cambio de precios relativos?]

#subsec[Asimetría]
Una distribución es *simétrica* respecto de un valor $c$ cuando los valores que se encuentran a igual distancia de $c$, uno por debajo y otro por encima, tienen la misma frecuencia. Gráficamente, el eje vertical trazado en $c$ divide la representación en dos mitades que son imagen especular una de la otra, y la media y la mediana coinciden en $c$ (o toman valores muy próximos, si la simetría es aproximada). Es *asimétrica a la derecha* (positiva) cuando tiene una cola hacia los valores altos, como el ingreso de los hogares o la facturación de las empresas; la media queda por encima de la mediana. Es *asimétrica a la izquierda* (negativa) cuando la cola se extiende hacia los valores bajos; la media queda por debajo de la mediana y, en general, $overline(x) < Me < Mo$.

#columnas(
  figura(none, histograma((0, 1, 2, 3, 4, 5, 6, 7), (2, 5, 9, 12, 9, 5, 2), ancho: 4.2cm, alto: 2.4cm, max: 12, paso: 4), epigrafe: [Simétrica]),
  figura(none, histograma((0, 1, 2, 3, 4, 5, 6, 7), (6, 12, 9, 6, 4, 2, 1), ancho: 4.2cm, alto: 2.4cm, max: 12, paso: 4), epigrafe: [Asimétrica a la derecha]),
  figura(none, histograma((0, 1, 2, 3, 4, 5, 6, 7), (1, 2, 4, 6, 9, 12, 6), ancho: 4.2cm, alto: 2.4cm, max: 12, paso: 4), epigrafe: [Asimétrica a la izquierda]),
  anchos: (1fr, 1fr, 1fr))

#defi("Momentos centrados")[El momento centrado de orden $r$ es $mu_r = 1/n sum_(i=1)^n (x_i - overline(x))^r$. Así, $mu_1 = 0$ (primera proposición de la sección 1.8) y $mu_2 = (n - 1) / n dot s^2$.]

#formula([Coeficiente de asimetría], $g_1 = mu_3 / mu_2^(3\/2)$)
#formula([Coeficiente de asimetría de Pearson], $A_P = (3 (overline(x) - Me)) / s$)

Al elevar los desvíos al cubo se conserva su signo: si los desvíos positivos grandes predominan, $mu_3 > 0$ y la asimetría es positiva. Dividir por $mu_2^(3\/2)$ hace que el coeficiente no tenga unidad.

#subsec[Curtosis]
#formula([Coeficiente de curtosis], $g_2 = mu_4 / mu_2^2 - 3$)

La *curtosis* mide cuánto pesan las colas de la distribución (los valores alejados del centro) en comparación con la distribución normal, que se estudia en la Unidad 4 y para la cual $mu_4 \/ mu_2^2 = 3$. Si $g_2 > 0$ la distribución es *leptocúrtica* (colas más pesadas que la normal); si $g_2 < 0$, *platicúrtica*; si $g_2 approx 0$, *mesocúrtica*. En finanzas, una curtosis alta de los rendimientos indica que los movimientos extremos son más frecuentes de lo que supondría un modelo normal.

#subsec[Resumen de cinco números y diagrama de caja]
#defi("Resumen de cinco números")[Está formado por $x_((1)) quad Q_1 quad Me quad Q_3 quad x_((n))$. Cada tramo entre valores adyacentes contiene aproximadamente el 25 % de los datos: comparar sus amplitudes permite ver dónde los datos están más dispersos.]

#formula([Rango intercuartílico], $RIC = Q_3 - Q_1$)

#defi("Diagrama de caja y valores atípicos")[El diagrama de caja muestra el 50 % central de los datos en una caja de $Q_1$ a $Q_3$, dividida por la mediana. Las *colas* llegan hasta el menor y el mayor valor que no son atípicos. Un valor es *atípico* si queda fuera de $\[Q_1 - 1,5 dot RIC ; Q_3 + 1,5 dot RIC\]$: es *alejado* si está entre $1,5 dot RIC$ y $3 dot RIC$ más allá del cuartil, y *muy alejado* si está a más de $3 dot RIC$. Los valores atípicos se marcan individualmente: en cada caso se indica si están a la izquierda o a la derecha de la distribución, y se usan símbolos distintos para alejados y muy alejados.]

#figura(none,
  caja-bigotes(4, 11, 15, 21, 29, atipicos: (37,), extremos: (46,), desde: 0, hasta: 48, rotulos: true, eje: false),
  epigrafe: [Partes de un diagrama de caja. La caja va de $Q_1$ a $Q_3$ y la divide la mediana; cada cola llega hasta el menor o el mayor valor que no es atípico.])

#ejemplo("Consultora de precios")[Se retoman las variaciones de los 19 rubros de la sección 1.9: $Q_1 = 1,6$, $Me = 2,2$, $Q_3 = 3,0$, mínimo 0,8 y máximo 9,8. La media es $overline(x) = 52,6 \/ 19 approx 2,77$ % y la desviación estándar, $s approx 2,09$ %.

*Zonas de valores atípicos.* $RIC = 3,0 - 1,6 = 1,4$. A la izquierda, $1,6 - 1,5 dot 1,4 = -0,5$: no hay atípicos. A la derecha, los valores alejados están entre $3,0 + 1,5 dot 1,4 = 5,1$ y $3,0 + 3 dot 1,4 = 7,2$: *6,4 es alejado*; por encima de 7,2, *9,8 es muy alejado*. La cola derecha llega hasta 3,6, el mayor valor no atípico.

*Forma.* $A_P = 3 (2,77 - 2,2) \/ 2,09 approx 0,82$, $g_1 approx 2,33$ y $g_2 approx 5,11$.

#figura([Distribución de la variación mensual de precios de los rubros de una canasta relevada por una consultora. Septiembre de 2026],
  caja-bigotes(0.8, 1.6, 2.2, 3.0, 3.6, atipicos: (6.4,), extremos: (9.8,), desde: 0, hasta: 10, paso: 1,
    color-mediana: "acento", xlab: [Variación mensual de precios (%)]),
  fuente: [Relevamiento de la consultora (datos ficticios).])

#lectura[La mitad central de los rubros aumentó entre 1,6 % y 3,0 %. La distribución es fuertemente asimétrica a la derecha ($g_1 > 0$, media mayor que la mediana) y leptocúrtica ($g_2 > 0$): dos rubros con aumentos muy por encima del resto concentran la cola. Antes de concluir, hay que volver a la fuente: si los aumentos son reales (por ejemplo, una actualización de tarifas), indican un cambio de precios relativos que el promedio por sí solo no muestra.]]

#tener[Las zonas de valores alejados y muy alejados se calculan para detectar atípicos, pero no se dibujan en el diagrama. El diagrama de caja también permite comparar varios lotes sobre una misma escala, por ejemplo, la variación de precios de los rubros en distintos meses o en distintas ciudades. Los coeficientes $g_1$ y $g_2$ los calcula el software; en clase interesa interpretarlos.]

#subsec[Qué hacer con los valores alejados]

Detectar un valor alejado no es motivo suficiente para eliminarlo. Un valor atípico es, ante todo, una señal que obliga a volver a la fuente y preguntarse por qué ocurrió. El tratamiento sigue tres pasos.

+ *Verificar.* Revisar si el valor es un error de registro, de carga o de medición (por ejemplo, un 64 en lugar de 6,4, o una unidad equivocada). Si es un error y puede corregirse con la fuente, se corrige; si no puede corregirse, se descarta.
+ *Analizar.* Si el valor es real, investigar qué lo explica: puede deberse a una situación excepcional (una actualización de tarifas, un salto del tipo de cambio) o pertenecer a otra población (un precio mayorista cargado en un relevamiento de precios minoristas). Muchas veces el valor alejado es el dato más informativo del conjunto.
+ *Decidir y comparar.* Si el valor es real y pertenece a la población estudiada, se conserva. En ese caso conviene describir la distribución con medidas resistentes, como la mediana y el rango intercuartílico, que casi no se ven afectadas por él. Para ver cuánto influye el valor, se pueden calcular las medidas con y sin él y comparar los resultados.

#tener[Si se decide excluir un valor, el informe debe decirlo explícitamente: cuántos valores se excluyeron, cuáles eran, por qué motivo y cómo cambian los resultados al quitarlos (por ejemplo, la media con y sin ese dato). Eliminar datos sin informarlo distorsiona las conclusiones y le quita al lector la posibilidad de evaluarlas.]

#subsec[Cómo se lee la asimetría en el diagrama de caja]

El diagrama de caja divide los datos en cuatro partes con igual cantidad de observaciones (25 % cada una). Por eso, cuando un tramo del diagrama es más largo que otro, no significa que tenga más datos, sino que esos datos están más dispersos. La simetría o asimetría de la distribución se reconoce comparando las longitudes de los tramos a cada lado de la mediana: en una distribución asimétrica, la mediana se acerca al extremo de la caja opuesto a la cola, y la cola de ese lado es más larga. El diagrama no permite, en cambio, apreciar otros rasgos de la forma, como la cantidad de modos: para eso se recurre al histograma.

En la canasta de la consultora, la mediana está más cerca de $Q_1$ que de $Q_3$ ($2,2 - 1,6 = 0,6$ contra $3,0 - 2,2 = 0,8$) y los dos valores atípicos (6,4 % y 9,8 %) están del lado de las variaciones altas. Ambos rasgos indican asimetría a la derecha, lo que coincide con que la media (2,77 %) supera a la mediana (2,2 %).

#sec("1.12", [Concentración y desigualdad: curva de Lorenz y coeficiente de Gini], min: 30)

#pregunta("Ministerio de economía")[El 20 % de los hogares con mayores ingresos recibe casi la mitad del ingreso total. ¿Cómo se resume en un solo número cuán desigual es una distribución?]

#defi("Curva de Lorenz")[Se ordenan las unidades (hogares, empresas) de menor a mayor según la variable (ingreso, ventas). Para cada proporción acumulada de unidades $p_k$ se calcula la proporción acumulada del total de la variable $L_k$. La curva de Lorenz une los puntos $(p_k ; L_k)$, desde $(0 ; 0)$ hasta $(1 ; 1)$. Si todas las unidades tuvieran el mismo valor, la curva coincidiría con la diagonal (*línea de igualdad*).]

#defi("Coeficiente de Gini")[Es el cociente entre el área $A$ comprendida entre la diagonal y la curva de Lorenz, y el área $A + B$ bajo la diagonal: $G = A \/ (A + B)$. Vale 0 si hay igualdad perfecta y se acerca a 1 cuanto mayor es la concentración.]

#prop("Fórmula de cálculo del coeficiente de Gini", [Si la curva de Lorenz es la poligonal que une los puntos $(p_k ; L_k)$, $k = 0, dots, m$, con $p_0 = L_0 = 0$, entonces $G = 1 - sum_(k=1)^m (p_k - p_(k-1))(L_k + L_(k-1))$.],
  (
    ($A + B = 1/2$, [Área del triángulo bajo la diagonal en el cuadrado unitario]),
    ($G = A / (A + B) = (1/2 - B) / (1/2) = 1 - 2B$, [Definición de Gini; $A = 1\/2 - B$]),
    ($B = sum_(k=1)^m (p_k - p_(k-1)) dot (L_k + L_(k-1)) / 2$, [Área bajo una poligonal: suma de las áreas de los trapecios]),
    ($G = 1 - sum_(k=1)^m (p_k - p_(k-1))(L_k + L_(k-1)) quad square$, [Reemplazo y álgebra]),
  ), cierre: [Con $n$ unidades individuales, $p_k - p_(k-1) = 1 \/ n$ y la fórmula queda $G = 1 - 1/n sum_(k=1)^n (L_k + L_(k-1))$.])

#ejemplo("Ministerio de economía")[
#tabla(([Quintil de hogares], [% acumulado de hogares ($p_k$)], [% del ingreso], [% acumulado del ingreso ($L_k$)]), ([1.º (20 % más pobre)], [20], [5], [5]), ([2.º], [40], [10], [15]), ([3.º], [60], [15], [30]), ([4.º], [80], [22], [52]), ([5.º (20 % más rico)], [100], [48], [100]),
  titulo: [Distribución del ingreso total familiar de los hogares de un aglomerado por quintiles de hogares. Tercer trimestre de 2026], fuente: [Relevamiento de hogares (datos ficticios).], columnas: (2.6cm, 2.8cm, 2.6cm, 2.8cm))
#figura([Curva de Lorenz del ingreso total familiar de los hogares de un aglomerado. Tercer trimestre de 2026],
  lorenz((0, 0.2, 0.4, 0.6, 0.8, 1), (0, 0.05, 0.15, 0.30, 0.52, 1)),
  fuente: [Relevamiento de hogares (datos ficticios).], obs: [$A$: área entre la diagonal y la curva; $B$: área bajo la curva.])
Como $p_k - p_(k-1) = 0,2$ para todo $k$:
$ G = 1 - 0,2 dot (0,05 + 0,20 + 0,45 + 0,82 + 1,52) = 1 - 0,2 dot 3,04 = 0,392 . $

#lectura[El 20 % más rico recibe casi diez veces lo que el 20 % más pobre (48 % contra 5 %). Un Gini de 0,392 es comparable a los valores que publica el INDEC para el ingreso per cápita familiar con la EPH, aunque cada uno se calcula sobre una variable y una población específicas.]]

#prop("Invariancia de escala del coeficiente de Gini", [Si todos los valores se multiplican por una constante $c > 0$ (por ejemplo, al expresar los ingresos en pesos de otro período o en dólares), la curva de Lorenz y el coeficiente de Gini no cambian.],
  (
    ($L_k^((c)) = (sum_(i <= k) c x_((i))) / (sum_(i = 1)^n c x_((i)))$, [Definición de proporción acumulada; multiplicar por $c > 0$ no altera el orden]),
    ($= (c sum_(i <= k) x_((i))) / (c sum_(i=1)^n x_((i))) = L_k$, [$c$ sale de las sumatorias y se simplifica]),
    ([Iguales $L_k$ dan igual poligonal, igual área $B$ e igual $G$ $quad square$], [Fórmula de cálculo del Gini]),
  ), cierre: [Por eso, para calcular el Gini de las ventas de un año no hace falta deflactarlas.])

#argumentar("verdadero o falso")[Decidan si cada enunciado es verdadero o falso. Si es verdadero, demuéstrenlo; si es falso, den un contraejemplo con dos unidades.
+ Si todos los hogares reciben un aumento de la misma cantidad de pesos, el coeficiente de Gini no cambia.
+ Para valores positivos, $0 <= G < 1$, y $G = 0$ si y solo si todas las unidades tienen el mismo valor.
+ Si se agrupan los hogares en quintiles, el Gini calculado con la tabla agrupada es mayor o igual que el calculado con los datos individuales.]

#sec("1.13", [Asociación entre atributos], min: 40)

#pregunta("Observatorio de empleo")[¿La desocupación afecta por igual a todas las personas activas, o se asocia con su nivel educativo? ¿Cómo se mide la intensidad de esa asociación?]

Hasta ahora analizamos una variable por vez. Cuando se observan *dos* variables cualitativas en las mismas unidades, la pregunta es si están *asociadas*: si conocer la categoría de una cambia lo que esperamos de la otra.

#defi("Tabla de contingencia")[Es una tabla de doble entrada que registra la frecuencia conjunta $f_(i j)$ de las unidades que presentan, a la vez, la categoría $i$ de la variable $X$ (filas, $i = 1, dots, r$) y la categoría $j$ de la variable $Y$ (columnas, $j = 1, dots, c$). Los totales de fila $f_(i dot) = sum_j f_(i j)$ y de columna $f_(dot j) = sum_i f_(i j)$ forman las *distribuciones marginales*, y $sum_i sum_j f_(i j) = n$.]

#defi("Distribuciones condicionales")[La distribución condicional de $Y$ dada la categoría $i$ de $X$ está formada por las frecuencias relativas $f_(i j) \/ f_(i dot)$, $j = 1, dots, c$: es la distribución de $Y$ *dentro* del grupo $i$. Se comparan las distribuciones condicionales entre sí y con la marginal.]

#defi("Independencia estadística")[Las variables son *independientes* (no están asociadas) si todas las distribuciones condicionales de $Y$ son iguales entre sí, y por lo tanto iguales a la marginal: $f_(i j) \/ f_(i dot) = f_(dot j) \/ n$ para todo $i, j$. Equivalentemente, $f_(i j) = (f_(i dot) dot f_(dot j)) \/ n$: la frecuencia *esperada bajo independencia*, que se anota $e_(i j)$.]

#formula([Valor chi-cuadrado], caso: [con frecuencias esperadas $e_(i j) = f_(i dot) f_(dot j) \/ n$], $chi^2 = sum_(i=1)^r sum_(j=1)^c (f_(i j) - e_(i j))^2 / e_(i j)$)

#prop("El valor chi-cuadrado y la independencia", [$chi^2 >= 0$, y $chi^2 = 0$ si y solo si las variables son independientes en la tabla.],
  (
    ([Cada término $(f_(i j) - e_(i j))^2 \/ e_(i j) >= 0$], [Cuadrado sobre una cantidad positiva ($e_(i j) > 0$)]),
    ([Una suma de términos no negativos es 0 $<==>$ todos son 0], [Propiedad de los números reales]),
    ($chi^2 = 0 <==> f_(i j) = e_(i j) = (f_(i dot) f_(dot j)) / n quad forall i, j quad square$, [Definición de independencia]),
  ), cierre: [Cuanto más se alejan las frecuencias observadas de las esperadas bajo independencia, mayor es $chi^2$. Pero $chi^2$ crece con $n$ y con el tamaño de la tabla: para medir la *intensidad* de la asociación se usa un coeficiente acotado.])

#formula([Coeficiente de contingencia de Pearson], caso: [$0 <= C < C_max = sqrt((q - 1) \/ q)$, con $q = min(r, c)$], $C = sqrt(chi^2 / (chi^2 + n))$)

Como $C$ nunca alcanza el valor 1, conviene compararlo con su máximo posible: el cociente $C \/ C_max$ va de 0 a 1.

#ejemplo("Observatorio de empleo")[
#tabla(([Nivel educativo], [Ocupadas], [Desocupadas], [Total]), ([Hasta secundario incompleto], [108], [22], [130]), ([Secundario completo], [135], [15], [150]), ([Superior (completo o incompleto)], [114], [6], [120]), ([Total], [357], [43], [400]),
  titulo: [Distribución de las personas económicamente activas de una muestra del aglomerado Gran Santa Fe según nivel educativo y condición de actividad. Tercer trimestre de 2026], fuente: [Relevamiento del observatorio (datos ficticios).], total: true, columnas: (4.4cm, 2.2cm, 2.2cm, 1.8cm))
*Distribuciones condicionales.* La proporción de desocupados es $22 \/ 130 approx 16,9$ % entre quienes no terminaron el secundario, $15 \/ 150 = 10,0$ % con secundario completo y $6 \/ 120 = 5,0$ % con nivel superior, frente al 10,75 % del total (distribución marginal). Las condicionales son distintas: hay asociación.

*Frecuencias esperadas bajo independencia.* Por ejemplo, $e_(1 2) = 130 dot 43 \/ 400 = 13,98$: si la desocupación no dependiera del nivel educativo, se esperarían unas 14 personas desocupadas entre las 130 que no terminaron el secundario, y se observaron 22.
#tabla(([Nivel educativo], [Esperadas: ocupadas], [Esperadas: desocupadas], [Aporte: ocupadas], [Aporte: desocupadas]), ([Hasta secundario incompleto], [116,03], [13,98], [0,555], [4,608]), ([Secundario completo], [133,88], [16,13], [0,009], [0,078]), ([Superior], [107,10], [12,90], [0,445], [3,691]),
  titulo: [Frecuencias esperadas bajo independencia y aportes al valor chi-cuadrado], fuente: [Elaboración propia a partir de la tabla anterior.], columnas: (4.4cm, 2.3cm, 2.3cm, 2.6cm, 2.6cm))
*Medidas.* $chi^2 approx 9,39$; $C = sqrt(chi^2 \/ (chi^2 + n)) = sqrt("9,39" \/ "409,39") approx 0,151$; con $q = 2$, $C_max = sqrt(1\/2) approx 0,707$ y $C \/ C_max approx 0,21$.

#lectura[La desocupación se asocia con el nivel educativo: es tres veces mayor entre quienes no terminaron el secundario que entre quienes tienen nivel superior. La asociación es débil en intensidad ($C \/ C_max approx 0,21$), lo que es razonable: el nivel educativo es solo uno de los factores que influyen en la desocupación. Que haya asociación no prueba que una variable cause la otra.]]

#subsec[Asociación entre variables ordinales: coeficiente de Spearman]
Cuando las dos variables son al menos ordinales, se puede analizar si los *órdenes* coinciden: si a mayor rango en una variable corresponde mayor rango en la otra.

#formula([Coeficiente de correlación por rangos de Spearman], caso: [con $d_i = "rango"(x_i) - "rango"(y_i)$], $r_s = 1 - (6 sum_(i=1)^n d_i^2) / (n (n^2 - 1))$)<f-spearman>

$r_s$ va de −1 (órdenes exactamente inversos) a 1 (órdenes idénticos); cerca de 0 indica que no hay asociación monótona. La fórmula @f-spearman vale cuando no hay empates.

#ejemplo("Ministerio de economía provincial")[Ranking de ocho departamentos de una provincia (A a H) según el salario medio del empleo registrado y según la tasa de empleo registrado, en 2025 (1 = mayor valor):
#tabla(([Departamento], [A], [B], [C], [D], [E], [F], [G], [H]), ([Rango por salario medio], [3], [2], [5], [4], [6], [1], [7], [8]), ([Rango por tasa de empleo registrado], [3], [1], [6], [2], [4], [5], [8], [7]), ([$d_i$], [0], [1], [−1], [2], [2], [−4], [−1], [1]), ([$d_i^2$], [0], [1], [1], [4], [4], [16], [1], [1]),
  titulo: [Rangos de ocho departamentos según salario medio y tasa de empleo registrado. Año 2025], fuente: [Área de estudios del ministerio (datos ficticios).], columnas: (5.2cm, 1cm, 1cm, 1cm, 1cm, 1cm, 1cm, 1cm, 1cm))
$sum d_i^2 = 28$ y $r_s = 1 - 6 dot 28 \/ (8 dot 63) = 1 - 168 \/ 504 approx 0,67$.

#lectura[Hay una asociación positiva moderada: los departamentos con salarios más altos tienden a tener más empleo registrado. El departamento F es la excepción (primero en salario, quinto en empleo registrado): conviene mirar su estructura productiva antes de generalizar.]]

#argumentar("completar la justificación")[Demuestren que si los dos rankings coinciden exactamente, $r_s = 1$, y que si son exactamente inversos ($"rango"(y_i) = n + 1 - "rango"(x_i)$), $r_s = -1$. Para el segundo caso necesitan $sum_(k=1)^n (2k - n - 1)^2 = n(n^2 - 1) \/ 3$: justifiquen cada paso del cálculo usando $sum k = n(n+1)\/2$ y $sum k^2 = n(n+1)(2n+1)\/6$.]

#sec("1.14", [Del análisis al informe técnico], min: 10)

#pregunta("Consultora")[Quien encarga un estudio no suele leer la base de datos ni las salidas de InfoStat. ¿Qué conviene que tenga un informe técnico para que pueda tomar una decisión con él?]

No hay una única forma de escribir un informe técnico, pero sí algunos criterios que, en general, ayudan a que cumpla su propósito. Se sugiere que:
- parta de una *pregunta económica* clara y defina las variables en tiempo y espacio, con su fuente;
- use tablas y gráficos adecuados a la escala de cada variable, con título, encabezados y ejes en contexto y fuente, de modo que se entiendan por sí mismos;
- elija la medida más representativa y justifique la elección (media o mediana; desvío o rango intercuartílico), y presente cada resultado con su unidad;
- muestre la variabilidad y los valores atípicos, no solo los promedios, y compare montos de distintos períodos a precios constantes;
- distinga *asociación* de *causalidad*: qué permiten afirmar los datos y qué no;
- comunique en un lenguaje claro para un lector no especializado, con un resumen al principio.

#video([Del dato al informe: aspectos básicos para escribir un informe estadístico], "https://studio.youtube.com/video/0HKEM8-b5JQ/edit", dur: 5)[Una estructura posible para un informe estadístico y algunas recomendaciones para cada parte, del título a las conclusiones. Al final, una lista de preguntas para revisar el propio informe.]

#tener[Si usan inteligencia artificial para redactar o calcular, cada número se verifica con el software y la entrega incluye una declaración de uso (qué herramienta, para qué y qué verificaron). La IA puede elegir mal la medida, confundir media con mediana o afirmar más de lo que los datos permiten: la responsabilidad del informe es de ustedes.]

#reforzar(
  libro([Lind, D. A., Marchal, W. G. y Wathen, S. A. (2020). _Estadística aplicada a los negocios y la economía_ (17.ª ed.). McGraw-Hill.],
    ([1], [Qué es la estadística: tipos de variables y niveles de medición.], [1.1 a 1.4]),
    ([2], [Tablas de frecuencias, distribuciones de frecuencias y su representación gráfica.], [1.5 y 1.6]),
    ([3], [Medidas numéricas de tendencia central y de dispersión.], [1.8 y 1.10]),
    ([4], [Cuartiles, diagrama de caja, asimetría y tablas de contingencia.], [1.9, 1.11 y 1.13])),
  )

#ideas-clave(
  [Describir los datos es el primer paso del análisis económico: antes de modelizar, se mira, se ordena y se resume.],
  [Una variable se define en tiempo y espacio; los indicadores económicos se construyen a partir de ellas, y su metodología importa.],
  [La población estadística es un conjunto de medidas; que un lote sea población o muestra depende de la pregunta.],
  [La escala de medición define qué tablas, gráficos y medidas tienen sentido. En un histograma, el área es proporcional a la frecuencia.],
  [Los montos de distintos períodos se comparan a precios constantes: $r = (1 + n) \/ (1 + pi) - 1$.],
  [La media es el punto de equilibrio y minimiza los desvíos cuadráticos; la mediana es robusta. Elegir la medida también es analizar.],
  [La dispersión mide la variabilidad y, en finanzas, el riesgo. Una transformación lineal cambia la media y el desvío de manera previsible.],
  [La asimetría y la curtosis describen la forma; los valores atípicos se investigan, no se descartan.],
  [La curva de Lorenz y el coeficiente de Gini miden la concentración y la desigualdad, y no cambian al cambiar la escala.],
  [Dos atributos están asociados si sus distribuciones condicionales difieren; $chi^2$, $C$ y $r_s$ miden la asociación, no la causalidad.],
  [Las propiedades se demuestran: cada paso se justifica con una definición o una propiedad ya probada.],
)
