#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: consigna.with(asignatura: "ea", numero: 1, titulo: [Un tablero estadístico para decidir el 2027],
  ficha: (([Modalidad], [Grupal, 5 integrantes]), ([Unidades], [1, 2 y 3]), ([Producto], [Tablero + video]), ([Entrega], [Tarea del aula virtual])))

= La situación

Ustedes son un equipo de cinco administradores que acaba de incorporarse a una organización. La dirección tiene que tomar una decisión para 2027 y les pide algo concreto: *un tablero estadístico que le permita mirar los datos, entenderlos y decidir*. No quiere un informe largo; quiere ver lo importante en una pantalla y saber qué tan confiable es lo que ve.

El equipo elige *una* de las tres organizaciones disponibles en el aula virtual. Cada base de datos viene con una ficha que presenta la organización, la decisión que la dirección tiene que tomar y la descripción de las variables.

#tabla(([Base], [Organización]), alinear: (left, left), ancho: 100%, columnas: (auto, 1fr), filetes: false, cebra: true,
  ([*A*], [Hospital]),
  ([*B*], [Club de fútbol]),
  ([*C*], [_[A completar por la cátedra]_]),
)

Las tres bases tienen la misma estructura:

- una hoja de *corte transversal* (cada fila es una unidad observada en un mismo momento);
- una hoja de *series de tiempo* con una serie *anual* y otra de *períodos menores al año*.

= Qué tienen que hacer

Las etapas siguen un orden de trabajo, pero el producto final es uno solo: el tablero y el video que lo explica. Cada etapa indica con el semáforo cuánto pueden usar la inteligencia artificial.

== Etapa 1 · Entender los datos y formular las preguntas #h(1fr) #semaforo("ambar")

+ Lean la ficha de la organización y describan la base: unidad de observación, población o muestra, variables, escala de medición (categórica o numérica) y si cada variable es de corte transversal o serie de tiempo.
+ Formulen entre *tres y cinco preguntas* que la dirección necesita responder para tomar la decisión. Cada pregunta tiene que poder contestarse con las variables de la base.
+ Señalen qué información les falta, es decir, qué les gustaría saber y la base no tiene.

== Etapa 2 · Síntesis descriptiva #h(1fr) #semaforo("verde-claro")

+ Seleccionen los indicadores y gráficos que responden a sus preguntas, adecuados a la escala de cada variable.
+ Construyan al menos un indicador propio (una tasa, una razón o un porcentaje) que la dirección pueda seguir en el tiempo.
+ Identifiquen valores atípicos y decidan qué hacer con ellos. Justifiquen la decisión.

== Etapa 3 · Relación entre variables #h(1fr) #semaforo("verde-claro")

+ Elijan dos variables numéricas de la hoja transversal cuya relación sea relevante para la decisión. Justifiquen cuál es la variable explicativa y cuál la explicada.
+ Ajusten la recta de mínimos cuadrados, interpreten la pendiente en el contexto de la organización y valoren el ajuste con el coeficiente de determinación.
+ Expliquen por qué la relación encontrada no alcanza, por sí sola, para afirmar que una variable causa la otra.

== Etapa 4 · Evolución en el tiempo #h(1fr) #semaforo("verde-claro")

+ *Serie anual.* Describan la tendencia. Si la serie está expresada en pesos corrientes, defláctenla con el IPC que trae la base antes de analizarla.
+ *Serie de períodos menores al año.* Calculen el índice estacional por el método de la razón a la media móvil, la tendencia neta sobre la serie desestacionalizada y el pronóstico para 2027.
+ Muestren la serie completa. Si en el tablero recortan un tramo, expliquen por qué ese recorte no cambia la conclusión.

== Etapa 5 · El tablero #h(1fr) #semaforo("verde")

