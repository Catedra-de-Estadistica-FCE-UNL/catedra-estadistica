#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ea", portada: "banda", rotulo: [AGENDA], hoja: "ajustada",
  sup: [Estadística para Administradores · Cátedra de Estadística],
  titulo: [Cronograma de consultas \ para exámenes],
  subtitulo: [Año académico 2027],
  detalle: [Cronograma de consultas para exámenes · 2027])

// Turnos según el Calendario Académico 2027 (Res. CD 801/26).
// Completar en cada fila, dentro de los corchetes vacíos:
//   consulta (p. ej. [Jueves 29/04]), horario ([14:00 h]) y modalidad ([Presencial] o [Virtual]).

#tabla(([Turno], [Período del turno], [Consulta], [Horario], [Modalidad]),
  ([Primer turno], [03 al 07 de mayo], [], [], []),
  ([Segundo turno], [28 de junio al 02 de julio], [], [], []),
  ([Tercer turno], [26 al 30 de julio], [], [], []),
  ([Cuarto turno], [04 al 08 de octubre], [], [], []),
  ([Quinto turno], [29 de noviembre al 03 de diciembre], [], [], []),
  ([Sexto turno], [13 al 17 de diciembre], [], [], []),
  ([Séptimo turno], [07 al 11 de febrero de 2028], [], [], []),
  ([Octavo turno], [21 al 25 de febrero de 2028], [], [], []),
  columnas: (3.1cm, 1fr, 3.4cm, 1.8cm, 2.2cm),
  alinear: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
  ancho: 100%, tam: 10pt, filetes: true, cebra: false, destacar-primera: true,
  inset: (x: 8pt, y: 9pt))