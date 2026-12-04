#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
#show: tp.with(asignatura: "ea", numero: 3, unidad: 3, titulo: [Series de tiempo], resolucion: true, guiones: false)

#consignas[
  - Las actividades no se entregan y su realización es indispensable para complementar los aprendizajes logrados en los espacios de interacción pedagógica.
  - Es aconsejable tener un listado de las dudas que surgen al resolver para plantearlas en las clases.
  - En cada serie, definir la variable con su unidad de medida, el período que abarca y su periodicidad. El tiempo se codifica con $t = 0$ en el primer período observado. Las variables sin subíndice se escriben en mayúscula ($Y$, $hat(T)$); con subíndice, en minúscula ($y_t$).
  - Todas las tablas y gráficos deben llevar *título* (qué, de quiénes, dónde y cuándo), *encabezados en contexto* y *fuente*. Los gráficos de líneas llevan la leyenda de cada eje.
  - Cada resultado numérico debe ir acompañado de su *interpretación en el contexto* del problema.
  - Se usa *Excel* para los cálculos y gráficos, o la herramienta «Series paso a paso» del aula virtual, salvo que la actividad pida resolver con las sumas dadas.
  - #semaforo-ia(declaracion: [Si se usa IA, la entrega incluye una breve *declaración de uso*: qué herramienta, para qué se usó y qué se verificó en forma personal.])
]

  #aviso-resoluciones()

// ======================= ACTIVIDAD 1 =======================

#recurso([Datos del TP Nº 3 en planilla], "https://docs.google.com/spreadsheets/d/10X4HECrB9mIGwnTSyldonbuvrXOz1yYPK-d20wCDgx4/edit?usp=sharing", etiqueta: ([AULA VIRTUAL], [BASE DE DATOS]))[Las series de las actividades 1 a 5, listas para trabajar en Excel o para cargar en la herramienta «Índice estacional, tendencia neta y pronóstico, paso a paso».]

// ======================= ACTIVIDAD 1 =======================
#actividad(titulo: [Consultas en la guardia de un hospital], ra: (1,), ia: "rojo")

#contexto[El Departamento de Estadística de un hospital público de la ciudad de Santa Fe registró la cantidad de consultas mensuales en la guardia entre enero de 2023 y diciembre de 2025.]

#figura([Consultas mensuales en la guardia de un hospital público de la ciudad de Santa Fe. Enero de 2023 a diciembre de 2025],
  lineas(("E 23", "", "", "A", "", "", "J", "", "", "O", "", "", "E 24", "", "", "A", "", "", "J", "", "", "O", "", "", "E 25", "", "", "A", "", "", "J", "", "", "O", "", ""), (2836, 3144, 2860, 3278, 3505, 3785, 3928, 3695, 3347, 3161, 2889, 2767, 2843, 3952, 3195, 3377, 3823, 4114, 4082, 4044, 3553, 3259, 2930, 2850, 3060, 3384, 3239, 3563, 3760, 4226, 4387, 4037, 3569, 3449, 3135, 2959), min: 2500, max: 4500, paso: 500, ancho: 13cm, alto: 4.2cm, xlab: [Mes], ylab: [Consultas],
  grosor: 1.2pt, radio: 1.6pt, miles: 4, eje-y: false),
  fuente: [Departamento de Estadística del hospital (datos ficticios).])

+ Indicar cuáles de las siguientes situaciones corresponden a una serie de tiempo y cuáles a datos de corte transversal: (i) las consultas de cada mes de la guardia; (ii) la edad de los 400 pacientes atendidos el 15 de julio de 2025; (iii) la cantidad de camas ocupadas al cierre de cada día de 2025; (iv) el tiempo de espera de cada paciente atendido en una semana.
+ Indicar la periodicidad de la serie de consultas y el valor de $L$.
+ Describir la tendencia de la serie a lo largo de los tres años.
+ Identificar la variación estacional: ¿en qué meses se registran más consultas y en cuáles menos? Proponer una explicación.
+ En febrero de 2024 las consultas se apartan claramente del patrón de los otros años. ¿Qué componente se observa? ¿Qué pudo haber pasado?
+ Un informe afirma: «Las consultas aumentaron un 9 % en el último trimestre», comparando junio con agosto de 2025. Analizar la afirmación.

