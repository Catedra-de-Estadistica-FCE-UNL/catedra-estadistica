#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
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

Las etapas siguen un orden de trabajo, pero el producto final es uno solo: un *informe en PDF* que contiene el enlace al tablero y el enlace al video en el que el equipo lo presenta en una reunión de trabajo. Cada etapa indica con el semáforo cuánto pueden usar la inteligencia artificial.

== Etapa 1 · Entender los datos y formular las preguntas #h(1fr) #semaforo("ambar")

+ Lean la ficha de la organización y describan la base: unidad de observación, población o muestra, variables, escala de medición (categórica o numérica) y si cada variable es de corte transversal o serie de tiempo.
+ Formulen entre *tres y cinco preguntas* que la dirección necesita responder para tomar la decisión. Cada pregunta tiene que poder contestarse con las variables de la base.
+ Señalen qué información les falta, es decir, qué les gustaría saber y la base no tiene.

== Etapa 2 · Análisis estadístico #h(1fr) #semaforo("verde-claro")

#tener(titulo: [Requisitos mínimos del análisis], color: "primario", borde: 3pt)[
  El análisis tiene que incluir, como mínimo:
  - *dos variables con datos cuantitativos* y *dos variables con datos cualitativos* de la hoja transversal;
  - un *análisis de asociación*;
  - un *análisis de regresión*;
  - un *análisis de series de tiempo*.
]

*Síntesis descriptiva*

+ Seleccionen los indicadores y gráficos que responden a sus preguntas, adecuados a la escala de cada variable.
+ Construyan al menos un indicador propio (una tasa, una razón o un porcentaje) que la dirección pueda seguir en el tiempo.
+ Identifiquen valores atípicos cuando corresponda y decidan qué hacer con ellos. Justifiquen la decisión.

*Asociación*

4. Elijan dos variables cuya relación sea relevante para la decisión. Midan y valoren la intensidad de la asociación con una medida apropiada.
+ Interpreten el resultado en el contexto de la organización.

*Regresión entre variables*

6. Elijan dos variables cuya relación sea relevante para la decisión. Justifiquen cuál es la variable explicativa y cuál la explicada.
+ Ajusten la recta de mínimos cuadrados, interpreten los resultados que la misma arroja.

*Series de tiempo*

9. *Serie anual.* Describan la tendencia. Si la serie está expresada en pesos corrientes, defláctenla con el IPC que trae la base antes de analizarla.
+ *Serie de períodos menores al año.* Calculen el índice estacional por el método de la razón a la media móvil, la tendencia neta sobre la serie desestacionalizada y el pronóstico para 2027.
+ Muestren la serie completa. Si en el tablero recortan un tramo, expliquen por qué ese recorte no cambia la conclusión.

== Etapa 3 · El tablero #h(1fr) #semaforo("verde")

+ Diseñen un tablero de una sola pantalla con la herramienta que elijan (planilla de cálculo, Looker Studio, Power BI, Canva, una página generada con IA u otra).
+ Organícenlo según los *niveles de decisión*: qué necesita ver la dirección (estratégico), qué necesitan las jefaturas (táctico) y qué se controla en el día a día (operativo).
+ Cada gráfico lleva título, fuente y unidad de medida. Incorporen *filtros* (por categoría, por período u otros) que permitan a quien mira el tablero profundizar en los datos y obtener más información.
+ Incluyan en el tablero una *recomendación para la dirección* de no más de 150 palabras, que diga qué decisión sugieren, con qué evidencia y con qué limitaciones.

== Etapa 4 · La reunión de trabajo (video) #h(1fr) #semaforo("ambar-claro")

+ Graben un video de *5 minutos como máximo* que simule una *reunión de trabajo con la dirección*: el equipo presenta el tablero y lo usa en vivo (aplica filtros, recorre los indicadores) para responder las preguntas de la Etapa 1 y sostener la recomendación.
+ Hablan los cinco integrantes y *se les tiene que ver el rostro* algo muy relevante en la comunicación (por ejemplo, con la cámara encendida en una videollamada, en un recuadro sobre la pantalla compartida o en una grabación presencial). La IA puede ayudar a ordenar el guion, pero la voz y la explicación son del equipo.

#v(4pt)
#tener(titulo: [Semáforo de uso de la IA], color: "acento", borde: 3pt)[
  #set text(10pt)
  #semaforo("rojo") sin IA · #semaforo("ambar-claro") · #semaforo("ambar") · #semaforo("verde-claro") · #semaforo("verde") IA como copiloto.
  #v(2pt)
  En todos los casos el uso se *declara* en el informe, los resultados numéricos se *verifican con InfoStat o Excel* y la interpretación y las conclusiones son del equipo.
]

= El informe en PDF

El informe es el producto que se entrega. No puede superar las *tres páginas* —todo lo que se pide a continuación, incluida la verificación, tiene que entrar en ese límite— y se presenta según las *normas APA, 7.#super[a] edición* (formato, tablas y figuras numeradas, citas y lista de referencias, incluidas las fuentes de los datos). Contiene:

+ *Enlaces:* el enlace al tablero y el enlace al video, visibles en la primera página.
+ *Organización del trabajo:* qué hizo cada integrante, cómo se repartieron las tareas y cómo resolvieron los desacuerdos.
+ *Declaración de uso de la IA:* qué herramienta usaron, en qué etapa, los prompts principales, qué aceptaron, qué corrigieron y por qué.
+ *Verificación:* al menos tres resultados del tablero recalculados con InfoStat o Excel, con la salida del software.
+ *Una decisión estadística discutida:* un momento en que el equipo tuvo que elegir entre dos caminos (un gráfico, un indicador, qué hacer con un atípico) y cómo lo resolvió.

= Cómo y qué se entrega

#tener(titulo: [Entrega en la tarea del aula virtual], color: "primario", borde: 3pt)[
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

#v(6pt)
#tener(titulo: [Para tener en cuenta], color: "acento", borde: 3pt)[
  #set text(10pt)
  Un tablero no es neutral: lo que se muestra, lo que se deja afuera y cómo se muestra orienta la decisión. 
]