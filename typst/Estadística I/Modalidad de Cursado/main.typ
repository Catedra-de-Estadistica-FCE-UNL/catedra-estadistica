#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ei", portada: "banda", rotulo: [CURSADO],
  sup: [Estadística I · Licenciatura en Economía · Cátedra de Estadística],
  titulo: [Modalidad de cursado \ y dinámica de trabajo],
  detalle: [Modalidad de cursado y dinámica de trabajo])
#let p = colores("ei")

// Réplica de la portada de cada unidad en el aula virtual (diseño de Genially)
#let naranja = rgb("#e8894e")
#let serif = ("Georgia", "Libertinus Serif")
#let boton(n, txt) = box(width: 100%, height: 1.45cm, fill: white.transparentize(90%), stroke: 0.6pt + white.transparentize(65%), radius: 4pt, inset: (x: 10pt),
  align(horizon, grid(columns: (1cm, 1fr, 0.6cm), align: (left + horizon, left + horizon, right + horizon),
    circle(radius: 0.4cm, fill: naranja, align(center + horizon, text(font: serif, fill: white, weight: "bold", size: 11pt)[#n])),
    text(font: serif, fill: white, weight: "bold", size: 10pt, txt),
    text(fill: white.transparentize(30%), size: 12pt)[→])))
#let portada-unidad = block(breakable: false, width: 100%, radius: 4pt, inset: 16pt, above: 10pt, below: 6pt,
  fill: gradient.linear(rgb("#3d5f4b"), rgb("#253d30"), angle: 25deg))[
  #text(fill: rgb("#a9cfe0"), size: 8pt, tracking: 0.3em)[UNIDAD I]
  #v(-4pt)
  #text(font: serif, fill: white, weight: "bold", size: 24pt)[Estadística descriptiva]
  #v(-6pt)
  #line(length: 1.5cm, stroke: 2.5pt + naranja)
  #v(-2pt)
  #box(fill: naranja, radius: 0.5cm, inset: (x: 11pt, y: 7pt), text(font: serif, fill: white, weight: "bold", size: 9pt)[Tocar para acceder ↓])
  #v(8pt)
  #grid(columns: (1fr, 1fr), row-gutter: 8pt, column-gutter: 12pt,
    boton("1", "Actividad Introductoria"), boton("4", "Trabajo Práctico"),
    boton("2", "Cuaderno Interactivo de Estudio"), boton("5", "Resoluciones TP"),
    boton("3", "Guion de clase"), boton("6", "Autoevaluación"))
]

La asignatura se desarrolla con una modalidad teórico-práctica centrada en la interacción pedagógica: el encuentro entre docentes y estudiantes en el que los conocimientos se construyen a partir del diálogo, la discusión de ideas y el intercambio de argumentos. En cada clase, el equipo docente retoma las dudas registradas, plantea preguntas que desafían, hace visibles los razonamientos y los errores, y guía la construcción colectiva de argumentos. La asignatura se asume con formalidad matemática: las principales propiedades se demuestran en clase, y cada paso se justifica con una definición, un axioma o una propiedad ya demostrada. El propósito es que aprendan a razonar estadísticamente con datos y a argumentar con rigor para analizar fenómenos económicos y fundamentar decisiones; por eso, la participación activa en cada encuentro es fundamental.

#recuadro[📊 Una base de datos para toda la materia: las empresas que cotizan en nuestro mercado][
  Trabajamos con los datos anuales de empresas que cotizan en el mercado de capitales argentino: sector, nacionalidad, ventas, EBITDA, estructura de inversión, márgenes, rentabilidad (RIT y ROE), liquidez, endeudamiento y solvencia, expresados en moneda a precios corrientes. Esta base nos acompaña en todas las unidades, con nuevas preguntas en cada una: ¿a qué se dedican y qué nivel de ventas y de endeudamiento tienen? ¿El sector se asocia con la rentabilidad? ¿Cuánto crecieron realmente las ventas una vez descontada la inflación? ¿Qué probabilidad hay de que una empresa de cierto sector tenga una rentabilidad alta? ¿Qué modelo describe el comportamiento de sus resultados? Los cuadernos y los trabajos prácticos suman ejemplos de otros problemas económicos: precios, empleo, comercio exterior, finanzas públicas y mercados financieros.
]

