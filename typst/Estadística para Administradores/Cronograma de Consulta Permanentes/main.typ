#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ea", portada: "banda", rotulo: [AGENDA], hoja: "ajustada",
  sup: [Estadística para Administradores · Cátedra de Estadística],
  titulo: [Cronograma de consultas \ permanentes],
  subtitulo: [Año 2027 · Segundo cuatrimestre],
  detalle: [Cronograma de consultas permanentes · 2.º cuatrimestre 2027])

// Completar en cada fila, dentro de los corchetes vacíos:
//   fecha (p. ej. [Lunes \ 23/08/2027]), horario ([18:00 h]), docente ([Apellido, Nombre]) y modalidad ([Virtual] o [Presencial]).
// Cursado del 2.º cuatrimestre 2027: 17/08 al 26/11. Cuarto turno de exámenes: 04 al 08/10 (sin consulta).

#tabla(([Fecha], [Horario], [Profesor/a a cargo], [Tema/s prioritario/s], [Modalidad]),
  ([], [], [], [Estadística descriptiva. \ Medidas descriptivas.], []),
  ([], [], [], [Continuación de Estadística descriptiva. \ Regresión y asociación.], []),
  ([], [], [], [Regresión y correlación lineal simple. \ Asociación entre variables.], []),
  ([], [], [], [Series temporales.], []),
  ([], [], [], [Números índices. (Continuación)], []),
  ([Semana del \ 04/10/2027], [—], [—], [*Sin consulta* (turno de exámenes).], [—]),
  ([], [], [], [Probabilidad básica.], []),
  ([], [], [], [Probabilidad básica. (Continuación)], []),
  ([], [], [], [Distribuciones de probabilidad.], []),
  ([], [], [], [Distribuciones de probabilidad. \ Distribuciones muestrales y estimación.], []),
  ([], [], [], [Distribuciones muestrales y estimación. (Continuación)], []),
  ([], [], [], [Test de hipótesis.], []),
  columnas: (2.4cm, 1.7cm, 3.3cm, 1fr, 2.2cm),
  alinear: (left + horizon, center + horizon, left + horizon, left + horizon, center + horizon),
  ancho: 100%, tam: 9.8pt, filetes: true, cebra: false, destacar-primera: true, partir: true,
  inset: (x: 7pt, y: 7pt))

#tener(titulo: none)[Link de las clases virtuales vía Zoom en la página de la facultad.]