#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: consigna.with(asignatura: "ei", numero: 1, titulo: [Un informe técnico con datos económicos],
  ficha: (([Modalidad], [Grupal, 5 integrantes]), ([Unidades], [1 y 2]), ([Producto], [Informe + base + video]), ([Entrega], [Tarea del aula virtual])))

= La situación

Ustedes son un equipo de cinco economistas que trabaja en el área de estudios de un organismo. Les piden un *informe técnico* sobre un tema económico a partir de una base de datos: describir cómo se comportan las variables, qué tan concentrada está la variable monetaria, cómo cambió en términos reales entre los dos años observados y qué atributos aparecen asociados. Quien lo lea tiene que poder saber en qué evidencia se apoya cada conclusión y cuáles son sus límites.

El equipo elige *una* de las dos bases disponibles en el aula virtual. Cada base viene con una ficha que presenta la fuente, la población y la descripción de las variables.

#tabla(([Base], [Tema], [Base de datos y ficha]), alinear: (left, left, center), ancho: 100%, columnas: (auto, 1fr, auto), filetes: false, cebra: true,
  ([*A*], [_[A completar por la cátedra]_], [
    // ▼▼▼ ENLACE 1: "Base A" — reemplazar la dirección ▼▼▼
    #link("https://ejemplo.com/base-a")[Descargar]
    // ▲▲▲ FIN ENLACE 1 ▲▲▲
  ]),
  ([*B*], [_[A completar por la cátedra]_], [
    // ▼▼▼ ENLACE 2: "Base B" — reemplazar la dirección ▼▼▼
    #link("https://ejemplo.com/base-b")[Descargar]
    // ▲▲▲ FIN ENLACE 2 ▲▲▲
  ]),
)

Las dos bases tienen la misma estructura:

- una hoja de *corte transversal* con las mismas variables observadas en *dos años*; al menos una variable está expresada en *pesos corrientes*;
- una hoja con el *Índice de Precios al Consumidor* (IPC) del INDEC para esos años.

= Qué tienen que hacer

Las etapas siguen un orden de trabajo, pero el producto final es uno solo: el informe técnico, acompañado de la base de datos que construyeron y de un video en el que el equipo lo expone. Cada etapa indica con el semáforo cuánto pueden usar la inteligencia artificial.

== Etapa 1 · Entender los datos y plantear la temática #h(1fr) #semaforo("ambar")

+ Lean la ficha y describan la base: unidad de observación, población o muestra, fuente, variables y escala de medición de cada una.
+ Seleccionen *cuatro variables*: dos cuantitativas (una de ellas, la variable monetaria en pesos corrientes) y dos cualitativas. Al menos una de las cualitativas tiene que ser ordinal.
+ Planteen en un párrafo la *temática* que van a analizar con esas variables y formulen entre *tres y cinco preguntas* que el informe va a responder.
+ Construyan la base del equipo en un archivo Excel con dos hojas:
  - *Hoja 1:* el párrafo de la temática, la definición de cada variable (con su unidad de medida) y su codificación, cuando corresponda.
  - *Hoja 2:* los datos de las cuatro variables para los dos años, con una primera columna para el código de cada unidad de observación y una columna que indique el año.

== Etapa 2 · Análisis descriptivo y asociación entre atributos #h(1fr) #semaforo("verde-claro")

+ Construyan las tablas de distribución de frecuencias, los gráficos y las medidas descriptivas adecuadas a la escala de cada variable, para cada año.
+ Analicen la asociación entre dos variables.

#v(2pt)
#tener(titulo: [Requisitos mínimos del análisis], color: "primario", borde: 3pt)[
  - Dos variables cuantitativas y dos cualitativas, descriptas en los dos años.
  - Un análisis de asociación.
  - La concentración de la variable monetaria (curva de Lorenz y coeficiente de Gini).
]

== Etapa 3 · Números índice #h(1fr) #semaforo("verde-claro")

+ *Concentración.* Construyan la curva de Lorenz y calculen el coeficiente de Gini de la variable monetaria en cada año. Interpreten qué cambió en la distribución.
+ *Cambio de base.* Expresen el IPC con base en el primer año observado (primer año $= 100$).
+ *El IPC como deflactor.* Expresen la variable monetaria en pesos constantes del primer año. Calculen la variación real de la media y de la mediana entre los dos años, compárenla con la variación nominal y expliquen la diferencia.
+ *El IPC para actualizar.* Elijan un valor de referencia del primer año que tenga sentido para su temática (por ejemplo, un umbral, un monto mínimo o el primer cuartil) y actualícenlo a pesos del segundo año con el IPC. Calculen qué porcentaje de las unidades queda por debajo de ese valor en cada año e interpreten el cambio.
+ *Un índice de precios o de cantidades.* Con la hoja de precios y cantidades de la base, construyan un índice compuesto de precios *o* de cantidades para comparar los dos años, con las fórmulas de Laspeyres y de Paasche. Interpreten cada resultado, expliquen por qué difieren y, si es un índice de precios, compárenlo con la variación del IPC.