= Cómo trabajamos: dos tiempos que se complementan

La interacción pedagógica (los encuentros presenciales con guion de clase, las clases de consulta y las instancias de evaluación) se sostiene en un *trabajo autónomo* diseñado por la cátedra: el tiempo propio de cada estudiante para apropiarse de los conceptos, ejercitar los procedimientos y registrar sus dudas, de modo que llegue a cada clase con preguntas. Las horas de trabajo autónomo están estimadas en cada sección del Cuaderno Interactivo de Estudio y en cada trabajo práctico, y el cronograma las discrimina semana a semana junto con las de interacción pedagógica. Cada unidad se recorre así en tres momentos:

#block(breakable: false, height: 6.9cm)[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt,
    momento("1 · ANTES · TRABAJO AUTÓNOMO", "de cada clase", color: "primario")[Leer las secciones indicadas del Cuaderno Interactivo y realizar la actividad previa.

      Anotar las dudas y subirlas al *Espacio Colaborativo (EC)*: con ellas comenzamos la clase.],
    momento("2 · DURANTE · INTERACCIÓN PEDAGÓGICA", "la clase", color: "acento")[Retomamos las dudas registradas y trabajamos con el guion: analizamos los datos de las empresas cotizantes, discutimos las preguntas, construimos demostraciones guiadas y resolvemos actividades en grupo.

      Algunas clases incluyen cuestionarios en vivo y simulaciones. Cada encuentro cierra con los conceptos abordados.],
    momento("3 · DESPUÉS · TRABAJO AUTÓNOMO", "de la clase", color: "recurso")[Verificar con el software lo trabajado en el guion, resolver el trabajo práctico y cotejar con las resoluciones.

      Hacer el cuestionario de autoevaluación. Las nuevas dudas van al EC o a las clases de consulta.],
  )
]

#pagebreak(weak: true)
= La pestaña Unidades temáticas

Cada unidad del programa tiene en el aula virtual una portada con seis recursos, numerados en el orden sugerido de uso:

#portada-unidad
#align(center, text(size: 8.5pt, fill: p.secundario)[Portada de la Unidad I en el aula virtual. Las demás unidades tienen la misma estructura.])

#grid(columns: (0.8cm, 1fr), row-gutter: 9pt, align: (center + top, left + top),
  circulo("1", color: naranja), [*Actividad introductoria.* Una actividad breve e individual, previa a la primera clase de la unidad, para aproximarse al tema y poner en juego las primeras intuiciones. Su resultado es el punto de partida de la primera clase. Por ejemplo, en la Unidad 2, cada estudiante estima «a ojo» cuánto crecieron las ventas de una empresa entre dos años y registra su criterio, antes de distinguir entre variaciones de precios y de cantidades.],
  circulo("2", color: naranja), [*Cuaderno Interactivo de Estudio (CIE).* Es el recurso central del trabajo autónomo y forma parte de la bibliografía básica. Comienza con los resultados de aprendizaje de la unidad y una hoja de ruta de sus secciones. Articula la teoría con definiciones, propiedades y sus demostraciones, ejemplos resueltos en contextos económicos, simulaciones, videos, tutoriales de software, lecturas recomendadas y enlaces a los recursos interactivos que se usan en clase.],
  circulo("3", color: naranja), [*Guion de clase.* Las presentaciones de cada encuentro, organizadas con preguntas «Para discutir» sobre la base de datos de empresas cotizantes. Cada guion abre con las actividades previas, propone actividades en grupo (algunas con uso crítico de la IA) y momentos de demostración guiada, en los que se construye la prueba de una propiedad y se justifica cada paso, cierra con los conceptos abordados y con la actividad para la próxima clase. Permite anticipar la clase y retomarla después.],
  circulo("4", color: naranja), [*Trabajo práctico (TP).* Uno por unidad, individual y sin entrega. Sus actividades están contextualizadas en problemas económicos, indican los resultados de aprendizaje que trabajan y el nivel de uso de IA permitido, incluyen la argumentación de pasos de demostraciones y la base de datos en planilla para trabajar con software. Se corrige en las clases según el cronograma.],
  circulo("5", color: naranja), [*Resoluciones TP.* Resoluciones posibles de las actividades del TP, para controlar el propio trabajo. Son orientativas: puede haber otras respuestas igualmente válidas, siempre que estén bien justificadas. Conviene consultarlas después de haber resuelto, no antes.],
  circulo("6", color: naranja), [*Autoevaluación.* Un cuestionario de opción múltiple autocorregible, con devolución inmediata. Permite monitorear el propio avance antes de pasar a la unidad siguiente y, al equipo docente, detectar dificultades para retomarlas en clase.],
)

