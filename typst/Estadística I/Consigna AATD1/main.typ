#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: consigna.with(asignatura: "ei", numero: 1, titulo: [Un informe técnico con datos económicos],
  ficha: (([Modalidad], [Grupal, 5 integrantes]), ([Unidades], [1 y 2]), ([Producto], [Informe + base + video de 15 min]), ([Entrega], [Tarea del aula virtual])))

= La situación

En las clases de las Unidades 1 y 2 trabajamos con el *Panel Bursátil Litoral*: 50 empresas observadas durante siete ejercicios (2019 a 2025), con el IPC del INDEC y los precios y las cantidades de los productos de una aceitera. Con esa base describimos variables, comparamos grupos, pasamos de pesos corrientes a pesos constantes y construimos números índice.

En esta actividad ustedes hacen ese mismo recorrido, pero con *otra base y otro problema económico*. Son un equipo de cinco economistas del área de estudios de un observatorio y les piden un *informe técnico* que responda preguntas sobre ese problema con la evidencia de la base: cómo se comportan las variables, qué grupos se diferencian, qué atributos aparecen asociados y qué pasó en términos reales en un período de inflación muy alta.

El equipo elige *una* de las dos bases disponibles en el aula virtual.

#tabla(([Base], [Tema], [Base de datos]), alinear: (left, left, center), ancho: 100%, columnas: (auto, 1fr, auto), filetes: false, cebra: true,
  ([*A*], [*Observatorio Pyme Industrial del Litoral.* 60 pymes industriales santafesinas (rama, región, tamaño, si exportan, ocupados, mercados de destino, ventas, uso de la capacidad, margen y expectativas) y los precios y las cantidades de cuatro productos de una usina láctea.], [
    // ▼▼▼ ENLACE 1: "Base A" — reemplazar la dirección ▼▼▼
    #link("https://docs.google.com/spreadsheets/d/1r7a78GElK5zpXsppuwrqMSFyKx4OegBAS6QKpqR_y9g/edit?usp=sharing")[Descargar]
    // ▲▲▲ FIN ENLACE 1 ▲▲▲
  ]),
  ([*B*], [*Observatorio de Finanzas Locales.* 56 municipios y comunas (tipo, región, tamaño, agentes, obras, recaudación propia, coparticipación, gasto en personal, cobrabilidad y resultado fiscal) y los precios y las cantidades de cuatro insumos que compra un municipio.], [
    // ▼▼▼ ENLACE 2: "Base B" — reemplazar la dirección ▼▼▼
    #link("https://docs.google.com/spreadsheets/d/1XqqdRhWZ4bp9BailFDkfz3pVCKCea5iGvU_b3BMfEVI/edit?usp=sharing")[Descargar]
    // ▲▲▲ FIN ENLACE 2 ▲▲▲
  ]),
)

Las dos bases tienen la misma estructura que el Panel Bursátil Litoral:

- *Descripción:* el contexto, la unidad de observación, el período, la fuente y el diccionario de variables con sus códigos;
- *Datos:* cada unidad observada en los *siete ejercicios* de 2019 a 2025, con variables cualitativas (nominales y ordinales), cuantitativas discretas y continuas, y al menos una variable en *pesos corrientes*;
- *Macro:* el IPC del INDEC (diciembre, base diciembre 2016 $= 100$, y promedio anual, base 2019 $= 100$);
- *Productos:* los precios y las cantidades de cuatro bienes de una unidad de la base, en los siete años.

= Qué tienen que hacer

Las etapas siguen un orden de trabajo, pero el producto final es uno solo: el informe técnico, acompañado de la base que construyeron y de un video en el que el equipo lo expone.

Al lado del título de cada etapa, un semáforo indica cuánto pueden usar la inteligencia artificial. Este es el significado de cada color:

#tener(titulo: [Semáforo de uso de la IA], color: "acento")[
  #tabla-ia()

  En todos los casos el uso se *declara* en el informe, los resultados numéricos se *verifican con InfoStat o Excel* y la interpretación y las conclusiones son del equipo.
]

#etapa([Etapa 1 · Entender los datos y plantear la temática], ia: "ambar")