#solucion[
a) Son series de tiempo (i) y (iii): la misma variable observada en períodos sucesivos. Son datos de corte transversal (ii) y (iv): muchas unidades observadas en un mismo momento o período, sin un orden temporal que forme parte de la información.

b) Mensual; $L = 12$.

c) La tendencia es levemente creciente: en cada mes, las consultas tienden a superar a las del mismo mes del año anterior.

d) Las consultas aumentan en otoño e invierno (de mayo a agosto, con máximos en junio y julio) y disminuyen en verano (diciembre y enero). Puede asociarse a las enfermedades respiratorias de los meses fríos.

e) Es una irregularidad: un hecho aislado e imprevisible, como un brote epidémico (por ejemplo, de dengue) o el cierre temporal de otro servicio de guardia.

f) Junio y agosto no son comparables sin considerar la estación, y además la diferencia corresponde a un pico invernal que se repite todos los años. Una comparación adecuada sería contra el mismo mes del año anterior, o con la serie desestacionalizada. La ventana elegida conduce a una conclusión engañosa.
]

// ======================= ACTIVIDAD 2 =======================
#actividad(titulo: [La recaudación de una comuna], ra: (2, 6), ia: "verde-claro")

#contexto[El área de Rentas de una comuna santafesina informó la recaudación anual de la tasa de servicios a precios corrientes. En la sesión del Concejo, un concejal destacó que «la recaudación se multiplicó por 38 en siete años» y otro, que «en el último año creció un 33 %».]

#tabla(([Año], [Recaudación (millones de \$ corrientes)], [IPC (base 2019 = 100)]), ([2019], [18,0], [100]), ([2020], [24,5], [136]), ([2021], [38,0], [201]), ([2022], [72,0], [392]), ([2023], [185,0], [1.200]), ([2024], [520,0], [3.500]), ([2025], [690,0], [4.500]),
  titulo: [Recaudación anual de la tasa de servicios de una comuna santafesina, a precios corrientes, e IPC. Años 2019 a 2025], fuente: [Área de Rentas de la comuna; IPC ilustrativo (datos ficticios).], columnas: (1.6cm, 4.2cm, 3cm))

+ Expresar la recaudación de cada año a precios constantes de 2025.
+ Calcular la variación porcentual de la recaudación entre 2019 y 2025 a precios corrientes y a precios constantes. Interpretar.
+ Calcular la variación entre 2024 y 2025 a precios constantes y compararla con la que señaló el segundo concejal.
+ Construir un gráfico de líneas de la recaudación a precios constantes, con título y fuente.
+ Redactar un párrafo breve para el Concejo que describa la evolución real de la recaudación sin elegir una ventana conveniente.

#solucion[
a) $V_t^"const" = V_t^"corr" dot 4.500 \/ "IPC"_t$. A precios constantes de 2025 (millones de \$): 2019: 810,0; 2020: 810,7; 2021: 850,7; 2022: 826,5; 2023: 693,8; 2024: 668,6; 2025: 690,0.

b) A precios corrientes, la recaudación aumentó un 3.733 % (se multiplicó por 38,3). A precios constantes, disminuyó un 14,8 %: el crecimiento en pesos corrientes se debe a la inflación y la recaudación real cayó.

c) Entre 2024 y 2025, a precios constantes, creció un 3,2 %, mucho menos que el 33 % a precios corrientes que señaló el concejal.

d) Gráfico de líneas con los valores del inciso a), título, leyenda de los ejes y fuente.

e) Por ejemplo: «Descontada la inflación, la recaudación de la tasa de servicios es hoy alrededor de un 15 % menor que en 2019. Después de una caída marcada en 2023 y 2024, en 2025 se recuperó levemente (3 %).»
]

