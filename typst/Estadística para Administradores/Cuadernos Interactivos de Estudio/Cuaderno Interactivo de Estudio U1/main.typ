#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: cuaderno.with(asignatura: "ea", unidad: 1, titulo: [Estadística descriptiva: mirar los datos para decidir], formulas-con-unidad: true)

Las organizaciones generan datos todo el tiempo: ventas, turnos, legajos, encuestas, pagos digitales. En esta unidad van a aprender a ordenarlos, resumirlos y mostrarlos para convertirlos en información útil. Es el primer paso del pensamiento estadístico: entender la variabilidad antes de decidir.

#resultados(
    [Reconocer preguntas de gestión, en distintos tipos de organizaciones, que puedan responderse mediante la descripción de datos.],
  [Definir variables estadísticas a partir de fuentes primarias y secundarias, identificar su escala de medición y el tipo de datos que generan, y vincularlas con indicadores de gestión.],
  [Distinguir el concepto estadístico de población de su uso cotidiano y reconocer los criterios que hacen representativa una muestra.],
  [Presentar datos en tablas y gráficos adecuados elaborados con software, con título, encabezados contextualizados, rótulos y fuente.],
  [Calcular con software e interpretar medidas de tendencia central, posición y dispersión, justificando cuál describe mejor cada situación.],
  [Interpretar diagramas de caja, detectar valores atípicos y extremos, analizar la simetría de la distribución y comunicar conclusiones para la toma de decisiones.],
  [Diseñar tableros de control (_dashboards_) mediante software e inteligencia artificial y comunicar conclusiones orientadas a la toma de decisiones.],
  [Trabajar en equipo en el análisis de problemas de gestión con datos y autorregular el propio aprendizaje mediante procesos metacognitivos.],
)
#hoja-de-ruta()

#sec(none, [Actividad introductoria], min: 5, video: 5, oculta: true)
#video([Actividad introductoria: Mirar para decidir], "https://youtu.be/uHEkJwdsBMM", dur: [5 min])[Un video para empezar: qué preguntas de la administración se responden con estadística descriptiva, con casos de empresas, del sector público y de organizaciones sociales.]

#tener(titulo: [SOBRE LOS EJEMPLOS])[Los ejemplos de este cuaderno se construyeron con fines didácticos a partir de situaciones habituales en distintas organizaciones. Salvo que la fuente indique un organismo oficial, los datos son ficticios.]

#sec([¿Qué es la estadística y para qué sirve en la gestión?], min: 5)<s-estadistica>

#pregunta("En la gestión")[Una tienda online registra miles de pedidos por mes; un hospital, miles de atenciones en la guardia; un municipio, miles de trámites. ¿Qué tendría que mirar quien administra para decidir mejor?]

#defi("Estadística")[Es una disciplina científica que se ocupa de la obtención, orden y análisis de un conjunto de datos variables, con el fin de obtener explicaciones y estimaciones sobre fenómenos observados bajo situaciones de incertidumbre.]

La estadística suele dividirse en dos grandes ramas:

#defi("Estadística descriptiva e inferencial")[La *estadística descriptiva* es el conjunto de técnicas para organizar, resumir y presentar los datos, con el fin de caracterizarlos de manera informativa.

La *estadística inferencial* es el conjunto de métodos utilizados para conocer alguna característica de una población, basándose en los datos de una muestra.]

Esta unidad trabaja con la estadística descriptiva. Hoy a las organizaciones no les faltan datos: les sobran. Miles de registros, por sí solos, son solo ruido… hasta que alguien los ordena, los resume y los convierte en información para decidir.

#sec([Variable estadística e indicadores], min: 5)<s-variable>

#pregunta("Gestión de personas")[Recursos Humanos quiere conocer mejor al personal. ¿Qué características de cada empleado conviene registrar? ¿Y cómo se convierten en información para la dirección?]

#defi("Variable estadística")[Es la característica que se desea estudiar, *definida en tiempo y espacio*.]

#defi("Unidad experimental")[Es el objeto portador de la variable: la persona, el elemento o el hecho en el que se observa la característica.]

Definir una variable en tiempo y espacio significa precisar _qué_ se observa, _en quiénes_, _dónde_ y _cuándo_. No es lo mismo hablar de «la antigüedad» que de «los años de antigüedad de los empleados de la empresa AHS en 2019».

#tabla(([Organización], [Unidad experimental], [Variable estadística (definida en tiempo y espacio)]), ([Empresa], [Empleado], [Estado civil de los empleados de la empresa AHS en 2019.]),
    ([Hospital público], [Paciente], [Tiempo de espera (en minutos) de los pacientes atendidos en la guardia de un hospital público de Santa Fe en octubre de 2026.]),
    ([Municipio], [Contribuyente], [Cantidad de períodos adeudados de la tasa general de inmuebles por los contribuyentes de un municipio santafesino al 31 de diciembre de 2025.]),
    ([Cooperativa], [Asociado], [Nivel de satisfacción con el servicio de los asociados de una cooperativa de servicios públicos en 2025.]),
    ([Organización social], [Hogar], [Cantidad de integrantes de los hogares que asisten a un comedor comunitario de la ciudad de Santa Fe en septiembre de 2026.]),
    ([Tienda online], [Pedido], [Monto (en miles de \$) de los pedidos recibidos por una tienda online de indumentaria en octubre de 2026.]),
  titulo: [Ejemplos de variables estadísticas en distintas organizaciones], fuente: [Elaboración propia de la cátedra.], alinear: (left, left, left), columnas: (2.6cm, 2.3cm, 1fr))

#subsec[De la variable al indicador]
En la gestión, los datos de una variable rara vez se miran uno por uno. Se los resume en *indicadores*, que permiten seguir una situación a lo largo del tiempo, compararla con una meta o con otras organizaciones.

#defi("Indicador")[Es una medida que resume el comportamiento de una o más variables estadísticas (un porcentaje, un promedio, una tasa, un coeficiente), también definida en tiempo y espacio, y que se utiliza para evaluar, monitorear o comparar una situación.]

#tabla(([Variable estadística], [Indicador construido a partir de ella], [Ejemplo de uso]), ([Tiempo de espera de cada paciente en la guardia (octubre 2026)], [Porcentaje de pacientes atendidos en menos de 30 minutos], [Evaluar la calidad del servicio]),
    ([Nivel de satisfacción de cada asociado de la cooperativa (2025)], [Porcentaje de asociados satisfechos o muy satisfechos], [Comparar sucursales]),
    ([Condición de cada empleado al cierre del año (sigue o dejó la empresa)], [Tasa anual de rotación del personal], [Monitorear la retención]),
    ([Monto de cada pedido de la tienda online (octubre 2026)], [Ticket promedio mensual], [Seguir la evolución de las ventas]),
  titulo: [Relación entre variables estadísticas e indicadores de gestión], 
)

#tener[Si la variable no está bien definida en tiempo y espacio, el indicador tampoco lo estará, por lo que no se podrá interpretar, comparar ni brindar información para la toma de decisiones.]

#sec([Escalas de medición y tipos de datos], min: 5)<s-escalas>

#pregunta("Cooperativa de servicios")[La cooperativa preguntó a sus asociados qué tan satisfechos están con el servicio. ¿Se puede calcular un promedio con las respuestas «satisfecho» o «insatisfecho»?]

Las escalas de medición se presentan en *orden de inclusión*: cada una cumple las propiedades de la anterior y agrega una nueva.

#defi("Escala nominal")[Los valores son etiquetas o nombres de los atributos de la variable. Las categorías son mutuamente excluyentes y exhaustivas.]

El estado civil de los empleados o el rubro de los comercios habilitados en un municipio se miden en escala nominal: cada unidad pertenece a una sola categoría, y las categorías no tienen un orden.

#defi("Escala ordinal")[Cumple la propiedad de la escala nominal y, además, permite establecer un orden o jerarquía entre las categorías.]