+ Lean la hoja Descripción y describan la base: unidad de observación, población, período, fuente, y la escala de medición de cada variable. Distingan qué análisis son de *corte transversal* (un año) y cuáles son *longitudinales* (los siete años).
+ Planteen en un párrafo la *temática* que van a analizar y formulen entre *tres y cinco preguntas* que el informe va a responder. Al menos una pregunta tiene que comparar grupos y al menos una tiene que referirse a la evolución en términos reales.
+ Construyan la base del equipo en un archivo Excel con una hoja con la temática, las preguntas y las variables elegidas (definición, unidad y códigos), y las hojas de cálculo que usen en las Etapas 2 y 3.

#etapa([Etapa 2 · Describir y comparar (Unidad 1)], ia: "verde-claro")

Tomen como año de análisis el último ejercicio (2025), salvo donde se pide otra cosa.

+ *Atributos.* Para una variable nominal y una ordinal, construyan la tabla de frecuencias y el gráfico adecuado (sectores o barras), e interpreten.
+ *Asociación entre atributos.* Con dos variables cualitativas, construyan una tabla de doble entrada con los porcentajes condicionales y un gráfico de barras comparadas. Interpreten si hay indicios de asociación.
+ *Variable discreta.* Construyan la distribución de frecuencias y el gráfico de bastones de una variable discreta. Calculen e interpreten las medidas de posición.
+ *Variable continua.* Para la variable en pesos corrientes (u otra continua), agrupen en intervalos, construyan el histograma con la densidad de frecuencia y calculen media, mediana y moda. Expliquen qué dice la comparación de las tres sobre la forma de la distribución.
+ *Comparar grupos.* Calculen la media, el desvío y el coeficiente de variación de una variable cuantitativa para cada categoría de un atributo y comparen la variabilidad relativa entre grupos.
+ *Forma y atípicos.* Construyan el diagrama de caja de la variable monetaria, identifiquen los valores atípicos, investiguen a qué unidades corresponden y decidan cómo tratarlos.
+ *Variación real.* Calculen la variación nominal de la variable monetaria entre 2024 y 2025 para el total o para una unidad, y la variación real con la inflación del período: $r = (1 + n) / (1 + pi) - 1$.

#etapa([Etapa 3 · Medir cambios con números índice (Unidad 2)], ia: "verde-claro")

+ *Índices simples.* Para una unidad de la base, calculen los índices de la variable monetaria con base 2019 y con base en el año anterior. Interpreten y, con un *cambio de base*, pasen a base 2022.
+ *Índices compuestos.* Con la hoja Productos, calculen los índices de precios y de cantidades de *Laspeyres*, *Paasche* y *Fisher* (base 2019). Expliquen por qué difieren Laspeyres y Paasche y qué sustitución entre bienes lo explica.
+ *Descomposición del valor.* Calculen el índice de valor y verifiquen que se descompone en un índice de precios por un índice de cantidades.
+ *El IPC.* Cambien la base del IPC de diciembre a diciembre 2019 $= 100$ y calculen la inflación acumulada del período. Comparen los precios de la hoja Productos con el IPC: ¿subieron más o menos que el nivel general?
+ *Deflactar.* Expresen la variable monetaria en pesos constantes de 2019 (con el IPC promedio anual) por categoría de un atributo y analicen la evolución real de cada grupo. Calculen un indicador por unidad (por ejemplo, ventas reales por ocupado o recaudación real por agente) y comenten su evolución.
+ *Actualizar.* Elijan un monto de referencia de 2019 que tenga sentido para su temática (un umbral, un mínimo, el primer cuartil) y actualícenlo a pesos de 2025. Calculen qué porcentaje de las unidades queda por debajo de ese valor en cada año e interpreten.

#tener(titulo: [Requisitos mínimos del análisis (Etapas 2 y 3)], color: "primario")[
  - Una variable nominal, una ordinal, una discreta y una continua, cada una con su tabla, gráfico y medidas.
  - Una comparación entre grupos (coeficiente de variación) y un análisis de asociación entre atributos.
  - La variable monetaria en pesos constantes, con su variación real.
  - Laspeyres, Paasche y Fisher de precios y de cantidades, con la descomposición del valor.
  - El IPC con cambio de base y la inflación acumulada.
]

No hace falta poner todo en el informe: el informe usa los resultados que responden las preguntas; el resto queda en la base del equipo.

#etapa([Etapa 4 · El informe técnico], ia: "ambar")

