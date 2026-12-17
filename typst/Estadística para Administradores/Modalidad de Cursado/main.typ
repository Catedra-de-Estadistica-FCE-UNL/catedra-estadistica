#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ea", portada: "banda", rotulo: [CURSADO],
  sup: [Estadística para Administradores · Cátedra de Estadística],
  titulo: [Modalidad de cursado \ y dinámica de trabajo],
  detalle: [Modalidad de cursado y dinámica de trabajo])
La asignatura se desarrolla con una modalidad teórico-práctica centrada en la interacción pedagógica: el encuentro entre docentes y estudiantes en el que los conocimientos se construyen a partir del diálogo, la discusión de ideas y el intercambio de argumentos. En cada clase, el equipo docente retoma las dudas registradas, plantea preguntas que desafían, hace visibles los razonamientos y los errores, y guía la construcción colectiva de argumentos. El propósito es que aprendan a razonar estadísticamente con datos para fundamentar decisiones en las organizaciones; por eso, la participación activa en cada encuentro es fundamental.

#recuadro[Un caso ficticio para toda la materia: Grano Litoral][
  Grano Litoral es un tostadero santafesino ficticio, inspirado en los comercios de café de la ciudad, cuya dueña tiene que decidir si abre un nuevo local frente a la Ciudad Universitaria. Sus datos fueron construidos por la cátedra con fines didácticos y nos acompañan en todas las unidades, con nuevas preguntas en cada una. Los cuadernos y los trabajos prácticos suman ejemplos de otras organizaciones: empresas, organismos públicos, cooperativas, instituciones de salud y organizaciones sociales.
]

= Cómo trabajamos: interacción pedagógica y trabajo autónomo

La interacción pedagógica (los encuentros presenciales con guion de clase, las clases de consulta y las instancias de evaluación) se sostiene en un *trabajo autónomo* diseñado por la cátedra: el tiempo propio de cada estudiante para apropiarse de los conceptos, ejercitar los procedimientos y registrar sus dudas, de modo que llegue a cada clase con preguntas. Las horas de trabajo autónomo están estimadas en cada sección del Cuaderno Interactivo de Estudio y en cada trabajo práctico, y el cronograma las discrimina semana a semana junto con las de interacción pedagógica. Cada unidad se recorre así en tres momentos:

#momentos(
  ([1 · ANTES · TRABAJO AUTÓNOMO], [de cada clase], [Leer las secciones indicadas del Cuaderno Interactivo y realizar la actividad previa.

      Anotar las dudas y subirlas al *Espacio Colaborativo (EC)*: con ellas comenzamos la clase.], "primario"),
  ([2 · DURANTE · INTERACCIÓN PEDAGÓGICA], [la clase], [Retomamos las dudas registradas y trabajamos con el guion: analizamos tablas, gráficos y tableros de Grano Litoral, discutimos las preguntas y resolvemos actividades en grupo.

      Algunas clases incluyen cuestionarios en vivo y simulaciones. Cada encuentro cierra con los conceptos abordados.], "acento"),
  ([3 · DESPUÉS · TRABAJO AUTÓNOMO], [de la clase], [Verificar con el software lo trabajado en el guion, resolver el trabajo práctico y cotejar con las resoluciones.

      Hacer el cuestionario de autoevaluación. Las nuevas dudas van al EC o a las clases de consulta.], "recurso"),
)

#pagebreak(weak: true)
= La pestaña Unidades temáticas

Cada unidad del programa tiene en el aula virtual una portada con seis recursos, numerados en el orden sugerido de uso:

#figura(none, portada-aula(unidad: [Unidad I], titulo: [Estadística descriptiva],
  recursos: ([Actividad Introductoria], [Cuaderno Interactivo de Estudio], [Guion de clase],
    [Trabajo Práctico], [Resoluciones TP], [Autoevaluación])),
  epigrafe: [Portada de la Unidad I en el aula virtual. Las demás unidades tienen la misma estructura.])