El nivel de idioma de los empleados o el nivel de satisfacción de los asociados se miden en escala ordinal: «muy satisfecho» está por encima de «satisfecho», pero no se puede decir cuánto.

#defi("Escala numérica")[Cumple las propiedades de la escala ordinal y, además, la distancia entre valores se expresa en términos de una unidad de medición fija, que tiene un significado.]

Los años de antigüedad, los minutos de espera o el monto de un pedido se miden en escala numérica: la diferencia entre 10 y 15 minutos de espera es la misma que entre 20 y 25.

#tabla(([Tipo de dato], [Escala de medición], [Ejemplo en la gestión]), ([Cualitativo], [Nominal u ordinal], [Área de trabajo; nivel de satisfacción]),
    ([Cuantitativo], [Numérica], [Cantidad de integrantes del hogar; tiempo de espera]),
  titulo: [Tipo de dato según la escala de medición], fuente: [Cátedra de Estadística, FCE-UNL.], alinear: (left, left, left), columnas: (2.8cm, 3.4cm, 1fr))

#tener[La escala de medición define qué se puede hacer con los datos: qué tablas, qué gráficos y qué medidas tienen sentido. Con variables medidas en escala ordinal, como el nivel de satisfacción, no se calcula un promedio, pero sí se puede informar la categoría más frecuente.]

#sec([Población estadística y muestra], min: 5)<s-poblacion>

#pregunta("Hospital público")[Los 320 trabajadores del hospital, ¿son «la población»? ¿O la población son sus antigüedades, sus áreas de trabajo, sus sueldos?]

En el lenguaje cotidiano, y en demografía, _población_ es el conjunto de personas que habitan un territorio: la población de la ciudad de Santa Fe, por ejemplo. En estadística, el término tiene un sentido distinto.

#defi("Población estadística")[Es el conjunto de todas las medidas, repetidas o no, experimentales o ideales, de la característica que se desea investigar, en un proceso de medición sobre todos los elementos que son portadores de dicha característica, mediante una escala predefinida, identificando el tiempo y el espacio con precisión.]

#defi("Muestra")[Es un subconjunto de datos de la población estadística.]

#ejemplo("Hospital público")[En un hospital trabajan 320 personas. Ese conjunto de personas es el conjunto de *unidades experimentales*, no la población estadística. A partir de las mismas 320 personas pueden definirse varias *variables estadísticas* y, por cada una de ellas, *una población estadística diferente*:
- las 320 antigüedades (en años) del personal del hospital en 2026;
- las 320 áreas de trabajo del personal del hospital en 2026;
- los 320 niveles de formación alcanzados por el personal del hospital en 2026.
Si se seleccionan 40 legajos y se registra la antigüedad de esas personas, las 40 antigüedades observadas forman una *muestra*.

#lectura[Para que la muestra sirva para estimar las características de toda la población, tiene que ser *representativa*.]]

#defi("Muestra representativa")[Es aquella que reproduce, de manera aproximada, las características de la población estadística de la que proviene. Para evitar sesgos, los datos deben seleccionarse al azar; además, la cantidad debe ser suficiente, porque muestras distintas de una misma población pueden dar resultados distintos, y esa variabilidad disminuye a medida que aumenta el tamaño de la muestra.]

#tener[En la clase se explora la representatividad con una simulación. El tema se profundiza en el desarrollo de la unidad 6.]

#sec([Presentación de datos: tablas], min: 20, video: 4)<s-tablas>

#pregunta("Sector público")[¿Cómo se distribuye la población activa de Santa Fe según su categoría ocupacional? ¿Qué peso tiene el empleo público?]

Una *tabla de distribución de frecuencias* muestra los valores o categorías de la variable y la cantidad de veces que se observa cada uno. Para que la tabla se entienda por sí sola, es necesario respetar estos criterios:
- *Título arriba*, que comience con «Distribución de…» y diga qué se describe, de quiénes, dónde y cuándo. Por ejemplo: «Distribución de los hogares que asisten a un comedor comunitario de la ciudad de Santa Fe según la cantidad de integrantes. Septiembre de 2026».
- *Encabezados en contexto*: no «frecuencia», sino «Cantidad de personas», «% de hogares», «Cantidad de pedidos».
- *Fuente abajo*, indicando de dónde provienen los datos; y una *observación*, cuando haga falta aclarar algo (una definición, un cambio de criterio, valores perdidos).
- Porcentajes con *un decimal* y fila de *total*.

#defi("Frecuencia absoluta")[Es la cantidad de veces que se observa el valor o la categoría $i$ de la variable. Se simboliza $f_i$.]

#defi("Frecuencia relativa")[Es el cociente $f_i \/ n$ entre la frecuencia absoluta y la cantidad total de datos. Multiplicada por 100 se obtiene la *frecuencia relativa porcentual*.]

#defi("Frecuencia acumulada creciente")[Es la cantidad de datos que tienen un valor *menor que* el de la fila o, según se defina, *menor o igual que* (es decir, «a lo sumo») ese valor. ]

Como hay dos formas de acumular, el encabezado de la columna debe decir cuál se usa: «Cantidad de hogares con menos integrantes», «Cantidad de pymes con a lo sumo esa cantidad». Si se acumula en el otro sentido (cuántos datos tienen un valor *mayor que* el de la fila, o *al menos* ese valor), la frecuencia acumulada es *decreciente*. En cualquier caso, acumular solo tiene sentido cuando las categorías tienen un orden.

#ejemplo("Estadísticas públicas")[
#tabla(([Categoría ocupacional], [Cantidad de personas], [% de personas]), ([Obrero/Empleado del sector público], [177.122], [19,5]),
    ([Obrero/Empleado del sector privado], [437.166], [48,2]),
    ([Patrón], [75.849], [8,4]),
    ([Trabajador por cuenta propia], [182.966], [20,2]),
    ([Trabajador familiar con sueldo], [11.072], [1,2]),
    ([Trabajador familiar sin sueldo], [22.443], [2,5]),
    ([Total], [906.618], [100,0]),
  titulo: [Distribución de la población activa de la provincia de Santa Fe según categoría ocupacional. Año 2001], fuente: [Censo Nacional de Población, Hogares y Viviendas 2001, Instituto Nacional de Estadística y Censos (INDEC).], total: true, columnas: (6.4cm, 2.6cm, 2.4cm))
#lectura[Casi una de cada cinco personas activas de Santa Fe trabajaba en el sector público, y casi la mitad en el sector privado como obrero o empleado.]]

#subsec[Tablas con frecuencias acumuladas]
Cuando la variable tiene como mínimo una escala de medición ordinal, se puede agregar una columna que acumule las cantidades.

#ejemplo("Organización social")[
#tabla(([Cantidad de integrantes del hogar], [Cantidad de hogares], [% de hogares], [Cantidad de hogares con menos integrantes]), ([1], [3], [6,0], [0]), ([2], [8], [16,0], [3]), ([3], [12], [24,0], [11]), ([4], [15], [30,0], [23]),
    ([5], [8], [16,0], [38]), ([6], [3], [6,0], [46]), ([7], [1], [2,0], [49]), ([Total], [50], [100,0], []),
  titulo: [Distribución de los hogares que asisten a un comedor comunitario de la ciudad de Santa Fe según la cantidad de integrantes. Septiembre de 2026], fuente: [Registro de asistencia del comedor comunitario.], total: true, alinear: (center, center, center, center), columnas: (2.6cm, 2.3cm, 2.1cm, 3.6cm))
#lectura[El 76 % de los hogares tiene cuatro integrantes o menos (38 de 50, según la última columna de la fila de 5 integrantes), y casi uno de cada cuatro tiene cinco o más. Esta información ayuda a planificar las raciones y los insumos del comedor.]]

#subsec[Datos agrupados en intervalos de clase]
Cuando una variable cuantitativa toma muchos valores distintos (edades, montos, tiempos), una tabla dato a dato resulta demasiado larga para cumplir su objetivo: brindar información. En ese caso, los valores se agrupan en *intervalos de clase*. Cada intervalo $\[L_i ; L_(i+1))$ incluye su límite inferior y excluye el superior; su *amplitud* es $A_i = L_(i+1) - L_i$, y su punto medio se llama *marca de clase* ($m_i$). Cuando todos los intervalos tienen la misma amplitud, las clases son *homogéneas*.

