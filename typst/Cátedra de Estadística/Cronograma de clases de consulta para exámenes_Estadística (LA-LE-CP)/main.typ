#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "catedra", portada: "banda", rotulo: [AGENDA], hoja: "ajustada",
  sup: [Cátedra de Estadística · FCE-UNL],
  titulo: [Cronograma de consultas \ para exámenes],
  subtitulo: [Año académico 2027. Para las tres carreras.],
  detalle: [Cronograma de consultas para exámenes · 2027])

// Turnos según el Calendario Académico 2027 (Res. CD 801/26).

#tabla(([Turno], [Período del turno], [Consulta], [Horario], [Modalidad], [Profesor]),
  ([Primer turno], [03 al 07 de mayo], [29 de abril], [12:00 h], [Presencial], [Santarrone]),
  ([Segundo turno], [28 de junio al 02 de julio], [], [], [], [Meyer]),
  ([Tercer turno], [26 al 30 de julio], [], [], [Presencial], [Perren]),
  ([Cuarto turno], [04 al 08 de octubre], [], [], [], [Meyer]),
  ([Quinto turno], [29 de noviembre al 03 de diciembre], [25 de noviembre], [12:00 h], [Presencial], [Santarrone]),
  ([Sexto turno], [13 al 17 de diciembre], [], [], [Presencial], [Perren]),
  ([Séptimo turno], [07 al 11 de febrero de 2028], [], [], [], [Meyer]),
  ([Octavo turno], [21 al 25 de febrero de 2028], [17 de febrero], [9:00 h], [Presencial], [Santarrone]),
  columnas: (2.6cm, 1fr, 2.8cm, 1.6cm, 2.1cm, 3cm),
  alinear: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon, left + horizon),
  ancho: 100%, tam: 9.5pt, filetes: true, cebra: false, destacar-primera: true,
  inset: (x: 6pt, y: 9pt))