// ======================= ACTIVIDAD 3 =======================
#actividad(titulo: [Socios de un club], ra: (3, 5), ia: "verde-claro")

#contexto[La comisión directiva de un club social y deportivo de Rafaela evalúa ampliar el gimnasio y necesita estimar cuántos socios tendrá en los próximos años.]

#tabla(([Año], ..range(13, 26).map(str)), ([Socios], ..([1.868], [1.882], [1.985], [2.009], [2.106], [2.204], [2.207], [2.322], [2.299], [2.395], [2.409], [2.527], [2.598])),
  titulo: [Socios activos de un club social y deportivo de Rafaela al 31 de diciembre de cada año. Años 2013 a 2025], fuente: [Secretaría del club (datos ficticios). Años indicados con sus dos últimas cifras.], columnas: (1.6cm,) + (1cm,) * 13)

+ Codificar el tiempo con $t = 0$ en 2013 y construir el gráfico de la serie.
+ Con las sumas $sum_(t=0)^(n-1) y_t = 28.811$ y $sum_(t=0)^(n-1) t thin y_t = 183.829$, estimar la recta de tendencia. Verificar con las funciones PENDIENTE e INTERSECCION.EJE de Excel.
+ Interpretar la pendiente y la ordenada al origen en el contexto.
+ Calcular el coeficiente de determinación e interpretarlo.
+ Pronosticar la cantidad de socios para 2026 y 2027.
+ Si se codificara el tiempo con $t = 1$ en 2013, ¿qué cambiaría en la recta? ¿Y en los pronósticos?
+ ¿Sería adecuado usar esta recta para estimar los socios en 2040? Justificar.

#solucion[
a) $t = 0, 1, dots, 12$ para los años 2013 a 2025.

b) $n = 13$, $sum_(t=0)^(n-1) t = 78$, $overline(t) = 6$, $sum_(t=0)^(n-1) t^2 = 650$, $overline(Y) approx 2.216,23$. $b = (183.829 - 13 dot 6 dot 2.216\,23) \/ (650 - 13 dot 6^2) approx 60,24$; $a = 2.216,23 - 60,24 dot 6 approx 1.854,81$. $hat(T) = 1.854,81 + 60,24 t$.

c) Se estima que la cantidad de socios aumenta en promedio unos 60 por año. La tendencia estimada para 2013 ($t = 0$) es de unos 1.855 socios.

d) $r^2 approx 0,984$: aproximadamente el 98,4 % de la variación de la cantidad de socios se explica por la tendencia lineal; el ajuste es muy bueno.

e) 2026 ($t = 13$): $hat(T) approx 2.638$ socios. 2027 ($t = 14$): $hat(T) approx 2.698$ socios.

f) La pendiente no cambia; la ordenada al origen pasa a corresponder a 2012 ($a' = a - b approx 1.794,58$). Los pronósticos no cambian.

g) No: sería una extrapolación muy alejada del período observado. La recta supone que el ritmo de crecimiento se mantiene, y en quince años pueden cambiar la población, la oferta de otros clubes o la capacidad de las instalaciones.
]

// ======================= ACTIVIDAD 4 =======================
#actividad(titulo: [Energía distribuida por una cooperativa eléctrica], ra: (1, 4), ia: "ambar-claro")

#contexto[Una cooperativa eléctrica del centro de la provincia de Santa Fe necesita planificar las compras de energía de cada trimestre. Registró la energía distribuida a sus asociados entre 2022 y 2025.]

#tabla(([Año], [T1], [T2], [T3], [T4]), ([2022], [932], [743], [906], [779]), ([2023], [958], [792], [902], [786]), ([2024], [1.014], [812], [949], [818]), ([2025], [1.059], [835], [993], [868]),
  titulo: [Energía distribuida por una cooperativa eléctrica del centro de la provincia de Santa Fe, por trimestre (MWh). Años 2022 a 2025], fuente: [Área técnica de la cooperativa (datos ficticios).], columnas: (2cm, 1.7cm, 1.7cm, 1.7cm, 1.7cm))