Si no hay un criterio previo (por ejemplo, franjas de edad fijadas por una norma), una regla empírica para decidir cuántos intervalos usar es la *regla de Sturges*:

#formula([Regla de Sturges], $K = [1 + 3,322 dot log_(10) n]$ )

donde $K$ es la cantidad de intervalos de clase y $n$, la cantidad de datos. Los corchetes simbolizan la parte entera, y la amplitud se elige de modo que los límites sean valores accesibles de leer. La expresión es equivalente a $K = [1 + log_2 n]$: como $3,322 approx 1 \/ log_(10) 2$, por la propiedad de cambio de base $3,322 dot log_(10) n approx log_(10) n \/ log_(10) 2 = log_2 n$, que también puede calcularse como $ln n \/ ln 2$.

#ejemplo("Mutual")[Se registró la edad de los 120 asociados activos de una mutual de la ciudad de Santa Fe al 30 de septiembre de 2026. La menor edad es 30 años y la mayor, 77. Con la regla de Sturges, $K = [1 + 3,322 dot log_(10) 120] = [ 1 + 3,322 dot 2,079]$ , es decir, 8 intervalos. Como los datos van de 30 a 77 años, se toman intervalos de amplitud 6, desde 30 hasta 78: $(78 - 30) \/ 8 = 6$.
#tabla(([Edad (en años cumplidos)], [Cantidad de asociados], [% de asociados], [Cantidad de asociados con edad menor al límite superior]),
  ([\[30 ; 36)], [6], [5,0], [6]),
  ([\[36 ; 42)], [11], [9,2], [17]),
  ([\[42 ; 48)], [18], [15,0], [35]),
  ([\[48 ; 54)], [24], [20,0], [59]),
  ([\[54 ; 60)], [22], [18,3], [81]),
  ([\[60 ; 66)], [17], [14,2], [98]),
  ([\[66 ; 72)], [13], [10,8], [111]),
  ([\[72 ; 78)], [9], [7,5], [120]),
  ([Total], [120], [100,0], []),
  titulo: [Distribución de los asociados activos de una mutual de la ciudad de Santa Fe según edad. 30 de septiembre de 2026], fuente: [Padrón de asociados de la mutual.], total: true, alinear: (center, center, center, center), columnas: (2.7cm, 2.5cm, 2.3cm, 3.4cm))
#lectura[Uno de cada tres asociados activos (39 de 120, es decir, el 32,5 %) tiene 60 años o más, y solo el 14,2 % es menor de 42 años. La mutual puede usar esta información para orientar sus servicios hacia los asociados de mayor edad y diseñar estrategias para incorporar asociados jóvenes.]]

#video([Regla de Sturges], "https://www.youtube.com/watch?v=FoUuLmJL_zY&t=5s", dur: 4.5)[Tratamiento de datos agrupados en intervalos de clase: cuándo agrupar, con criterio previo o con reglas empíricas, y cómo se aplica la regla de Sturges.]

#sec([Presentación de datos: gráficos], min: 30, video: 15)<s-graficos>

#pregunta("Organizaciones sociales")[¿Qué gráfico conviene para mostrar las edades de los asociados de una mutual? ¿Y para comparar la satisfacción de dos sucursales?]

El gráfico adecuado depende del tipo de dato. Como en las tablas, todo gráfico debe entenderse por sí solo:
- *Título*, que comience con «Distribución de…» (o «Evolución de…», cuando se muestran observaciones a lo largo del tiempo) y diga qué, de quiénes, dónde y cuándo.
- *Leyenda en los ejes*: en uno, la variable y su unidad de medida («Edad (en años cumplidos)»); en el otro, el tipo de frecuencia en contexto («Cantidad de asociados», «% de asociados»).
- *Leyenda de las series*, cuando se representa más de un grupo.
- *Fuente* y, cuando haga falta, *observación*.

#tabla(([Tipo de datos], [Gráfico], [Qué representa]), ([Cualitativos], [De sectores (circular)], [El ángulo central (y el área del sector) es proporcional a la frecuencia de cada categoría]),
    ([Cualitativos], [De barras simples, comparadas (agrupadas), segmentadas o bidireccionales], [El área de cada barra es proporcional a la frecuencia; como el ancho es constante, la longitud de la barra, vertical u horizontal, refleja la frecuencia]),
    ([Cuantitativos dato a dato], [De bastones], [La altura es proporcional a la frecuencia de cada dato]),
    ([Cuantitativos agrupados en intervalos de clase], [Histograma y polígono de frecuencias], [El área es proporcional a la cantidad de datos]),
    ([Cuantitativos agrupados en intervalos de clase], [Ojiva], [Frecuencias acumuladas]),
    )
    
#tener[Los gráficos de una distribución de frecuencias pueden construirse con frecuencias absolutas, relativas o relativas porcentuales. Como unas se obtienen de las otras dividiendo por $n$ (y multiplicando por 100), la forma del gráfico es la misma: solo cambia la escala del eje que representa las frecuencias. Para comparar distribuciones de conjuntos de datos con distinta cantidad de observaciones conviene usar frecuencias relativas, porque las absolutas dependen del tamaño de cada conjunto.]

#ejemplo("Cooperativa: sectores y barras simples")[
#figura([Distribución de los asociados de la sucursal Centro de una cooperativa de servicios públicos según nivel de satisfacción con el servicio. Año 2025],
  columnas(
    torta((("Muy insatisfecho", 5), ("Insatisfecho", 15), ("Satisfecho", 50), ("Muy satisfecho", 30))),
    barras(([Muy \ insatisfecho], [Insatisfecho], [Satisfecho], [Muy \ satisfecho]), (5, 15, 50, 30),
      ylab: [% de asociados], max: 60, paso: 10, ancho: 6.4cm, alto: 3.8cm, dec: 1),
    anchos: (1fr, 1fr), alinear: horizon),
  fuente: [Encuesta de satisfacción de la cooperativa, 2025.])
#lectura[Los dos gráficos muestran la misma distribución. En el de sectores, el ángulo de cada porción es proporcional al porcentaje de asociados; en el de barras, la altura. Las barras permiten comparar mejor categorías con porcentajes parecidos y respetan el orden de la variable ordinal: la mitad de los asociados está satisfecha y casi un tercio, muy satisfecha.]]

#ejemplo("Cooperativa: barras comparadas con leyenda")[
#figura([Distribución de los asociados de una cooperativa de servicios públicos según nivel de satisfacción con el servicio, por sucursal. Año 2025],
  barras(("Muy insatisfecho", "Insatisfecho", "Satisfecho", "Muy satisfecho"), (5, 15, 50, 30), (12, 24, 44, 20),
    leyenda: ([Sucursal Centro (80 asociados)], [Sucursal Norte (50 asociados)]), ylab: [% de asociados], xlab: [Nivel de satisfacción con el servicio],
    max: 60, paso: 10, ancho: 12cm, alto: 4.6cm, dec: 1, ancho-barra: 0.95cm),
  fuente: [Encuesta de satisfacción de la cooperativa, 2025.])
#lectura[Como las sucursales tienen distinta cantidad de asociados, se comparan porcentajes y no cantidades. El indicador «% de asociados satisfechos o muy satisfechos» es del 80,0 % en la sucursal Centro y del 64,0 % en la sucursal Norte: la sucursal Norte requiere atención.]]

#ejemplo("Organización social: gráfico de bastones")[
#figura([Distribución de los hogares que asisten a un comedor comunitario de la ciudad de Santa Fe según la cantidad de integrantes. Septiembre de 2026],
  bastones((1, 2, 3, 4, 5, 6, 7), (3, 8, 12, 15, 8, 3, 1), max: 16, paso: 2, ancho: 10cm,
    ylab: [Cantidad de hogares], xlab: [Cantidad de integrantes del hogar]),
  fuente: [Registro de asistencia del comedor comunitario.])