#leyenda(
  [*Actividad introductoria.* Una actividad breve e individual, previa a la primera clase de la unidad, para aproximarse al tema y poner en juego las primeras intuiciones. Su resultado es el punto de partida de la primera clase. Por ejemplo, en la Unidad 2, cada estudiante ubica «a ojo» la recta que mejor representa unos datos y registra su criterio.],
  [*Cuaderno Interactivo de Estudio (CIE).* Es el recurso central del trabajo autónomo y forma parte de la bibliografía básica. Comienza con los resultados de aprendizaje de la unidad y una hoja de ruta de sus secciones. Articula la teoría con definiciones, fórmulas, ejemplos resueltos en contextos de distintas organizaciones, videos, tutoriales de software, lecturas recomendadas y enlaces a los recursos interactivos que se usan en clase.],
  [*Guion de clase.* Las presentaciones de cada encuentro, organizadas con preguntas «Para discutir» sobre Grano Litoral. Cada guion abre con las actividades previas, propone actividades en grupo (algunas con uso crítico de la IA), cierra con los conceptos abordados y con la actividad para la próxima clase. Permite anticipar la clase y retomarla después.],
  [*Trabajo práctico (TP).* Uno por unidad, individual y sin entrega. Sus actividades están contextualizadas en distintas organizaciones, indican los resultados de aprendizaje que trabajan y el nivel de uso de IA permitido, e incluyen la base de datos en planilla para trabajar con software. Se corrige en las clases según el cronograma.],
  [*Resoluciones TP.* Resoluciones posibles de las actividades del TP, para controlar el propio trabajo. Son orientativas: puede haber otras respuestas igualmente válidas, siempre que estén bien justificadas. Conviene consultarlas después de haber resuelto, no antes.],
  [*Autoevaluación.* Un cuestionario de opción múltiple autocorregible, con devolución inmediata. Permite monitorear el propio avance antes de pasar a la unidad siguiente y, al equipo docente, detectar dificultades para retomarlas en clase.],
)

= Instancias de evaluación

La evaluación combina dos actividades grupales, que integran los contenidos en problemas de decisión con datos, y dos parciales individuales. Los criterios de cada instancia se explicitan en rúbricas (en las AATD incluyen el trabajo en equipo y la comunicación de resultados), que se comparten antes de su realización y se usan en la corrección; así saben de antemano qué se espera y reciben una devolución precisa sobre su desempeño.

#tabla(([Instancia], [Descripción], [Modalidad]),
  ([Actividad Aplicada para la Toma de Decisiones 1 (AATD 1)], [Construcción de un tablero de indicadores (dashboard) a partir de una base de datos, para un nivel de decisión de una organización. Admite una re-entrega.], [Grupal]),
  ([Parcial 1], [Cuestionario de opción múltiple autocorregible en el aula virtual.], [Individual]),
  ([Actividad Aplicada para la Toma de Decisiones 2 (AATD 2)], [Toma de decisiones a partir de un caso, con software y base de datos. Admite una re-entrega.], [Grupal]),
  ([Parcial 2], [Actividades de desarrollo teórico-práctico, contextualizadas en el trabajo del administrador.], [Individual]),
  columnas: (4.3cm, 1fr, 2.3cm), alinear: (left + horizon, left + horizon, center + horizon), ancho: 100%, tam: 9.8pt, filetes: true, cebra: false, destacar-primera: true, inset: (x: 7pt, y: 6pt))

Las fechas de todas las instancias figuran en el cronograma, y las condiciones de regularidad, promoción y examen final, en el programa de la asignatura (pestaña *Presentación*).

#tener(titulo: [ANTES Y DESPUÉS DE CADA EVALUACIÓN])[En la pestaña *Metacognición* encuentran orientaciones para preparar cada instancia y, después, las resoluciones completas de los parciales y cuestionarios de reflexión sobre los resultados, con una devolución individual. Es un espacio para revisar el propio proceso de aprendizaje a partir de los errores.]

= Las otras pestañas del aula

Los invitamos a recorrer con detenimiento el resto del aula virtual:

#tabla(none,
  ([Verificación de matriculación], [Para confirmar que están correctamente inscriptos en la asignatura.]),
  ([Presentación], [Equipo docente, programa de la asignatura, cronograma y comisiones de cursado.]),
  ([Apps y enlaces de utilidad], [Software estadístico de la materia (InfoStat y Excel), tutoriales y otros recursos digitales.]),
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
