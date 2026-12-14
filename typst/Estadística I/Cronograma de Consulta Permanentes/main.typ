#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ei", portada: "banda", rotulo: [AGENDA], hoja: "ajustada",
  sup: [Estadística I · Cátedra de Estadística],
  titulo: [Cronograma de consultas \ permanentes],
  subtitulo: [Año 2027 · Primer cuatrimestre],
  detalle: [Cronograma de consultas permanentes · 1.er cuatrimestre 2027])

// Fuente: planilla «Cronograma_Estadistica_I_LE» (pestañas General y Comisión única).
// Cursado del 1.er cuatrimestre 2027: semana del 15/03 a semana del 21/06.
// Primer turno de exámenes: 03 al 07/05 (sin consulta). Parcial 2: sábado 19/06, 9 h.
// Docentes: alternados semana a semana, Santarrone y Tedesca (se saltea la semana sin consulta).
//   Santarrone: presencial, jueves a las 12:00 h.
// Completar en las filas de Tedesca, dentro de los corchetes vacíos:
//   horario ([18:00 h]) y modalidad ([Virtual] o [Presencial]).
//   Si se fija el día, reemplazar la semana por la fecha (p. ej. [Martes \ 23/03/2027]).

#tener(titulo: none)[Los temas prioritarios indican con qué contenidos se inicia cada consulta. Una vez abordados, se continúa con las dudas sobre el resto de los temas.]

#tabla(([Fecha], [Horario], [Profesor/a a cargo], [Tema/s prioritario/s], [Modalidad]),
  ([Jueves \ 18/03/2027], [12:00 h], [Santarrone], [Unidad 1. Estadística descriptiva.], [Presencial]),
  ([Semana del \ 22/03/2027], [], [Tedesca], [Unidad 1. Estadística descriptiva.], []),
  ([Jueves \ 01/04/2027], [12:00 h], [Santarrone], [Unidad 1. Estadística descriptiva.], [Presencial]),
  ([Semana del \ 05/04/2027], [], [Tedesca], [Unidad 1. Estadística descriptiva. \ Unidad 2. Números índice.], []),
  ([Jueves \ 15/04/2027], [12:00 h], [Santarrone], [Unidad 2. Números índice.], [Presencial]),
  ([Semana del \ 19/04/2027], [], [Tedesca], [Unidad 2. Números índice.], []),
  ([Jueves \ 29/04/2027], [12:00 h], [Santarrone], [Unidad 3. Probabilidad de sucesos.], [Presencial]),
  ([Semana del \ 03/05/2027], [—], [—], [*Sin consulta* (turno de exámenes).], [—]),
  ([Semana del \ 10/05/2027], [], [Tedesca], [Unidad 3. Probabilidad de sucesos.], []),
  ([Jueves \ 20/05/2027], [12:00 h], [Santarrone], [Unidad 4. Variables aleatorias y modelos de distribución de probabilidades.], [Presencial]),
  ([Semana del \ 24/05/2027], [], [Tedesca], [Unidad 4. Variables aleatorias y modelos de distribución de probabilidades.], []),
  ([Jueves \ 03/06/2027], [12:00 h], [Santarrone], [Unidad 4. Variables aleatorias y modelos de distribución de probabilidades.], [Presencial]),
  ([Semana del \ 07/06/2027], [], [Tedesca], [Unidad 4. Variables aleatorias y modelos de distribución de probabilidades.], []),
  ([Jueves \ 17/06/2027], [12:00 h], [Santarrone], [Unidad 4. Variables aleatorias y modelos de distribución de probabilidades. \ Revisión de las unidades 3 y 4.], [Presencial]),
  ([Semana del \ 21/06/2027], [], [Tedesca], [Unidades 1 a 4.], []),
  columnas: (2.4cm, 1.7cm, 3.3cm, 1fr, 2.2cm),
  alinear: (left + horizon, center + horizon, left + horizon, left + horizon, center + horizon),
  ancho: 100%, tam: 9.8pt, filetes: true, cebra: false, destacar-primera: true, partir: true,
  inset: (x: 7pt, y: 7pt))

#tener(titulo: none)[Link de las clases virtuales vía Zoom en la página de la facultad.]