#lectura[Los bastones finos y separados indican que la variable solo toma valores discretos ( en este caso enteros): no hay hogares de 2,5 integrantes. La cantidad de integrantes más frecuente es 4.]]

#ejemplo("Mutual: histograma con corte en el eje de la variable")[
#figura([Distribución de los asociados activos de una mutual de la ciudad de Santa Fe según edad. 30 de septiembre de 2026],
  histograma((30, 36, 42, 48, 54, 60, 66, 72, 78), (6, 11, 18, 24, 22, 17, 13, 9), max: 30, paso: 5,
    ylab: [Cantidad de asociados], xlab: [Edad (en años cumplidos)]),
  fuente: [Padrón de asociados de la mutual.], obs: [El eje horizontal se cortó entre 0 y 30 años, porque no hay asociados menores de 30.])
#lectura[Los rectángulos están unidos porque la edad se agrupó en intervalos de números reales. Como las clases son homogéneas, la altura de cada rectángulo refleja la cantidad de asociados de cada intervalo: la franja de 48 a 54 años es la de mayor frecuencia.]]

#tener[*El eje de las frecuencias nunca se corta*: siempre empieza en cero. Si se corta, la comparación se distorsiona. En cambio, *el eje de la variable cuantitativa sí puede cortarse* cuando los datos están lejos del cero, como en el histograma de las edades.

*Cómo se simboliza.* El corte se marca sobre el eje con *dos trazos oblicuos paralelos* (\/\/), ubicados entre el origen y el primer valor representado. Además, conviene aclararlo en una observación al pie del gráfico.]

#video([Cómo mentir con estadísticas… en Ciencias Económicas], "https://youtu.be/Qr6ID9hgeIw", dur: [2 min])[Cuatro trampas habituales al presentar datos, entre ellas cortar el eje de las frecuencias, y las buenas prácticas para no caer en ellas.]

#tener[Cuando las clases tienen distinta amplitud, el histograma se construye con la *densidad de clase* ($d_i = f_i \/ A_i$, cantidad de datos por unidad de la variable), porque en este gráfico el área, y no la altura, es proporcional a la frecuencia.]

#video([Propiedad de los gráficos de distribución de frecuencia], "https://youtu.be/SU4M15eCkSM", dur: [9 min])[Por qué el área es proporcional a la cantidad de datos en los gráficos de sectores, de barras, en el histograma y en el polígono de frecuencias, con clases homogéneas y heterogéneas.]

#video([Tutorial: tablas y gráficos en InfoStat], "https://youtu.be/HaalGx2kREU", dur: [5 min])[Paso a paso para construir tablas de distribución de frecuencias, gráficos de barras, de sectores e histogramas con el software InfoStat.]

#sec([Montos en el tiempo: moneda corriente y moneda constante], min: 10)<s-moneda>

#pregunta("Mutual")[Una mutual cobró \$ 52,0 millones en cuotas sociales en diciembre de 2024 y \$ 66,6 millones en diciembre de 2025. ¿Sus ingresos crecieron un 28 %? ¿Crecieron igual en todos sus planes?]

Cuando se comparan montos de distintos períodos (ventas, sueldos, ingresos, costos), hay que tener en cuenta que el valor del dinero cambia: con inflación, un mismo peso compra menos cosas a medida que pasa el tiempo. Por eso se distingue entre moneda corriente y moneda constante.

#defi("Moneda corriente")[Un monto está expresado *en moneda corriente* (*a precios corrientes* o en *valores nominales*) cuando está medido en pesos de cada período, tal como se registró.]

#defi("Moneda constante")[Un monto está expresado *en moneda constante* (*a precios constantes* o en *valores reales*) cuando está medido en pesos de un mismo período de referencia, de modo que se elimina el efecto de la variación de los precios respecto a la inflación.]

#defi("Índice de Precios al Consumidor (IPC)")[Es un indicador que mide la variación de los precios de una canasta de bienes y servicios que consumen los hogares, con respecto a un período base, en el que el índice vale 100.]

En la Argentina, el IPC lo publica el Instituto Nacional de Estadística y Censos (INDEC); en la provincia, el Instituto Provincial de Estadística y Censos (IPEC) de Santa Fe, con base 2014 = 100.

Para pasar un monto de moneda corriente a moneda constante se lo *deflacta*, es decir, se lo divide por un índice de precios. El IPC actúa como *deflactor*:

#formula([Monto a precios constantes], $V_i^((j)) = V_i dot "IPC"_(j\/0) / "IPC"_(i\/0)$)<f-deflactar>

donde $V_i$ es el monto del período $i$ (período actual) a precios corrientes, $"IPC"_(i\/0)$ es el índice de ese período y $"IPC"_(j\/0)$ el del período $j$, cuyos pesos se quieren usar para expresar el monto. Ambos índices tienen base en el período $0$, es decir, $"IPC"_(0\/0) = 100$. Así, $V_i^((j))$ es el monto del período $i$ expresado en pesos del período $j$.

Si se toma $j = 0$, la fórmula queda $V_i^((0)) = V_i dot 100 / "IPC"_(i\/0)$ y los montos quedan expresados en pesos del período base. Para comparar dos períodos se usa la variación porcentual:


#formula([Variación porcentual], $"Var" % = (V_i / V_(t_j) - 1) dot 100$)

#ejemplo("Mutual")[La mutual ofrece tres planes de cobertura, que forman una variable ordinal: básico, intermedio y superior. Para saber si las actualizaciones de la cuota acompañaron la inflación, se comparan los ingresos de diciembre de 2024 y de diciembre de 2025 en pesos de un mismo mes.
#tabla(([Plan de cobertura], [Dic. 2024 a precios corrientes (millones de \$)], [Dic. 2024 a precios constantes de dic. 2025 (millones de \$)], [Dic. 2025 (millones de \$)], [Variación a precios constantes (%)]), ([Básico], [18,0], [23,9], [25,8], [+7,7]),
    ([Intermedio], [22,0], [29,3], [28,4], [−3,0]),
    ([Superior], [12,0], [16,0], [12,4], [−22,3]),
    ([Total], [52,0], [69,2], [66,6], [−3,7]),
  titulo: [Ingresos por cuotas sociales de una mutual de la ciudad de Santa Fe según plan de cobertura, a precios corrientes y a precios constantes de diciembre de 2025. Diciembre de 2024 y diciembre de 2025], fuente: [Ingresos: área contable de la mutual (datos ficticios). IPC: Instituto Provincial de Estadística y Censos (IPEC) de Santa Fe, Índice de Precios al Consumidor, nivel general (base 2014 = 100): diciembre de 2024 = 14.839,1; diciembre de 2025 = 19.743,0.], total: true, columnas: (2.3cm, 2.6cm, 3.9cm, 2.6cm, 2.6cm))

#paso([Deflactar])[Se expresan los montos de diciembre de 2024 en pesos de diciembre de 2025 con la fórmula @f-deflactar. El cociente de los índices es $19.743,0 \/ 14.839,1 approx 1,3305$; por ejemplo, para el plan básico:
$ V_"dic 2024"^"dic 2025" = 18,0 dot (19.743,0) / (14.839,1) approx 23,9 "millones." $]

#paso([Comparar])[Con los dos años en pesos de diciembre de 2025:
- plan básico: $(25,8 \/ 23,9 - 1) dot 100 approx +7,7 %$;
- total: $(66,6 \/ 69,2 - 1) dot 100 approx -3,7 %$.
A precios corrientes, en cambio, el total habría crecido un $(66,6 \/ 52,0 - 1) dot 100 approx 28,1 %$, mientras que los precios subieron un $(19.743,0 \/ 14.839,1 - 1) dot 100 approx 33,0 %$.]