+ Construir el gráfico de la serie y describir su tendencia y su variación estacional. ¿A qué pueden deberse los trimestres altos?
+ Calcular las medias móviles de orden 4 y las medias móviles centradas. Explicar por qué hay que centrarlas.
+ Calcular las razones a la media móvil e interpretar la del primer trimestre de 2023.
+ Calcular los índices estacionales, con su ajuste. ¿Por qué en este caso el factor de ajuste es menor que 1?
+ Interpretar el índice estacional del primer y del segundo trimestre.
+ Obtener la serie desestacionalizada de 2025.
+ Entre el cuarto trimestre de 2024 y el primero de 2025, la energía distribuida aumentó un 29 %. ¿Aumentó el consumo de los asociados? Justificar con la serie desestacionalizada.

#solucion[
a) La tendencia es creciente. El primer trimestre (verano, uso de aire acondicionado) y el tercero (invierno, calefacción) están por encima de los otros dos.

b) Primeras medias móviles de orden 4: 840,00, 846,50, 858,75, …. Medias móviles centradas: 843,25, 852,62, 858,25, …. Como $L = 4$ es par, cada media móvil queda ubicada entre dos trimestres; centrarla permite asignarla a un trimestre y compararla con su valor observado.

c) Razones (de 2022-T3 a 2025-T2): 107,44, 91,36, 111,62, 92,24, 104,10, 89,73, 114,66, 90,80, 104,99, 89,66, 115,01, 89,54. En 2023-T1, la energía distribuida fue un 11,6 % superior al nivel de la tendencia-ciclo.

d) Promedios por trimestre: T1 113,76; T2 90,86; T3 105,51; T4 90,25; suma 400,39. Factor de ajuste $= 400 \/ 400,39 approx 0,9990$. Índices ajustados: T1 113,66 %, T2 90,77 %, T3 105,41 %, T4 90,16 %. El factor es menor que 1 porque los promedios suman más de 400.

e) Por efecto de la estación, en el primer trimestre se distribuye en promedio un 13,7 % más de energía que la que corresponde a la tendencia-ciclo; en el segundo, un 9,2 % menos.

f) 2025 desestacionalizada (MWh): T1: 931,77, T2: 919,86, T3: 942,05, T4: 962,71.

g) No en la misma medida: la serie desestacionalizada pasa de 907,26 en 2024-T4 a 931,77 en 2025-T1, un aumento de alrededor del 2,7 %. La mayor parte del 29 % se explica por el efecto estacional del verano.
]

// ======================= ACTIVIDAD 5 =======================
#actividad(titulo: [Ventas de una librería universitaria], ra: (4, 5, 6), ia: "verde-claro")

#contexto[Una librería ubicada frente a una facultad de la ciudad de Santa Fe organiza sus compras por cuatrimestre: C1 (enero a abril), C2 (mayo a agosto) y C3 (septiembre a diciembre). Sus ventas, deflactadas con el IPC de Santa Fe, están en la planilla del TP.]

#tabla(([Año], [C1], [C2], [C3]), ([2020], [53,2], [36,8], [33,5]), ([2021], [55,5], [38,8], [35,1]), ([2022], [57,5], [42,3], [37,7]), ([2023], [62,3], [44,3], [40,4]), ([2024], [68,4], [46,2], [41,7]), ([2025], [69,9], [47,9], [45,6]),
  titulo: [Ventas de una librería universitaria de la ciudad de Santa Fe, por cuatrimestre (millones de \$ de 2025). Años 2020 a 2025], fuente: [Administración de la librería (datos ficticios).], columnas: (2cm, 1.8cm, 1.8cm, 1.8cm))

+ Indicar el valor de $L$. Con $L$ impar, ¿hace falta centrar la media móvil? Justificar.
+ Cargar la serie en la herramienta «Series paso a paso» y obtener los índices estacionales ajustados. Interpretarlos.
+ Interpretar la recta de tendencia neta ($t = 0$ en 2020-C1).
+ Pronosticar las ventas de cada cuatrimestre de 2026.
+ Verificar con Excel al menos el índice estacional del C1 y el pronóstico del C1 de 2026.
+ Redactar una recomendación para la compra de mercadería de 2026, indicando los supuestos del pronóstico.

