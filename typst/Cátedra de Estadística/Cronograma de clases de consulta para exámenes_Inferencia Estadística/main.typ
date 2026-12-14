#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "catedra", portada: "banda", rotulo: [AGENDA], hoja: "ajustada",
  sup: [Inferencia Estadística · Cátedra de Estadística · FCE-UNL],
  titulo: [Cronograma de consultas \ para exámenes],
  subtitulo: [Año académico 2027],
  detalle: [Inferencia Estadística · Cronograma de consultas para exámenes · 2027])

// Turnos según el Calendario Académico 2027 (Res. CD 801/26).
// Completar consulta (p. ej. [29 de abril]), horario ([12:00 h]) y modalidad ([Presencial] o [Virtual]).

#tabla(([Turno], [Período del turno], [Consulta], [Horario], [Modalidad], [Profesor]),
  ([Primer turno], [03 al 07 de mayo], [], [], [], [Tedesca]),
  ([Segundo turno], [28 de junio al 02 de julio], [], [], [], [Tedesca]),
  ([Tercer turno], [26 al 30 de julio], [], [], [], [Tedesca]),
  ([Cuarto turno], [04 al 08 de octubre], [], [], [], [Tedesca]),
  ([Quinto turno], [29 de noviembre al 03 de diciembre], [], [], [], [Tedesca]),
  ([Sexto turno], [13 al 17 de diciembre], [], [], [], [Tedesca]),
  ([Séptimo turno], [07 al 11 de febrero de 2028], [], [], [], [Tedesca]),
  ([Octavo turno], [21 al 25 de febrero de 2028], [], [], [], [Tedesca]),
  columnas: (2.6cm, 1fr, 2.8cm, 1.6cm, 2.1cm, 3cm),
  alinear: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon, left + horizon),
  ancho: 100%, tam: 9.5pt, filetes: true, cebra: false, destacar-primera: true,
  inset: (x: 6pt, y: 9pt))