#figura([Ingresos por cuotas sociales de una mutual de la ciudad de Santa Fe según plan de cobertura, a precios constantes de diciembre de 2025. Diciembre de 2024 y diciembre de 2025],
  barras(("Básico", "Intermedio", "Superior"), (23.9, 29.3, 16.0), (25.8, 28.4, 12.4),
    leyenda: ([Diciembre de 2024], [Diciembre de 2025]), temporal: true, ylab: [Ingresos (millones de \$ de dic. 2025)], xlab: [Plan de cobertura],
    max: 35, paso: 5, ancho: 11cm, alto: 4.4cm, dec: 1, ancho-barra: 1.1cm),
  fuente: [Área contable de la mutual (datos ficticios), deflactados con el IPC de Santa Fe (IPEC).], obs: [En este gráfico la altura de cada barra representa pesos de ingresos, cada peso asignado a algún plan es la unidad experimental. El orden de los planes lo da la variable (ordinal).])

#figura([Variación de los ingresos por cuotas sociales de una mutual de la ciudad de Santa Fe a precios constantes, según plan de cobertura. Diciembre de 2025 respecto de diciembre de 2024],
  bidireccional(("Básico", "Intermedio", "Superior", "Total"), (7.7, -3.0, -22.3, -3.7), desde: -30, hasta: 10, paso: 5,
    xlab: [Variación de los ingresos a precios constantes (%)]),
  fuente: [Área contable de la mutual (datos ficticios), deflactados con el IPC de Santa Fe (IPEC).], obs: [Gráfico de barras bidireccional: a la derecha del cero, crecimiento real; a la izquierda, caída real.])

#lectura[En pesos de cada mes, los ingresos parecen haber crecido un 28,1 %; pero los precios en Santa Fe subieron un 33,0 %, y a precios constantes los ingresos totales cayeron un 3,7 %. La caída no fue pareja: el plan básico creció un 7,7 % en términos reales, el intermedio cayó un 3,0 % y el superior un 22,3 %. La comisión directiva debería analizar qué pasa con el plan superior (bajas de asociados, pasaje a planes más baratos o cuotas desactualizadas) antes de fijar un nuevo aumento.]]

#tener[El título o el encabezado debe indicar siempre si los montos están *a precios corrientes* o *a precios constantes*, y de qué período. Comparar montos de distintos períodos sin deflactarlos es otra forma de presentar los datos de manera engañosa. ]

#sec([Medidas de tendencia central], min: 15)<s-tendencia>

#pregunta("Gestión de personas")[Un político promete que, si gana, nadie va a cobrar por debajo del sueldo promedio nacional. ¿Es posible cumplir esa promesa?]

#subsec[Antes de calcular: la notación]
Las fórmulas de esta unidad usan una notación que conviene tener clara desde el principio.

#tener(titulo: [NOTACIÓN · SUBÍNDICES Y SUMATORIA], partir: true)[
- $X$ designa la variable, y $x_i$, el valor observado en la unidad experimental $i$. El *subíndice* $i$ es un contador: $x_1$ es el primer dato registrado, $x_2$ el segundo, y así hasta $x_n$, donde $n$ es la cantidad de datos.
- El paréntesis en el subíndice indica *lote ordenado*: $x_((1))$ es el menor valor, $x_((2))$ el segundo menor, …, $x_((n))$ el mayor. Se los llama *estadísticos de orden*.
- La letra griega $sum$ (sigma mayúscula) indica una *sumatoria*. La expresión $sum_(i=1)^n x_i$ se lee «sumatoria de $x_i$, para $i$ desde 1 hasta $n$» y significa $x_1 + x_2 + dots + x_n$.
- En los datos agrupados, $k$ es la cantidad de intervalos, $f_i$ la frecuencia del intervalo $i$, y $m_i$ su marca de clase.]

#ejemplo("Cadena de ferreterías")[Las ventas semanales (en millones de \$) de las cuatro sucursales de una cadena de ferreterías fueron $x_1 = 12$, $x_2 = 8$, $x_3 = 15$ y $x_4 = 10$. Entonces $n = 4$, $sum_(i=1)^4 x_i = 12 + 8 + 15 + 10 = 45$ y $sum_(i=1)^4 x_i^2 = 144 + 64 + 225 + 100 = 533$. Ordenado el lote, $x_((1)) = 8$ y $x_((4)) = 15$. Observen que $sum x_i^2 = 533$ no es lo mismo que $(sum x_i)^2 = 2.025$.]

#defi("Moda (Mo)")[Es el valor de la variable que se presenta con mayor frecuencia.]

Puede haber más de una moda o ser única. Se puede calcular en cualquier escala de medición, y puede no ser representativa del lote.

#defi("Mediana (Me)")[Es el valor de la variable al que le corresponde la posición central cuando el lote está ordenado:
#formula([Posición de la mediana], caso: [datos sin agrupar], $Pos Me = (n + 1) / 2$)]

Si los datos están agrupados en intervalos de clase la fórmula anterior cambia a: $Pos Me = n/ 2$. Si la cantidad de datos $n$ es impar, la posición es un número entero y la mediana es el dato que ocupa esa posición: con $n = 9$, $Me = x_((5))$. Si $n$ es par, la posición cae entre dos datos y la mediana es el promedio de los dos valores centrales: con $n = 10$, $Pos Me = 5,5$ y $Me = (x_((5)) + x_((6))) \/ 2$. La mediana se puede calcular desde la escala ordinal, puede no ser representativa y no se ve afectada por valores extremos.

#defi("Media aritmética")[Es el promedio aritmético del lote de datos: la suma de todos los datos dividida por la cantidad de datos.
#formula([Media aritmética], caso: [datos sin agrupar], $overline(x) = (sum_(i=1)^n x_i) / n$)]

La media requiere escala numérica, es afectada por valores extremos y es el punto de equilibrio del lote.

#ejemplo("Fundación")[Sueldos de bolsillo (en miles de \$) de los nueve integrantes del área administrativa de una fundación en septiembre de 2026, ya ordenados:
#lote(850, 900, 920, 950, 980, 1000, 1050, 3200, 4500)
La media es $overline(x) = 14.350 \/ 9 approx 1.594,4$ miles de pesos. La posición de la mediana es $(9 + 1) \/ 2 = 5$, de modo que $Me = x_((5)) = 980$ miles de pesos.Como no hay datos que se repiten no hay moda.

#lectura[Siete de las nueve personas cobran menos que el promedio: los dos sueldos más altos lo empujan hacia arriba. La mediana describe mejor lo que gana la mayoría del área: la mitad cobra 980 mil pesos o menos. Por eso la promesa del político es imposible: siempre habrá personas por debajo del promedio, salvo que todos cobren lo mismo]]

#subsec[Media y mediana con datos agrupados en intervalos]
Cuando solo se dispone de la tabla agrupada, se supone que todos los datos de un intervalo toman el valor de su marca de clase. El resultado es una *aproximación*.

#formula([Media aritmética], caso: [datos agrupados], $overline(x) approx (sum_(i=1)^k m_i dot f_i) / n$)
#formula([Mediana], caso: [datos agrupados], $Me approx L_i$)<f-mediana-agrupados>

En la fórmula @f-mediana-agrupados, el intervalo $i$ es el que tiene una frecuencia acumulada porcentual de al menos 50%.

#ejemplo("Mutual")[Con la tabla de edades de los 120 asociados (@s-tablas), las marcas de clase son 33, 39, 45, 51, 57, 63, 69 y 75. Entonces:
$ sum_(i=1)^8 m_i f_i = 33 dot 6 + 39 dot 11 + 45 dot 18 + 51 dot 24 + 57 dot 22 + 63 dot 17 + 69 dot 13 + 75 dot 9 = 6.558 $
y $overline(x) approx 6.558 \/ 120 approx 54,7$ años.
Para la mediana, $n \/ 2 = 60$. Hay 59 asociados menores de 54 años y 81 menores de 60, de modo que el dato central está en el intervalo $\[54 ; 60)$. Se toma como mediana su marca de clase: $"Me" approx (54 + 60) \/ 2 = 57$ años.
#lectura[La edad promedio de los asociados es de aproximadamente 54,7 años, y la mitad de ellos tiene 54,3 años o menos. Como la media y la mediana son muy parecidas, la distribución de las edades es aproximadamente simétrica: ambas medidas describen bien la edad típica del padrón.]]