+ Diseñen un tablero de una sola pantalla con la herramienta que elijan (planilla de cálculo, Looker Studio, Power BI, Canva, una página generada con IA u otra).
+ Organícenlo según los *niveles de decisión*: qué necesita ver la dirección (estratégico), qué necesitan las jefaturas (táctico) y qué se controla en el día a día (operativo).
+ Cada gráfico lleva título, fuente y unidad de medida. Los ejes no se manipulan para exagerar o disimular diferencias.
+ Incluyan en el tablero una *recomendación para la dirección* de no más de 150 palabras, que diga qué decisión sugieren, con qué evidencia y con qué limitaciones.

== Etapa 6 · El video #h(1fr) #semaforo("ambar-claro")

+ Graben un video de *5 minutos como máximo* en el que expliquen a la dirección cómo usar el tablero: qué mirar primero, cómo leer cada indicador y qué conclusión se desprende.
+ Hablan los cinco integrantes. La IA puede ayudar a ordenar el guion, pero la voz y la explicación son del equipo.

#v(4pt)
#tener(titulo: [Semáforo de uso de la IA], color: "acento", borde: 3pt)[
  #set text(10pt)
  #semaforo("rojo") sin IA · #semaforo("ambar-claro") · #semaforo("ambar") · #semaforo("verde-claro") · #semaforo("verde") IA como copiloto.
  #v(2pt)
  En todos los casos el uso se *declara* en la bitácora, los resultados numéricos se *verifican con InfoStat* y la interpretación y las conclusiones son del equipo.
]

= La bitácora del equipo

Junto con el tablero entregan un documento breve (PDF, no más de tres páginas) con:

+ *Organización del trabajo:* qué hizo cada integrante, cómo se repartieron las tareas y cómo resolvieron los desacuerdos.
+ *Declaración de uso de la IA:* qué herramienta usaron, en qué etapa, los prompts principales, qué aceptaron, qué corrigieron y por qué.
+ *Verificación:* al menos tres resultados del tablero recalculados con InfoStat, con la salida del software.
+ *Una decisión estadística discutida:* un momento en que el equipo tuvo que elegir entre dos caminos (un gráfico, un indicador, qué hacer con un atípico) y cómo lo resolvió.

= Cómo y qué se entrega

#tener(titulo: [Entrega en la tarea del aula virtual], color: "primario", borde: 3pt)[
  - Entrega *un integrante por grupo*, en nombre de todos. El grupo tiene que estar registrado previamente en el aula virtual.
  - Se suben: el *enlace o archivo del tablero*, el *enlace al video* y la *bitácora en PDF*.
  - Fecha de entrega: _[a completar]_.
  - Si la actividad no se aprueba, el grupo tiene *una única re-entrega*, con la devolución de la cátedra como guía. Fecha de re-entrega: _[a completar]_.
]

= Cómo se evalúa

La AATD 1 se evalúa con una rúbrica que está disponible en el aula virtual desde el inicio de la actividad. Sus criterios son:

#tabla(([], [Criterio]), alinear: (left, left), ancho: 100%, columnas: (auto, 1fr), filetes: false, cebra: true,
  ([*1*], [Pertinencia de las preguntas en relación con la decisión de la organización.]),
  ([*2*], [Corrección en la elección y el cálculo de indicadores, gráficos, regresión y series.]),
  ([*3*], [Interpretación en contexto y reconocimiento de los límites de cada resultado.]),
  ([*4*], [Diseño del tablero según los niveles de decisión y claridad de la comunicación visual.]),
  ([*5*], [Recomendación fundamentada en la evidencia.]),
  ([*6*], [Uso crítico de la IA y verificación con software estadístico.]),
  ([*7*], [Comunicación oral en el video.]),
  ([*8*], [Trabajo en equipo y reflexión sobre el propio proceso.]),
)

#v(6pt)
#tener(titulo: [Para tener en cuenta], color: "acento", borde: 3pt)[
  #set text(10pt)
  Un tablero no es neutral: lo que se muestra, lo que se deja afuera y cómo se muestra orienta la decisión. Por eso la cátedra va a mirar tanto lo que el tablero dice como lo que calla.
]