+ Redacten el informe con esta estructura: *carátula*; *resumen* (no más de 150 palabras); *introducción* (temática y preguntas); *datos y metodología* (fuente, variables, procedimientos, software y declaración de uso de la IA); *resultados*; *conclusiones* (respuesta a cada pregunta y sus límites); *referencias*.
+ Cada tabla y cada gráfico lleva número, título, fuente y unidad de medida, y se comenta en el texto. Toda cifra monetaria indica si está en pesos corrientes o constantes, y de qué año.
+ Escriban para un lector técnico que no conoce la base: con precisión estadística y sin pasos de cálculo innecesarios en el cuerpo del informe.

#etapa([Etapa 5 · El video], ia: "ambar-claro")

+ Graben un video de *15 minutos como máximo* en el que expongan el informe ante las autoridades del observatorio: la temática y las preguntas, los resultados principales (comparación entre grupos, asociación, evolución real e índices) y las conclusiones con sus límites.
+ Hablan los cinco integrantes y *se les ve la cara*. Pueden apoyarse en las tablas y los gráficos del informe o en una presentación breve.
+ Usen un lenguaje claro para quien no es especialista, sin perder precisión estadística. La IA puede ayudar a ordenar el guion, pero la voz y la explicación son del equipo.


= Lo que acompaña al informe

Al final del informe, en un anexo que no cuenta para el límite de páginas, incluyan:

+ *Declaración de uso de la IA.* Para cada etapa en la que usaron IA: qué herramienta, los prompts principales, qué resultados aceptaron, cuáles corrigieron y por qué. El uso tiene que respetar el color del semáforo de esa etapa.
+ *Verificación:* al menos tres resultados de distintos análisis recalculados con InfoStat o Excel, con la salida del software. Si encuentran diferencias, expliquen a qué se deben.
+ *Organización del trabajo:* qué hizo cada integrante, cómo se repartieron las tareas y cómo resolvieron los desacuerdos.
+ *Una decisión estadística discutida:* un momento en que el equipo tuvo que elegir entre dos caminos (una medida, un gráfico, qué hacer con un atípico, qué IPC usar para deflactar) y por qué eligió uno.

= Cómo y qué se entrega

#tener(titulo: [Entrega en la tarea del aula virtual], color: "primario")[
  - Entrega *un integrante por grupo*, en nombre de todos. El grupo tiene que estar registrado previamente en el aula virtual.
  - Se suben dos archivos, nombrados *AATD1_G\@* (reemplazar \@ por el nombre del grupo):
    - la *base de datos del equipo* en Excel (Etapa 1);
    - el *informe técnico en PDF*: máximo *7 páginas* sin contar el anexo (incluye carátula, tablas y gráficos), letra de 11 puntos y normas *APA 7.ª edición*. El *enlace al video* (15 minutos como máximo) va en la carátula, visible y con permiso de acceso para la cátedra.
  
  - Si la actividad no se aprueba, el grupo tiene *una única re-entrega*, con la devolución de la cátedra como guía. 
]

= Cómo se evalúa

La AATD 1 se evalúa con una rúbrica que está disponible en el aula virtual desde el inicio de la actividad. Sus criterios son:

#tabla(([], [Criterio]), alinear: (left, left), ancho: 100%, columnas: (auto, 1fr), filetes: false, cebra: true,
  ([*1*], [Planteo de la temática, pertinencia de las preguntas y construcción de la base.]),
  ([*2*], [Corrección en la elección y el cálculo de tablas, gráficos y medidas descriptivas, en la comparación entre grupos y en la asociación entre atributos.]),
  ([*3*], [Corrección en el uso de números índice: índices simples y compuestos, descomposición del valor, cambio de base, deflactación y actualización.]),
  ([*4*], [Interpretación en contexto y reconocimiento de los límites de cada resultado.]),
  ([*5*], [Justificación formal.]),
  ([*6*], [Estructura y comunicación del informe técnico, según normas APA.]),
  ([*7*], [Uso crítico de la IA.]),
  ([*8*], [Verificación con InfoStat o Excel.]),
  ([*9*], [Comunicación oral en el video.]),
  ([*10*], [Trabajo en equipo y reflexión sobre el propio proceso.]),
)

#tener(titulo: [Para tener en cuenta], color: "acento")[
  Un informe técnico dice qué se midió, cómo y con qué unidad, para que otra persona pueda llegar a los mismos números.
]