#tener[Elegir qué medida usar también es tomar una decisión. En el comedor comunitario, la moda es 4 integrantes (la cantidad más frecuente) y sirve para planificar; en la cooperativa, con datos ordinales, la moda y la mediana son las medidas posibles.]

#sec([Medidas de posición], min: 10)<s-posicion>

#pregunta("Centro de atención al cliente")[¿Qué duración de llamada no es superada por el 90 % de las llamadas que atiende un operador? ¿Cuántos minutos conviene prever por llamada para organizar los turnos?]

#defi("Medida de posición")[Es aquella que caracteriza al lote de datos en cuanto a la proporción de datos que queda por debajo y por encima de ella. Se ubica en una determinada posición dentro del lote ordenado, independientemente de los valores que este contenga. Son medidas de posición los percentiles, los cuartiles, los deciles y la mediana.]

#defi("Percentiles")[Son 99 valores de la variable que dividen al lote ordenado en 100 partes, cada una con aproximadamente el 1 % de las observaciones. El percentil $P_i$ deja por debajo aproximadamente el $i$ % de los datos y por encima, el $(100 - i)$ %.]

#defi("Cuartiles y deciles")[Los *cuartiles* son tres valores que dividen al lote ordenado en cuatro partes, cada una con aproximadamente el 25 % de las observaciones: $Q_1 = P_(25)$, $Q_2 = Me = P_(50)$ y $Q_3 = P_(75)$. Los *deciles* son nueve valores que lo dividen en diez partes: $D_1 = P_(10)$, $D_2 = P_(20)$, …, $D_9 = P_(90)$.]

#figura(none,
  particion((25, 25, 25, 25), cortes: ($Q_1 = P_(25)$, $Me = P_(50)$, $Q_3 = P_(75)$), extremos: ($x_((1))$, $x_((n))$)),
  epigrafe: [Los cuartiles dividen el lote ordenado, del menor dato $x_((1))$ al mayor $x_((n))$, en cuatro partes con aproximadamente la misma cantidad de datos.])

#formula([Posición de un percentil], caso: [datos sin agrupar], $Pos P_i = ((n + 1) dot i) / 100$)

Cuando la posición no es un número entero, se separa en su parte entera $e$ y su parte decimal $d$, es decir, $"Pos" = e + d$, y el valor se obtiene interpolando entre los dos estadísticos de orden vecinos: se parte de $x_((e))$ y se le suma la fracción $d$ de la distancia hasta $x_((e+1))$. Por ejemplo, si $"Pos" P_(25) = 30,25$, la parte entera es $30$ y la parte decimal es $0,25$, de modo que
$ P_(25) = underbrace(x_((30)), "parte entera") + underbrace("0,25", "parte decimal") dot (x_((31)) - x_((30))) $

#subsec[Cómo se lee la notación]
#tabla(([Resultado informado], [Cómo se interpreta]), ([$P_(80) = 1.450$ (sueldos, en miles de \$, de los empleados de una empresa de transporte en septiembre de 2026)], [Aproximadamente el 80 % de los empleados cobra 1.450 mil pesos o menos, y el 20 % restante cobra más.]),
    ([$D_1 = 2$ (días de demora en la entrega de los envíos de una empresa de logística en octubre de 2026)], [Aproximadamente el 10 % de los envíos se entregó en 2 días o menos; el 90 % demoró más de 2 días.]),
    ([$Q_3 = 38$ (monto, en miles de \$, de las compras con tarjeta en un supermercado el sábado 3 de octubre de 2026)], [Aproximadamente el 75 % de las compras fue de 38 mil pesos o menos; una de cada cuatro superó ese monto.]),
  titulo: [Ejemplos de lectura de medidas de posición en distintas organizaciones], alinear: (left, left), columnas: (4.4cm, 1fr))

#ejemplo("Centro de atención al cliente")[Duración (en minutos) de las 23 llamadas atendidas por un operador del centro de atención al cliente de una empresa de servicios de internet de Santa Fe, el martes 6 de octubre de 2026 entre las 8 y las 12, ya ordenadas:
#lote(2, 3, 3, 4, 4, 5, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 11, 12, 13, 15, 24, 38)

#calculo([Primer cuartil], [$Pos Q_1 = Pos P_(25) = (24 dot 25) \/ 100 = 6$, entonces $Q_1 = x_((6)) = 5$ minutos.],
  interpretacion: [aproximadamente el 25 % de las llamadas duró 5 minutos o menos.])

#calculo([Mediana], [$Pos Me = (24 dot 50) \/ 100 = 12$, entonces $Me = x_((12)) = 7$ minutos.],
  interpretacion: [la mitad de las llamadas duró 7 minutos o menos, y la otra mitad, 7 minutos o más.])

#calculo([Tercer cuartil], [$Pos Q_3 = (24 dot 75) \/ 100 = 18$, entonces $Q_3 = x_((18)) = 11$ minutos.],
  interpretacion: [aproximadamente el 75 % de las llamadas duró 11 minutos o menos; una de cada cuatro superó los 11 minutos.])

#calculo([Percentil 15], [$Pos P_(15) = (24 dot 15) \/ 100 = 3,6$, entonces $P_(15) = x_((3)) + 0,6 dot (x_((4)) - x_((3))) = 3 + 0,6 dot (4 - 3) = 3,6$ minutos.],
  interpretacion: [aproximadamente el 15 % de las llamadas fue muy breve, de 3,6 minutos o menos (consultas simples que podrían resolverse con mensajes automáticos).])

#calculo([Noveno decil], [$Pos D_9 = Pos P_(90) = (24 dot 90) \/ 100 = 21,6$, entonces $P_(90) = x_((21)) + 0,6 dot (x_((22)) - x_((21))) = 15 + 0,6 dot (24 - 15) = 20,4$ minutos.],
  interpretacion: [aproximadamente el 90 % de las llamadas duró 20,4 minutos o menos, y el 10 % restante, más de 20,4 minutos.])

#lectura[Para organizar los turnos, el promedio no alcanza: conviene prever unos 20 minutos para cubrir 9 de cada 10 llamadas, y derivar a un área especializada las que superen ese tiempo.]]

#sec([Medidas de dispersión], min: 10)<s-dispersion>

#pregunta("Cooperativa agrícola")[La cooperativa evalúa en cuál de dos proyectos invertir. Los dos tuvieron la misma ganancia mensual promedio el año pasado. ¿Da lo mismo elegir cualquiera?]

#defi("Rango o recorrido")[Es la distancia entre el mayor y el menor valor registrado de la variable: $x_((n)) - x_((1))$.]

#defi("Varianza")[Es la suma de los cuadrados de los desvíos de cada dato respecto de la media aritmética, $(x_i - overline(x))$, dividida por $n - 1$:
#formula([Varianza], caso: [datos sin agrupar], $s^2 = (sum_(i=1)^n (x_i - overline(x))^2) / (n - 1)$)]

La varianza mide cuánto se alejan, en promedio, los datos de la media. Como se calcula con los desvíos al cuadrado, se expresa en la unidad de la variable al cuadrado.

#defi("Desviación estándar")[Es la raíz cuadrada de la varianza:
#formula([Desviación estándar], $s = sqrt(s^2)$)]

A diferencia de la varianza, la desviación estándar se expresa en la misma unidad que la variable.

#defi("Coeficiente de variación")[Es la desviación estándar expresada como porcentaje de la media aritmética:
#formula([Coeficiente de variación], $"CV" = s / overline(x) dot 100$)]