== Etapa 4 · El informe técnico #h(1fr) #semaforo("ambar")

+ Redacten el informe con esta estructura: *carátula*; *resumen* (no más de 150 palabras); *introducción* (temática y preguntas); *datos y metodología* (fuente, variables, procedimientos, software y declaración de uso de la IA); *resultados*; *conclusiones* (respuesta a cada pregunta y sus límites); *referencias*.
+ Cada tabla y cada gráfico lleva número, título, fuente y unidad de medida, y se comenta en el texto. No incluyan tablas o gráficos que no se usen para responder las preguntas.
+ Escriban para un lector técnico que no conoce la base: con precisión estadística y sin pasos de cálculo innecesarios en el cuerpo del informe.

== Etapa 5 · El video #h(1fr) #semaforo("ambar-claro")

+ Graben un video de *5 minutos como máximo* en el que expongan el informe ante las autoridades del organismo: la temática y las preguntas, los resultados principales (concentración, variación real y asociación) y las conclusiones con sus límites.
+ Hablan los cinco integrantes y *se les ve la cara*. Pueden apoyarse en las tablas y los gráficos del informe o en una presentación breve.
+ Usen un lenguaje claro para quien no es especialista, sin perder precisión estadística. La IA puede ayudar a ordenar el guion, pero la voz y la explicación son del equipo.

#v(4pt)
#tener(titulo: [Semáforo de uso de la IA], color: "acento", borde: 3pt)[
  #set text(10pt)
  #semaforo("rojo") sin IA · #semaforo("ambar-claro") · #semaforo("ambar") · #semaforo("verde-claro") · #semaforo("verde") IA como copiloto.
  #v(2pt)
  En todos los casos el uso se *declara* en la sección de metodología, los resultados numéricos se *verifican con InfoStat o Excel* y la interpretación y las conclusiones son del equipo.
]

= Lo que acompaña al informe

Al final del informe, en un anexo que no cuenta para el límite de páginas, incluyan:

+ *Declaración de uso de la IA:* la herramienta, el propósito, en qué etapa se usó, los prompts principales, qué aceptaron, qué corrigieron y por qué.
+ *Verificación:* al menos tres resultados de distintos análisis recalculados con InfoStat o Excel, con la salida del software. Si encuentran diferencias, expliquen a qué se deben.
+ *Organización del trabajo:* qué hizo cada integrante, cómo se repartieron las tareas y cómo resolvieron los desacuerdos.
+ *Una decisión estadística discutida:* un momento en que el equipo tuvo que elegir entre dos caminos (una medida, un gráfico, qué hacer con un atípico, qué año tomar como base) y por qué eligió uno.

= Cómo y qué se entrega

#tener(titulo: [Entrega en la tarea del aula virtual], color: "primario", borde: 3pt)[
  - Entrega *un integrante por grupo*, en nombre de todos. El grupo tiene que estar registrado previamente en el aula virtual.
  - Se suben dos archivos, nombrados *AATD1_G\@* (reemplazar \@ por el nombre del grupo):
    - la *base de datos del equipo* en Excel (Etapa 1);
    - el *informe técnico en PDF*: máximo *7 páginas* sin contar el anexo (incluye carátula, tablas y gráficos), letra de 11 puntos y normas *APA 7.ª edición*. El *enlace al video* va en la carátula, visible y con permiso de acceso para la cátedra.
  
  - Si la actividad no se aprueba, el grupo tiene *una única re-entrega*, con la devolución de la cátedra como guía. 
]

= Cómo se evalúa

La AATD 1 se evalúa con una rúbrica que está disponible en el aula virtual desde el inicio de la actividad. Sus criterios son:

#tabla(([], [Criterio]), alinear: (left, left), ancho: 100%, columnas: (auto, 1fr), filetes: false, cebra: true,
  ([*1*], [Planteo de la temática, pertinencia de las preguntas y construcción de la base.]),
  ([*2*], [Corrección en la elección y el cálculo de tablas, gráficos, medidas descriptivas y asociación entre atributos.]),
  ([*3*], [Corrección en el análisis de la concentración y en el uso de números índice.]),
  ([*4*], [Interpretación en contexto y reconocimiento de los límites de cada resultado.]),
  ([*5*], [Justificación formal.]),
  ([*6*], [Estructura y comunicación del informe técnico, según normas APA.]),
  ([*7*], [Uso crítico de la IA.]),
  ([*8*], [Verificación con InfoStat o Excel.]),
  ([*9*], [Comunicación oral en el video.]),
  ([*10*], [Trabajo en equipo y reflexión sobre el propio proceso.]),
)

#v(6pt)
#tener(titulo: [Para tener en cuenta], color: "acento", borde: 3pt)[
  #set text(10pt)
  Un informe técnico dice qué se midió, cómo y con qué unidad, para que otra persona pueda llegar a los mismos números.
]