= Instancias de evaluación

La evaluación combina dos actividades grupales, que integran los contenidos en problemas de decisión con datos, y dos parciales individuales. Los criterios de cada instancia se explicitan en rúbricas (en las AATD incluyen el trabajo en equipo y la comunicación de resultados), que se comparten antes de su realización y se usan en la corrección; así saben de antemano qué se espera y reciben una devolución precisa sobre su desempeño.

#tabla(([Instancia], [Descripción], [Modalidad]),
  ([Actividad Aplicada para la Toma de Decisiones 1 (AATD 1)], [Informe técnico elaborado con microdatos de una base de datos económica. Admite una re-entrega.], [Grupal]),
  ([Parcial 1], [Cuestionario de opción múltiple autocorregible en el aula virtual.], [Individual]),
  ([Actividad Aplicada para la Toma de Decisiones 2 (AATD 2)], [Toma de decisiones a partir de un caso, con software y base de datos. Admite una re-entrega.], [Grupal]),
  ([Parcial 2], [Actividades de desarrollo teórico-práctico, contextualizadas en la labor del economista.], [Individual]),
  columnas: (4.3cm, 1fr, 2.3cm), alinear: (left + horizon, left + horizon, center + horizon), ancho: 100%, tam: 9.8pt, filetes: true, cebra: false, destacar-primera: true, inset: (x: 7pt, y: 6pt))

Las fechas de todas las instancias figuran en el cronograma, y las condiciones de regularidad, promoción y examen final, en el programa de la asignatura (pestaña *Presentación*).

#tener(titulo: [ANTES Y DESPUÉS DE CADA EVALUACIÓN])[En la pestaña *Metacognición* encuentran orientaciones para preparar cada instancia y, después, las resoluciones completas de los parciales y cuestionarios de reflexión sobre los resultados, con una devolución individual. Es un espacio para revisar el propio proceso de aprendizaje a partir de los errores.]

= Las otras pestañas del aula

Los invitamos a recorrer con detenimiento el resto del aula virtual:

#tabla(none,
  ([Verificación de matriculación], [Para confirmar que están correctamente inscriptos en la asignatura.]),
  ([Presentación], [Equipo docente, programa de la asignatura y cronograma.]),
  ([Apps y enlaces de utilidad], [Software de la materia (InfoStat para el análisis de datos, applets de GeoGebra y simulaciones en R o Julia), tutoriales y otros recursos digitales.]),
  ([Espacios de consulta], [Horarios de las clases de consulta y Espacio Colaborativo, donde se revisan en conjunto las dudas y las producciones de clase. Les recomendamos aprovecharlos de manera constante, no solo antes de los exámenes.]),
  ([Actividades evaluativas], [Consignas, bases de datos, rúbricas y espacios de entrega de las AATD; información de cada instancia parcial y el espacio de Metacognición.]),
  ([Materiales para evaluaciones], [El protocolo de exámenes y el resumen de fórmulas, únicos materiales habilitados.]),
  ([Exámenes finales], [Información de las mesas y repositorio de temarios, pensado como cierre integrador del estudio y no como práctica mecánica.]),
  columnas: (5.2cm, 1fr), alinear: (left + horizon, left + horizon), ancho: 100%, tam: 10pt, filetes: true, cebra: false, destacar-primera: true, inset: (x: 8pt, y: 6pt))

#pagebreak(weak: true)
= Semáforo de uso de inteligencia artificial

Cada actividad del guion, del trabajo práctico y de las actividades evaluativas indica, con un semáforo, cuánto se puede usar la inteligencia artificial. La luz encendida marca el nivel:

#tabla-ia()

#tener(titulo: [DECLARACIÓN DE USO])[Si usan IA, la entrega incluye una breve declaración de uso: qué herramienta usaron, para qué y qué verificaron en forma personal. Los resultados se verifican con el software estadístico, y la interpretación y las conclusiones siempre son de ustedes.]