#ejemplo("Cooperativa agrícola")[
#tabla(([Proyecto], [Ganancia media], [Rango], [Varianza], [Desviación estándar], [Coeficiente de variación]), ([X], [15,0], [8,0], [7,64], [2,76], [18,4 %]),
    ([Y], [15,0], [8,0], [3,73], [1,93], [12,9 %]),
  titulo: [Medidas de resumen de las ganancias mensuales (en millones de \$) de los proyectos X e Y evaluados por una cooperativa agrícola. Año 2025], fuente: [Área de administración de la cooperativa.], columnas: (1.8cm, 2cm, 1.6cm, 1.8cm, 2.2cm, 2.4cm))
#lectura[En ambos proyectos la ganancia media fue de 15 millones y la diferencia entre la mayor y la menor ganancia mensual fue de 8 millones. Sin embargo, la dispersión de las ganancias alrededor del promedio fue de 2,76 millones en el proyecto X y de 1,93 millones en el Y, lo que representa el 18,4 % y el 12,9 % de la media, respectivamente. El proyecto Y tuvo ganancias más estables: si la cooperativa prioriza la previsibilidad, conviene elegirlo.]]

#tener[El rango solo usa dos valores y es muy sensible a un valor alejado. Para comparar la variabilidad de lotes con medias distintas o con distintas unidades (por ejemplo, precios de quesos por kilo y de leches por litro), se usa el coeficiente de variación, que no tiene unidad de medida.]

#sec([Simetría de la distribución y diagrama de caja], min: 10)<s-forma>

#pregunta("Centro de atención al cliente")[Dos llamadas duraron mucho más que el resto. ¿Fue un error de registro, un caso aislado o un problema del proceso de atención?]

#subsec[Simetría de la distribución]
Una distribución es *simétrica* respecto de un valor $c$ cuando los valores que se encuentran a igual distancia de $c$, uno por debajo y otro por encima, tienen la misma frecuencia. Gráficamente, el eje vertical trazado en $c$ divide la representación en dos mitades que son imagen especular una de la otra. En ese caso, la media y la mediana coinciden en $c$ (o toman valores muy próximos, si la simetría es aproximada). En la mutual, por ejemplo, la edad promedio y la mediana son prácticamente iguales: hay tantos asociados unos años por debajo de la edad típica como unos años por encima, y cualquiera de las dos medidas sirve para describir la edad de un asociado típico.

Una distribución es *asimétrica a la derecha* (o de asimetría positiva) cuando las frecuencias se concentran en los valores bajos y la distribución presenta una cola que se extiende hacia los valores altos. Los pocos valores extremos altos desplazan la media hacia arriba, de modo que, en general, $ "Me" < overline(x)$. En la fundación, la mayoría de los empleados cobra sueldos cercanos al mínimo de la escala y unos pocos cargos jerárquicos cobran mucho más: el sueldo promedio resulta mayor que el que percibe la mayoría, y la mediana describe mejor el sueldo de un empleado típico. Con las llamadas ocurre algo similar: casi todas son breves, pero algunas muy largas elevan la duración promedio, que deja de representar a la llamada habitual.

Una distribución es *asimétrica a la izquierda* (o de asimetría negativa) cuando la cola se extiende hacia los valores bajos. En ese caso la media queda por debajo de la mediana y, en general, $overline(x) < "Me" < "Mo"$. Por ejemplo, en un examen sencillo la mayoría de los estudiantes obtiene calificaciones altas y solo unos pocos obtienen notas muy bajas: esas pocas notas bajan el promedio, que subestima el rendimiento de un estudiante típico del curso.

#columnas(
  figura(none, histograma((0, 1, 2, 3, 4, 5, 6, 7), (2, 5, 9, 12, 9, 5, 2), ancho: 4.2cm, alto: 2.4cm, max: 12, paso: 4), epigrafe: [Simétrica]),
  figura(none, histograma((0, 1, 2, 3, 4, 5, 6, 7), (6, 12, 9, 6, 4, 2, 1), ancho: 4.2cm, alto: 2.4cm, max: 12, paso: 4), epigrafe: [Asimétrica a la derecha]),
  figura(none, histograma((0, 1, 2, 3, 4, 5, 6, 7), (1, 2, 4, 6, 9, 12, 6), ancho: 4.2cm, alto: 2.4cm, max: 12, paso: 4), epigrafe: [Asimétrica a la izquierda]),
  anchos: (1fr, 1fr, 1fr))

#subsec[Resumen de cinco números]
#defi("Resumen de cinco números")[Está formado por el mínimo, el primer cuartil, la mediana, el tercer cuartil y el máximo del lote, en orden ascendente: 

$ x_((1)) quad Q_1 quad Me quad Q_3 quad x_((n)) $

Como cada tramo entre valores adyacentes contiene aproximadamente el 25 % de los datos, comparar sus amplitudes permite ver dónde los datos están más dispersos.]

#subsec[Diagrama de caja y valores alejados]
#defi("Diagrama de caja")[Es un gráfico que muestra el 50 % central de los datos en una caja que va de $Q_1$ a $Q_3$, dividida por la mediana. Desde la caja salen dos segmentos, las *colas*, que llegan hasta el menor y el mayor valor del lote que no son atípicos. Los valores atípicos se marcan individualmente.]

#figura(none,
  caja-bigotes(4, 11, 15, 21, 29, atipicos: (37,), extremos: (46,), desde: 0, hasta: 48, rotulos: true, eje: false),
  epigrafe: [Partes de un diagrama de caja. La caja va de $Q_1$ a $Q_3$ y la divide la mediana; cada cola llega hasta el menor o el mayor valor que no es atípico.])

#formula([Rango intercuartílico], $"RIC" = Q_3 - Q_1$)

#defi("Valores alejados y muy alejados")[Un valor es *atípico* si queda fuera del intervalo $\[Q_1 - 1,5 dot "RIC" ; Q_3 + 1,5 dot "RIC"\]$. Se clasifica como:
- *alejado*, si está entre $1,5 dot "RIC"$ y $3 dot "RIC"$ más allá del cuartil correspondiente;
- *muy alejado*, si está a más de $3 dot "RIC"$ del cuartil correspondiente.
En cada caso se indica si está a la izquierda o a la derecha de la distribución, y se usan símbolos distintos para alejados y muy alejados.]

En el diagrama anterior, el círculo vacío marca un valor alejado y la cruz, un valor muy alejado.

#ejemplo("Centro de atención al cliente")[Se retoman las 23 llamadas de la @s-posicion, cuyos cuartiles ya se calcularon. La media es $overline(x) = 214 \/ 23 approx 9,3$ minutos.

#paso([Resumen de cinco números])[
#tabla(([Mínimo], [$Q_1$], [$Me$], [$Q_3$], [Máximo]), ([2], [5], [7], [11], [38]),
  titulo: [Resumen de cinco números de la duración (en minutos) de las llamadas atendidas por un operador del centro de atención al cliente de una empresa de servicios de internet de Santa Fe. 6 de octubre de 2026], fuente: [Registro del sistema de llamadas del centro de atención.], columnas: (2cm, 2cm, 2cm, 2cm, 2cm))]

#paso([Zonas de valores atípicos])[$"RIC" = 11 - 5 = 6$.
- Límite izquierdo: $5 - 1,5 dot 6 = -4$. Ninguna duración es menor: no hay atípicos a la izquierda.
- Zona de valores alejados a la derecha: entre $11 + 1,5 dot 6 = 20$ y $11 + 3 dot 6 = 29$. El valor *24 es alejado a la derecha*.
- Zona de valores muy alejados a la derecha: más de 29. El valor *38 es muy alejado a la derecha*.]

#paso([Colas])[La cola izquierda va de 2 a $Q_1 = 5$; la cola derecha va de $Q_3 = 11$ hasta 15, el mayor valor que no es atípico.]

#figura([Distribución de la duración de las llamadas atendidas por un operador del centro de atención al cliente de una empresa de servicios de internet de Santa Fe. 6 de octubre de 2026],
  caja-bigotes(2, 5, 7, 11, 15, atipicos: (24,), extremos: (38,), desde: 0, hasta: 40, paso: 5,
    xlab: [Duración de la llamada (en minutos)]),
  fuente: [Registro del sistema de llamadas del centro de atención.])

