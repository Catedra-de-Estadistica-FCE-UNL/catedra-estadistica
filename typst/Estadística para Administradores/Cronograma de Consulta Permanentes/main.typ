#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ea", portada: "banda", rotulo: [AGENDA], hoja: "ajustada",
  sup: [Estadística para Administradores · Cátedra de Estadística],
  titulo: [Cronograma de consultas \ permanentes],
  subtitulo: [Año 2027 · Primer cuatrimestre],
  detalle: [Cronograma de consultas permanentes · 1.er cuatrimestre 2027])

// Fuente: planilla «Cronograma_Linkeado_al_aula_LA» (pestañas General y Comisión 1).
// Cursado del 1.er cuatrimestre 2027: semana del 15/03 a semana del 21/06 (martes y jueves).
// Primer turno de exámenes: 03 al 07/05 (sin consulta). Parcial 1: semana del 10/05. Parcial 2: sábado 19/06, 9 h.
// Docentes: ciclo de dos semanas Perren y una semana Meyer (se saltea la semana sin consulta).
// Completar en cada fila, dentro de los corchetes vacíos:
//   horario ([18:00 h]) y modalidad ([Virtual] o [Presencial]).
//   Si se fija el día, reemplazar la semana por la fecha (p. ej. [Miércoles \ 17/03/2027]).

#tener(titulo: none)[Los temas prioritarios indican con qué contenidos se inicia cada consulta. Una vez abordados, se continúa con las dudas sobre el resto de los temas.]

#tabla(([Fecha], [Horario], [Profesor/a a cargo], [Tema/s prioritario/s], [Modalidad]),
  ([Semana del \ 15/03/2027], [], [Perren], [Unidad 1. Estadística descriptiva.], [Presencial]),
  ([Semana del \ 22/03/2027], [], [Perren], [Unidad 1. Estadística descriptiva.], [Presencial]),
  ([Semana del \ 29/03/2027], [], [Meyer], [Unidad 1. Estadística descriptiva. \ Unidad 2. Regresión lineal simple y asociación.], []),
  ([Semana del \ 05/04/2027], [], [Perren], [Unidad 2. Regresión lineal simple y asociación.], [Presencial]),
  ([Semana del \ 12/04/2027], [], [Perren], [Unidad 2. Regresión lineal simple y asociación. \ Unidad 3. Series de tiempo.], [Presencial]),
  ([Semana del \ 19/04/2027], [], [Meyer], [Unidad 3. Series de tiempo.], []),
  ([Semana del \ 26/04/2027], [], [Perren], [Unidad 4. Probabilidad básica.], [Presencial]),
  ([Semana del \ 03/05/2027], [—], [—], [*Sin consulta* (turno de exámenes).], [—]),
  ([Semana del \ 10/05/2027], [], [Perren], [Unidad 4. Probabilidad básica.], [Presencial]),
  ([Semana del \ 17/05/2027], [], [Meyer], [Unidad 5. Distribuciones de probabilidad.], []),
  ([Semana del \ 24/05/2027], [], [Perren], [Unidad 5. Distribuciones de probabilidad.], [Presencial]),
  ([Semana del \ 31/05/2027], [], [Perren], [Unidad 6. Intervalos de confianza.], [Presencial]),
  ([Semana del \ 07/06/2027], [], [Meyer], [Unidad 6. Intervalos de confianza.], []),
  ([Semana del \ 14/06/2027], [], [Perren], [Unidad 6. Intervalos de confianza. \ Revisión de las unidades 4 a 6.], [Presencial]),
  ([Semana del \ 21/06/2027], [], [Perren], [Unidades 1 a 6.], [Presencial]),
  columnas: (2.4cm, 1.7cm, 3.3cm, 1fr, 2.2cm),
  alinear: (left + horizon, center + horizon, left + horizon, left + horizon, center + horizon),
  ancho: 100%, tam: 9.8pt, filetes: true, cebra: false, destacar-primera: true, partir: true,
  inset: (x: 7pt, y: 7pt))

#tener(titulo: none)[Link de las clases virtuales vía Zoom en la página de la facultad.]
