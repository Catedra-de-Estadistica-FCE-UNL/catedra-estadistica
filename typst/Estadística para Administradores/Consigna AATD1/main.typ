#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: consigna.with(asignatura: "ea", numero: 1, titulo: [Un tablero estadístico para decidir el 2027],
  ficha: (([Modalidad], [Grupal, 5 integrantes]), ([Unidades], [1, 2 y 3]), ([Producto], [Informe en PDF con enlaces al tablero y al video]), ([Entrega], [Tarea del aula virtual])))
 
= La situación
 
Ustedes son un equipo de cinco administradores que acaba de incorporarse a una organización. La dirección tiene que tomar una decisión para 2027 y les pide algo concreto: *un tablero estadístico que le permita mirar los datos, entenderlos y decidir*. No quiere un informe largo; quiere ver lo importante en una pantalla y saber en qué evidencia se apoya cada conclusión y cuáles son sus límites.
 
El equipo elige *una* de las tres organizaciones disponibles. Cada base de datos viene con una ficha que presenta la organización, la decisión que la dirección tiene que tomar y la descripción de las variables.
 
#tabla(([Base], [Organización], [Base de datos y ficha]), alinear: (left, left, left), ancho: 100%, columnas: (auto, 1fr, auto), filetes: false, cebra: true,
  // ▼▼▼ ENLACE 1: "Base A · Hospital" — reemplazar la dirección entre comillas ▼▼▼
  ([*A*], [Hospital], [#link("https://docs.google.com/spreadsheets/d/1-DnddvxUARvv-fdZdDNE7EJMircaswQEPGZxxLsBTn0/edit?usp=sharing")[Descargar]]),
  // ▲▲▲ FIN ENLACE 1 ▲▲▲
  // ▼▼▼ ENLACE 2: "Base B · Club de fútbol" — reemplazar la dirección entre comillas ▼▼▼
  ([*B*], [Club de fútbol], [#link("https://docs.google.com/spreadsheets/d/1BPf-YkBPJSa2OrCHi7pl51nqagkGXzOTVCqXT2FYJzc/edit?usp=sharing")[Descargar]]),
  // ▲▲▲ FIN ENLACE 2 ▲▲▲
  // ▼▼▼ ENLACE 3: "Base C · Comuna" — reemplazar la dirección entre comillas ▼▼▼
  ([*C*], [Comuna], [#link("https://docs.google.com/spreadsheets/d/1_KLCP-zaxxED0d-NemjZaE0NqESX38vQXn3ZWWNjE6U/edit?usp=sharing")[Descargar]]),
  // ▲▲▲ FIN ENLACE 3 ▲▲▲
)
 
Las tres bases tienen la misma estructura:
 
- una hoja de *corte transversal* (cada fila es una unidad observada en un mismo momento);
- una hoja de *series de tiempo* con una serie *anual* y otra de *períodos menores al año*.
 
= Qué tienen que hacer
 
Las etapas siguen un orden de trabajo, pero el producto final es uno solo: un *informe en PDF* que contiene el enlace al tablero y el enlace al video en el que el equipo lo presenta en una reunión de trabajo.
 
Al lado del título de cada etapa, un semáforo indica cuánto pueden usar la inteligencia artificial. Este es el significado de cada color:
 
#tener(titulo: [Semáforo de uso de la IA], color: "acento")[
  #tabla-ia()
 
  En todos los casos el uso se *declara* en el informe, los resultados numéricos se *verifican con InfoStat o Excel* y la interpretación y las conclusiones son del equipo.
]
 
#etapa([Etapa 1 · Entender los datos y formular las preguntas], ia: "ambar")
 
+ Lean la ficha de la organización y describan la base: unidad elemental, población o muestra, variables y escalas de medición.
+ Formulen entre *tres y cinco preguntas* que la dirección necesita responder para tomar la decisión. Cada pregunta tiene que poder contestarse con el análisis estadístico de las variables de la base.
 
#etapa([Etapa 2 · Análisis estadístico], ia: "verde-claro")
 
#tener(titulo: [Requisitos mínimos del análisis], color: "primario")[
  El análisis tiene que incluir, como mínimo:
  - *dos variables con datos cuantitativos* y *dos variables con datos cualitativos* de la hoja transversal;
  - un *análisis de asociación*;
  - un *análisis de regresión*;
  - un *análisis de series de tiempo*.
]
 
*Síntesis descriptiva*
 
+ Seleccionen los indicadores y gráficos adecuados que responden a sus preguntas.
+ Identifiquen valores atípicos cuando corresponda y decidan qué hacer con ellos. Justifiquen la decisión.
 
*Asociación*
 
3. Elijan dos variables cuya relación sea relevante para la decisión. Midan y valoren la intensidad de la asociación con una medida apropiada.
+ Interpreten el resultado en el contexto de la organización.
 
*Regresión entre variables*
 
5. Elijan dos variables cuya relación sea relevante para la decisión. Justifiquen cuál es la variable explicativa y cuál la explicada.
+ Ajusten la recta de mínimos cuadrados e interpreten los resultados que arroja.
 
*Series de tiempo*
 
7. *Serie anual.* Describan la tendencia. Si la serie está expresada en pesos corrientes, defláctenla con el IPC que trae la base antes de analizarla.
+ *Serie de períodos menores al año.* Calculen el índice estacional por el método de la razón a la media móvil, la tendencia neta sobre la serie desestacionalizada y el pronóstico para 2027.
 
#etapa([Etapa 3 · El tablero], ia: "verde")
 
+ Diseñen un tablero de una sola pantalla con la herramienta que elijan (planilla de cálculo, Looker Studio, Power BI, Canva, una página generada con IA u otra).
+ Organícenlo según los *niveles de decisión*, a partir de las respuestas a las preguntas planteadas.
+ Cada gráfico lleva título, fuente y unidad de medida. Incorporen *filtros* (por categoría, por período u otros) que permitan a quien mira el tablero profundizar en los datos y obtener más información.
+ Incluyan en el tablero una *recomendación para la dirección* de no más de 150 palabras, que diga qué decisión sugieren, con qué evidencia y con qué limitaciones.
 
#etapa([Etapa 4 · La reunión de trabajo (video)], ia: "ambar-claro")
 
+ Graben un video de *15 minutos como máximo* que simule una *reunión de trabajo con la dirección*: el equipo presenta el tablero y lo usa en vivo (aplica filtros, recorre los indicadores) para responder las preguntas de la Etapa 1 y sostener la recomendación.
+ Hablan los cinco integrantes y *se les tiene que ver el rostro*, algo muy relevante en la comunicación (por ejemplo, con la cámara encendida en una videollamada, en un recuadro sobre la pantalla compartida o en una grabación presencial).
 
= El informe en PDF
 
El informe es *lo único que se sube* al aula virtual. No repite el análisis, que ya está en el tablero y en el video: lleva a quien corrige hasta ellos y muestra *cómo trabajó el equipo* y *cómo controló sus resultados*.
 
#tener(titulo: [Formato], color: "primario")[
  - *Extensión:* 5 páginas como máximo, con todo incluido (también la verificación con las salidas del software).
  - *Normas APA, 7.#super[a] edición:* tablas y figuras numeradas y con título, citas en el texto y lista de referencias al final, incluidas las fuentes de los datos.
]
 
El informe se organiza en *cinco apartados*, en este orden:

Primera hoja: 

+ *Datos del grupo y enlaces.* En la primera página, bien visibles: el nombre del grupo, la comisión, los nombres y apellidos de los cinco integrantes, la base de datos que eligieron (A, B o C) y los enlaces al tablero y al video. Antes de entregar, prueben que los enlaces se abran sin pedir permiso de acceso.

A partir de la segunda hoja:

+ *Organización del trabajo.* Qué hizo cada integrante, cómo se repartieron las tareas y cómo resolvieron los desacuerdos.
+ *Una decisión estadística discutida.* Un momento en que el equipo tuvo que elegir entre dos caminos (por ejemplo, qué gráfico usar, qué indicador elegir o qué hacer con un valor atípico): cuáles eran las opciones, qué eligieron y por qué.
+ *Verificación.* Al menos *tres resultados del tablero* recalculados con InfoStat o Excel, con la salida del software (una captura recortada a lo esencial alcanza) y una línea que diga si coinciden con lo que muestra el tablero.
+ *Declaración de uso de la IA.* Para cada etapa en la que usaron IA: qué herramienta, los prompts principales, qué resultados aceptaron, cuáles corrigieron y por qué. El uso tiene que respetar el color del semáforo de esa etapa.
 
= Cómo y qué se entrega
 
#tener(titulo: [Entrega en la tarea del aula virtual], color: "primario")[
  - Entrega *un integrante por grupo*, en nombre de todos. El grupo tiene que estar registrado previamente en el aula virtual.
  - Se sube *un único archivo*: el *informe en PDF*, con los enlaces al tablero y al video. Verifiquen que ambos enlaces se puedan abrir sin pedir permiso de acceso.
  - Si la actividad no se aprueba, el grupo tiene *una única re-entrega*, con la devolución de la cátedra como guía.
]
 
= Cómo se evalúa
 
La AATD 1 se evalúa con una rúbrica que está disponible en el aula virtual desde el inicio de la actividad. Sus criterios son:
 
#tabla(([], [Criterio]), alinear: (left, left), ancho: 100%, columnas: (auto, 1fr), filetes: false, cebra: true,
  ([*1*], [Pertinencia de las preguntas en relación con la decisión de la organización.]),
  ([*2*], [Corrección en la elección y el cálculo de indicadores, gráficos, asociación, regresión y series.]),
  ([*3*], [Interpretación en contexto y reconocimiento de los límites de cada resultado.]),
  ([*4*], [Diseño del tablero según los niveles de decisión, uso de filtros y claridad de la comunicación visual.]),
  ([*5*], [Recomendación fundamentada en la evidencia.]),
  ([*6*], [Uso crítico de la IA.]),
  ([*7*], [Verificación de los resultados con InfoStat o Excel.]),
  ([*8*], [Comunicación oral en la reunión de trabajo simulada.]),
  ([*9*], [Trabajo en equipo, reflexión sobre el propio proceso y presentación del informe según normas APA.]),
)
 
#tener(titulo: [Para tener en cuenta], color: "acento")[
  Un tablero no es neutral: lo que se muestra, lo que se deja afuera y cómo se muestra orienta la decisión.
]
 