#lectura[La mitad de las llamadas duró entre 5 y 11 minutos. La distribución es asimétrica a la derecha: la media (9,3 minutos) supera a la mediana (7 minutos) y la cola derecha es más larga que la izquierda. Hay dos valores atípicos a la derecha: 24 minutos (alejado) y 38 minutos (muy alejado). Antes de sacar conclusiones, hay que volver a la fuente: si fueron errores de registro, se corrigen; si ocurrieron, se investiga qué tipo de consulta las originó, por ejemplo, para derivar esos casos al área técnica.]]

#tener[Las zonas de valores alejados y muy alejados se calculan para detectar atípicos, pero no se dibujan en el diagrama. El diagrama de caja también permite comparar varios lotes sobre una misma escala, por ejemplo, la duración de las llamadas de distintos operadores o de distintos días.]
#subsec[Qué hacer con los valores alejados]
Detectar un valor alejado no es motivo suficiente para eliminarlo. Un valor atípico es, ante todo, una señal que obliga a volver a la fuente y preguntarse por qué ocurrió. El tratamiento sigue tres pasos.

+ *Verificar.* Revisar si el valor es un error de registro, de carga o de medición (por ejemplo, un 380 en lugar de 38, o una unidad equivocada). Si es un error y puede corregirse con la fuente, se corrige; si no puede corregirse, se descarta.
+ *Analizar.* Si el valor es real, investigar qué lo explica: puede deberse a una situación excepcional (un corte de servicio, un reclamo complejo) o pertenecer a otra población (una llamada de un cliente corporativo en una base de clientes particulares). Muchas veces el valor alejado es el dato más informativo del conjunto.
+ *Decidir y comparar.* Si el valor es real y pertenece a la población estudiada, se conserva. En ese caso conviene describir la distribución con medidas resistentes, como la mediana y el rango intercuartílico, que casi no se ven afectadas por él. Para ver cuánto influye el valor, se pueden calcular las medidas con y sin él y comparar los resultados.
#tener[Si se decide excluir un valor, el informe debe decirlo explícitamente: cuántos valores se excluyeron, cuáles eran, por qué motivo y cómo cambian los resultados al quitarlos (por ejemplo, la media con y sin ese dato). Eliminar datos sin informarlo distorsiona las conclusiones y le quita al lector la posibilidad de evaluarlas.]

#subsec[Cómo se lee la asimetría en el diagrama de caja]
El diagrama de caja divide los datos en cuatro partes con igual cantidad de observaciones (25 % cada una). Por eso, cuando un tramo del diagrama es más largo que otro, no significa que tenga más datos, sino que esos datos están más dispersos. La simetría o asimetría de la distribución se reconoce comparando las longitudes de los tramos a cada lado de la mediana: en una distribución asimétrica, la mediana se acerca al extremo de la caja opuesto a la cola, y el bigote del lado de la cola es más largo. El diagrama no permite, en cambio, apreciar otros rasgos de la forma, como la cantidad de modos: para eso se recurre al histograma.

#figura([Asimetría de la distribución vista en la curva de frecuencias y en el diagrama de caja],
  image("asimetria_caja.svg", width: 100%),
  fuente: [Elaboración propia.])

#lectura[En las llamadas, la mediana está más cerca de $Q_1$ que de $Q_3$ ($7 - 5 = 2$ minutos contra $11 - 7 = 4$ minutos), el bigote derecho es más largo que el izquierdo y los dos valores alejados (24 y 38 minutos) están del lado de las duraciones altas. Los tres rasgos indican lo mismo: la distribución es asimétrica a la derecha. Esto coincide con que la media (9,3 minutos) supera a la mediana (7 minutos). Para describir la duración de una llamada típica, el centro de atención debería informar la mediana, porque la media está sesgada por unas pocas llamadas muy largas.]


#sec([Tableros de control], min: 5)<s-tableros>

#pregunta("Cadena de farmacias")[La dirección de una cadena de farmacias, el gerente de cada sucursal y el responsable de cada turno miran los mismos datos de ventas. ¿Necesitan el mismo tablero?]

#defi("Tablero de control")[Es una presentación sintética, generalmente en una sola pantalla o página, de un conjunto de indicadores, tablas y gráficos seleccionados para seguir la situación de una organización y apoyar una decisión concreta.]

El contenido de un tablero depende de quién decide y con qué frecuencia:

#tabla(([Nivel], [Quién lo usa], [Qué muestra], [Frecuencia]), ([Estratégico], [Dirección, consejo de administración], [Pocos indicadores agregados, su evolución y su comparación con las metas], [Mensual, trimestral o anual]),
    ([Táctico], [Gerencias de área o de sucursal], [Comparaciones entre áreas, sucursales o productos], [Semanal o mensual]),
    ([Operativo], [Responsables de turno, de proceso o de atención], [Seguimiento del día a día y alertas cuando un valor sale de lo esperado], [Diaria o en tiempo real]),
  titulo: [Características de los tableros de control según el nivel de decisión], alinear: (left, left, left, left), columnas: (2.5cm, 3.4cm, 1fr, 2.6cm))

Un buen tablero aplica todo lo trabajado en la unidad:
- cada indicador está definido en tiempo y espacio, y tiene fuente;
- los gráficos son adecuados al tipo de dato, tienen título y leyenda en los ejes, y no cortan el eje de las frecuencias;
- muestra la variabilidad, no solo los promedios (mediana, cuartiles, diagramas de caja);
- los montos de distintos períodos se comparan a precios constantes;
- incluye pocos elementos, elegidos en función de la decisión que se quiere tomar.

#tener[Un tablero elaborado con inteligencia artificial se verifica número por número con el software estadístico antes de usarlo para decidir. La IA calcula rápido, pero puede elegir mal la medida, omitir datos o graficar con distorsiones: la responsabilidad de la decisión sigue siendo de quien administra.]

#reforzar(libro([Lind, D. A., Marchal, W. G. y Wathen, S. A. (2012). _Estadística aplicada a los negocios y la economía_ (15.ª ed.). McGraw-Hill.],
  url: "https://drive.google.com/file/d/1ho2x2seMUO3FODNI3ZNIkrlBiWWVf809/view?usp=sharing",
  ([1], [Qué es la estadística: tipos de variables y niveles de medición.], [@s-variable[] a @s-poblacion[]]),
  ([2], [Descripción de datos: tablas de frecuencias, distribuciones de frecuencias y su representación gráfica.], [@s-tablas[] y @s-graficos[]]),
  ([3], [Descripción de datos: medidas numéricas de tendencia central y de dispersión.], [@s-tendencia[] y @s-dispersion[]]),
  ([4], [Descripción de datos: presentación y análisis; cuartiles, diagrama de caja y asimetría.], [@s-posicion[] y @s-forma[]])))

#ideas-clave(
  [Describir datos es el primer paso para decidir: ordena, resume y muestra la información.],
  [Una variable estadística se define en tiempo y espacio; los indicadores de gestión se construyen a partir de ellas.],
  [La población estadística es un conjunto de medidas, no de personas u objetos: de las mismas unidades elementales pueden surgir varias poblaciones.],
  [La escala de medición (nominal, ordinal o numérica) define qué tablas, gráficos y medidas tienen sentido.],
  [Tablas y gráficos se comunican con título («Distribución de…»), encabezados en contexto, leyenda en los ejes y fuente. El eje de las frecuencias nunca se corta.],
  [Los montos de distintos períodos se comparan a precios constantes, deflactados con el IPC.],
  [El promedio no cuenta toda la historia: elegir la medida adecuada también es decidir.],
  [Los percentiles indican qué proporción de los datos queda por debajo de un valor: sirven para fijar compromisos realistas.],
  [La dispersión mide la variabilidad y, en muchos contextos, el riesgo.],
  [Los valores alejados no se descartan sin más: se vuelve a la fuente y se investigan.],
  [Un tablero se diseña para quien decide, y cada número se verifica.],
)