#solucion[
a) $L = 3$. Con $L$ impar, la media móvil de tres cuatrimestres ya queda centrada en el cuatrimestre del medio: $"MMC"_t = (y_(t-1) + y_t + y_(t+1)) \/ 3$. No hace falta centrarla.

b) Promedios de las razones: C1 130,31; C2 89,78; C3 79,59; suma 299,67; factor de ajuste 1,0011. Índices ajustados: C1 130,45 %, C2 89,88 %, C3 79,68 %. En el primer cuatrimestre (inicio de clases), las ventas están en promedio un 30,4 % por encima de la tendencia-ciclo; en el tercero, un 20,3 % por debajo.

c) $hat(T) approx 39,92 + 0,924 t$ ($r^2 approx 0,97$). Descontado el efecto estacional, se estima que las ventas aumentan en promedio 0,92 millones de pesos de 2025 por cuatrimestre.

d) 2026-C1 ($t = 18$): 73,8; 2026-C2: 51,7; 2026-C3: 46,5 millones de pesos de 2025.

e) Verificación con PROMEDIO para las medias móviles, PENDIENTE e INTERSECCION.EJE sobre la serie desestacionalizada.

f) Concentrar la compra en el primer cuatrimestre (alrededor de 73,8 millones de \$), con reposiciones menores en el segundo y el tercero. Supuestos: se mantienen la tendencia y el patrón estacional, no cambia la matrícula de la facultad ni la oferta de apuntes digitales; el pronóstico vale para el corto plazo.
]

// ======================= ACTIVIDAD 6 =======================
#actividad(titulo: [Verdadero o falso], ra: (1, 2, 4, 5, 6), ia: "rojo")

#contexto[Argumentar la verdad o falsedad de cada afirmación.]

+ Si una serie en pesos corrientes crece año a año, la organización vende cada año más.
+ Con $t = 0$ en el primer período observado, la ordenada al origen de la recta de tendencia es el valor de la tendencia estimado para ese período.
+ Si los índices estacionales de una serie trimestral son 120 %, 95 %, 105 % y 80 %, ya están ajustados.
+ Un índice estacional de 85 % en el primer trimestre significa que las ventas de ese trimestre son un 15 % menores que las del cuarto trimestre.
+ La media móvil de orden 12 de una serie mensual elimina la variación estacional.
+ Una IA ajustó la recta de tendencia a la serie trimestral original, sin desestacionalizar, y luego multiplicó por los índices estacionales. Su pronóstico es equivalente al que se obtiene con la tendencia neta.
+ Si la recta de tendencia tiene $r^2 = 0,98$, sus pronósticos son confiables para cualquier horizonte.

#solucion[
a) Falso. Con inflación, una serie en pesos corrientes puede crecer aunque las ventas reales disminuyan; hay que expresarla a precios constantes.

b) Verdadero. Para $t = 0$, $hat(T) = a$.

c) Verdadero. Suman 400 (promedian 100 %), por lo que el factor de ajuste es 1.

d) Falso. El índice compara el trimestre con el nivel de la tendencia-ciclo, no con otro trimestre: las ventas del primer trimestre son, por efecto de la estación, un 15 % menores que las que corresponderían a la tendencia-ciclo.

e) Verdadero. Promedia exactamente un año, de modo que cada mes aparece una vez y los efectos estacionales se compensan.

f) Falso. Si la recta se ajusta a la serie original, la estacionalidad distorsiona la estimación de la tendencia (depende de la estación en que comienza y termina la serie). La tendencia neta se estima sobre la serie desestacionalizada. Hay que verificar el método que usa la IA.

g) Falso. Un $r^2$ alto indica buen ajuste en el período observado, pero el pronóstico supone que la tendencia se mantiene; a medida que el horizonte se aleja, aumenta el riesgo de que cambien las condiciones.
]
