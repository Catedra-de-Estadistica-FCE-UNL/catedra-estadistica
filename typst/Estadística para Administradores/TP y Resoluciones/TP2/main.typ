#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: tp.with(asignatura: "ea", numero: 2, unidad: 2, titulo: [Regresión y asociación], resolucion: true, guiones: false)

#consignas[
  - Las actividades no se entregan y su realización es indispensable para complementar los aprendizajes logrados en los espacios de interacción pedagógica.
  - Es aconsejable tener un listado de las dudas que surgen al resolver para plantearlas en las clases.
  - En cada problema, definir la variable explicativa ($X$) y la explicada ($Y$) con sus unidades de medida. Las variables sin subíndice se escriben en mayúscula ($X$, $Y$, $hat(Y)$); con subíndice, en minúscula ($x_i$, $y_i$, $e_i$).
  - Todas las tablas y gráficos deben llevar *título* (qué, de quiénes, dónde y cuándo), *encabezados en contexto* y *fuente*. Los diagramas de dispersión llevan la leyenda de cada eje.
  - Cada resultado numérico debe ir acompañado de su *interpretación en el contexto* del problema.
  - Se usa *Excel* para los cálculos y gráficos, salvo que la actividad pida resolver con las sumas dadas.
  - #semaforo-ia(declaracion: [Si se usa IA, la entrega incluye una breve *declaración de uso*: qué herramienta, para qué se usó y qué se verificó en forma personal.])
]

  #aviso-resoluciones()

#recurso([Regresión y asociación: relacionar variables para decidir], "https://aula-virtual/pegar-enlace-cuaderno-unidad-2", etiqueta: ([AULA VIRTUAL], [MATERIAL DE \ LA UNIDAD]))[Antes de empezar, repasar en el Cuaderno Interactivo de Estudio las secciones sobre la recta de mínimos cuadrados, el coeficiente de determinación, los gráficos de residuos y las medidas de asociación.]

// ======================= ACTIVIDAD 1 =======================
#actividad(titulo: [Capacitación y ventas en una aseguradora], ra: (1, 2, 3, 4), ia: "rojo")
#contexto[Una compañía de seguros con sede en Santa Fe toma una prueba de capacitación a sus productores asesores antes de que empiecen a vender. La gerencia comercial quiere saber si la calificación de la prueba sirve para anticipar las ventas. Para eso, eligió al azar a 10 productores que ingresaron en 2025 y registró la calificación de la prueba (en puntos, de 0 a 5) y la cantidad de pólizas que vendió cada uno en su primer año de trabajo. Con esos datos obtuvo:

#block(breakable: false, align(center, table(columns: 2, stroke: none, inset: (x: 10pt, y: 3pt), align: (left, left),
  [Promedio de las calificaciones: 3,4 puntos], [$sum_(i=1)^n x_i^2 = 122,62$],
  [Promedio de pólizas vendidas: 137,1 pólizas], [$sum_(i=1)^n y_i^2 = 201.121$],
  [$n = 10$], [$sum_(i=1)^n x_i y_i = 4.954$])))
#align(right, fuente[Gerencia comercial de la compañía (datos ficticios).])]

+ Definir la unidad experimental y las variables $X$ e $Y$, con sus unidades de medida.
+ Estimar, con las sumas dadas, la recta de regresión de mínimos cuadrados para estimar las pólizas vendidas a partir de la calificación.
+ Respondé: ¿en cuánto aumenta, en promedio, la cantidad estimada de pólizas vendidas por cada punto más en la calificación?
+ Interpretar la ordenada al origen y discutir si esa interpretación es válida.
+ Estimar la cantidad de pólizas que vendería, en promedio, un productor con la calificación promedio. Respondé: ¿por qué el resultado coincide con $overline(Y)$?
+ Calcular e interpretar el coeficiente de determinación y el coeficiente de correlación.
+ Respondé: ¿alcanzan estos resultados para afirmar que la capacitación causa las ventas? ¿Conviene exigir una calificación mínima para empezar a vender?

#solucion[
a) Unidad experimental: cada productor asesor que ingresó en 2025 (muestra de 10). $X$: calificación de la prueba de capacitación (puntos); $Y$: cantidad de pólizas vendidas en el primer año (pólizas).

b) $sum_(i=1)^n (x_i - overline(X))^2 = 122,62 - 10 dot 3,4^2 = 7,02$; $sum_(i=1)^n (x_i - overline(X))(y_i - overline(Y)) = 4.954 - 10 dot 3,4 dot 137,1 = 292,6$. $b = 292,6 \/ 7,02 approx 41,68$; $a = 137,1 - 41,68 dot 3,4 approx -4,62$. $hat(Y) = -4,62 + 41,68 X$.

c) Se estima que, por cada punto más en la calificación, las ventas aumentan en promedio unas 41,7 pólizas.

d) Con calificación 0 se venderían en promedio −4,6 pólizas: no tiene sentido, porque no hay calificaciones cercanas a 0 y las ventas no pueden ser negativas. No se interpreta.

e) $hat(Y) = -4,62 + 41,68 dot 3,4 approx 137,1$ pólizas: la recta de mínimos cuadrados pasa siempre por $(overline(X) ; overline(Y))$.

f) $sum_(i=1)^n (y_i - overline(Y))^2 = 201.121 - 10 dot 137,1^2 = 13.156,9$. $r = 292,6 \/ sqrt(7\,02 dot 13.156\,9) approx 0,963$ y $r^2 approx 0,927$. Aproximadamente el 92,7 % de la variación de las pólizas vendidas se explica por la variación de la calificación, en el modelo lineal; la relación es directa y muy fuerte.

g) No: correlación no implica causalidad. Puede haber terceras variables (experiencia previa, red de contactos, zona asignada) que influyan en la calificación y en las ventas. La calificación sirve como indicador para anticipar ventas, pero una calificación mínima debería evaluarse con otros datos y no solo con 10 productores.
]

// ======================= ACTIVIDAD 2 =======================
#actividad(titulo: [Agentes de tránsito y siniestros viales], ra: (2, 3, 4, 6), ia: "verde-claro")
#contexto[El Concejo Municipal de una ciudad santafesina evalúa aumentar la cantidad de agentes de tránsito para reducir los siniestros viales. Antes de decidir, pidió a la Secretaría de Movilidad que relevara, en ocho ciudades de tamaño similar, la cantidad promedio de agentes por turno y la cantidad de siniestros con personas lesionadas en septiembre de 2026.

#tabla(([Ciudad], ..range(1, 9).map(str)), ([Agentes por turno], ..("15", "17", "25", "27", "17", "12", "11", "22")),
   ([Siniestros], ..("17", "13", "5", "7", "7", "21", "19", "6")),
  titulo: [Agentes de tránsito por turno y siniestros viales con lesionados en ocho ciudades santafesinas de tamaño similar. Septiembre de 2026], fuente: [Secretaría de Movilidad municipal (datos ficticios).], columnas: (2.6cm,) + (1cm,) * 8)]

+ Construir el diagrama de dispersión. Respondé: ¿se observa una relación lineal? ¿De qué tipo?
+ Estimar con Excel la recta de regresión de mínimos cuadrados e interpretar la pendiente.
+ Respondé: ¿cuántos siniestros se estiman para una ciudad con 40 agentes por turno? ¿Es válida esa estimación?
+ Calcular el valor de $X$ para el que la recta corta el eje horizontal e interpretarlo.
+ Calcular e interpretar el error estándar de estimación $S_e$ y el coeficiente de determinación.
+ Construir el gráfico de residuos ($e_i$ según $hat(y)_i$). Respondé: ¿hay evidencia de que la dispersión de los errores cambie según el nivel de la variable explicada?
+ Redactar un consejo para el Concejo (no más de cinco líneas). Mencionar al menos dos variables, además de los agentes, que podrían explicar los siniestros.

#solucion[
a) Relación lineal inversa: las ciudades con más agentes tienen menos siniestros.

b) $hat(Y) = 29,39 - 0,96 X$. Se estima que, por cada agente más por turno, los siniestros con lesionados disminuyen en promedio 0,96 por mes.

c) $hat(Y) = 29,39 - 0,96 dot 40 approx -9,0$: no es válida, porque 40 agentes está fuera del rango observado (11 a 27) y da un valor imposible.

d) $X = 29,39 \/ 0,96 approx 30,6$ agentes: según la recta, con 30,6 agentes habría cero siniestros. Es una extrapolación sin sentido.

e) $S_e approx 3,38$ siniestros: los valores observados se alejan de la recta, en promedio, unos 3,4 siniestros. $r^2 approx 0,765$: el 76,5 % de la variación de los siniestros se explica por la variación de los agentes, en el modelo lineal ($r approx -0,87$).

f) Con 8 ciudades es difícil concluir; no se ve un patrón claro de abanico en los residuos (el mayor, −6,1, corresponde a una ciudad con 17 agentes).

g) La relación sugiere que más agentes se asocian con menos siniestros, pero no prueba que sean la causa: influyen el estado de las calles, la semaforización, el control de alcoholemia, el flujo de motos o la iluminación. Conviene combinar el aumento de agentes con otras medidas y evaluar el resultado con datos de la propia ciudad.
]

// ======================= ACTIVIDAD 3 =======================
#actividad(titulo: [Distancia y ausentismo en una empresa alimenticia], ra: (2, 3, 4), ia: "verde")
#contexto[Una empresa alimenticia del Parque Industrial de Sauce Viejo contrató una consultora para estudiar la relación entre la distancia del hogar al trabajo y los días de ausencia sin permiso de sus empleados. Se eligió al azar una muestra de 10 empleados y se registraron los datos de 2025.

#tabla(([Empleado], ..range(1, 11).map(str)), ([Distancia (km)], ..("1", "3", "4", "6", "8", "10", "12", "14", "14", "18")),
   ([Días de ausencia], ..("8", "5", "8", "7", "6", "3", "5", "2", "4", "2")),
  titulo: [Distancia del hogar al trabajo y días de ausencia sin permiso de 10 empleados de una empresa alimenticia de Sauce Viejo. Año 2025], fuente: [Consultora contratada por la empresa (datos ficticios).], columnas: (3.6cm,) + (0.85cm,) * 10)]

+ Construir el diagrama de dispersión. Respondé: ¿parece razonable una relación lineal?
+ Estimar la recta de regresión para estimar los días de ausencia según la distancia, e interpretar la pendiente.
+ Calcular $r$, $r^2$ y $S_e$. Respondé: ¿tiene la recta un buen ajuste a los datos?
+ Pedirle a una IA que interprete los resultados de los incisos b) y c) para la gerencia de Recursos Humanos. Verificar cada número con Excel y señalar qué corregirían o agregarían a su interpretación, en particular si habla de causas.

#solucion[
a) La nube desciende de izquierda a derecha: relación lineal inversa razonable.

b) $hat(Y) = 8,10 - 0,344 X$. Se estima que, por cada kilómetro más de distancia, los días de ausencia sin permiso disminuyen en promedio 0,34 días por año.

c) $r approx -0,84$; $r^2 approx 0,711$; $S_e approx 1,29$ días. El ajuste es aceptable: el 71,1 % de la variación de los días de ausencia se explica por la variación de la distancia, en el modelo lineal, y la recta se equivoca en promedio 1,3 días.

d) Se espera que la crítica advierta si la IA concluye que vivir lejos «hace» faltar menos: puede haber terceras variables (puesto, turno, transporte de la empresa, antigüedad). La muestra es chica (10 empleados) y la recta no debe usarse fuera del rango de 1 a 18 km.
]

// ======================= ACTIVIDAD 4 =======================
#actividad(titulo: [Motivo de elección y nivel socioeconómico], ra: (5, 6), ia: "verde-claro")
#contexto[Una cooperativa de consumo de la provincia de Santa Fe evalúa lanzar una campaña publicitaria, que tiene un costo alto. Antes de decidir, quiere saber cuál es el principal motivo por el que sus clientes eligen sus productos y si ese motivo se asocia con el nivel socioeconómico. En octubre de 2026 encuestó a 535 clientes de sus supermercados.

#tabla(([Motivo de elección], [Alto], [Medio alto], [Medio bajo], [Bajo], [Total]), ([Precio], [8], [24], [138], [108], [278]),
   ([Publicidad], [42], [121], [32], [27], [222]),
   ([Otro], [10], [5], [12], [8], [35]),
   ([Total], [60], [150], [182], [143], [535]),
  titulo: [Clientes encuestados de una cooperativa de consumo según motivo de elección de los productos, por nivel socioeconómico. Provincia de Santa Fe, octubre de 2026], fuente: [Encuesta a clientes de la cooperativa (datos ficticios).], total: true, columnas: (3.2cm, 1.6cm, 1.9cm, 1.6cm, 1.6cm, 1.4cm))]

+ Identificar las variables y su escala de medición. Respondé: ¿cuál es la variable explicativa?
+ Calcular los porcentajes adecuados para comparar y describir lo que muestran.
+ Calcular las frecuencias esperadas si no hubiera asociación. Respondé: ¿alguna es menor que 5? Si es así, proponer una agrupación de categorías que tenga sentido.
+ Calcular el coeficiente de contingencia de Pearson y $C \/ C_"máx"$, e interpretarlos.
+ Respondé, con toda la información disponible: ¿le conviene a la cooperativa invertir en la campaña publicitaria? ¿Para qué clientes?

#solucion[
a) Motivo de elección (nominal) y nivel socioeconómico (ordinal). Explicativa: el nivel socioeconómico.

b) Porcentajes por columna: en los niveles alto y medio alto predomina la publicidad (70,0 % y 80,7 %); en los niveles medio bajo y bajo, el precio (75,8 % y 75,5 %).

c) La esperada de «Otro» en el nivel alto es $35 dot 60 \/ 535 approx 3,9 < 5$. Se puede agrupar «Alto» con «Medio alto» (niveles vecinos): las esperadas quedan todas por encima de 5 (la menor, 9,4).

d) Con la tabla agrupada (3 × 3): $chi^2 approx 198,8$; $C = sqrt(198\,8 \/ (198\,8 + 535)) approx 0,52$; $C_"máx" = sqrt(2 \/ 3) approx 0,82$; $C \/ C_"máx" approx 0,64$. Hay una asociación moderada a fuerte entre el nivel socioeconómico y el motivo de elección. (Sin agrupar daría $C approx 0,53$.)

e) La publicidad pesa en los niveles alto y medio alto; para los niveles medio bajo y bajo, que son la mayoría de los clientes, el precio es lo decisivo. Una campaña publicitaria general no parece la mejor inversión: conviene orientarla a los segmentos de nivel más alto y, para el resto, trabajar sobre precios y promociones.
]

// ======================= ACTIVIDAD 5 =======================
#actividad(titulo: [Indicadores de marketing en dos países], ra: (5,), ia: "rojo")
#contexto[Una empresa de electrodomésticos con sedes en Argentina y Uruguay pidió a sus clientes que ordenaran nueve aspectos de la empresa según su importancia (1 = el más importante). La tabla muestra el orden que resultó en cada país en febrero de 2026.

#tabla(([Aspecto], [Argentina], [Uruguay]), ([Calidad del producto], [5], [7]), ([Disponibilidad de stock], [8], [8]), ([Servicio de posventa], [7], [5]),
   ([Imagen de marca], [6], [6]), ([Embalaje], [1], [1]), ([Soporte técnico], [4], [4]),
   ([Diseño del producto], [3], [2]), ([Precio], [9], [9]), ([Innovación], [2], [3]),
  titulo: [Orden de importancia de nueve aspectos de una empresa de electrodomésticos según sus clientes, por país. Febrero de 2026], fuente: [Área de marketing de la empresa (datos ficticios).], ancho: 9cm, columnas: (4.2cm, 2.2cm, 2.2cm))]

+ Respondé: ¿cómo pudo haberse obtenido el orden de importancia en cada país?
+ Elegir el coeficiente de asociación más adecuado y justificar la elección.
+ Calcular e interpretar el coeficiente elegido.
+ Respondé: ¿para qué le sirve este resultado a la gerencia de la empresa?

#solucion[
a) Por ejemplo, con una encuesta en la que cada cliente ordenó los aspectos; luego se ordenaron según el promedio o la mediana de los lugares asignados.

b) Las dos variables son ordinales (rangos): corresponde el coeficiente de Spearman.

c) $sum_(i=1)^n d_i^2 = 4 + 0 + 4 + 0 + 0 + 0 + 1 + 0 + 1 = 10$; $r_s = 1 - 6 dot 10 \/ (9 dot 80) approx 0,92$. Hay una concordancia muy alta entre el orden de importancia de los clientes de los dos países.

d) La gerencia puede diseñar una estrategia de marketing común para ambos países, con ajustes menores en calidad del producto y servicio de posventa, que es donde aparecen las diferencias.
]

// ======================= ACTIVIDAD 6 =======================
#actividad(titulo: [¿Verdadero o falso?], ra: (3, 4, 5, 6), ia: "rojo")
#contexto[Argumentar la verdad o falsedad de cada afirmación. En las afirmaciones a) y b), se usó el método de mínimos cuadrados y se obtuvo la recta $hat(Y) = 20 - 7,5 X$, con un coeficiente de determinación de 0,8464.]

+ 0,92 es el cambio promedio en $Y$ por cada aumento de una unidad en $X$.
+ Para $X = 2$, el valor estimado de $Y$ es, en promedio, 5.
+ Si el coeficiente de determinación es 0,97, el 97 % de los puntos muestrales cae sobre la recta estimada.
+ Si el coeficiente de correlación entre dos variables es 0,01, no existe ninguna relación entre ellas.
+ El error estándar de estimación se expresa en las mismas unidades que la variable explicada.
+ Los residuos de una recta de mínimos cuadrados siempre suman cero.
+ En Grano Litoral, la correlación entre los seguidores de Instagram y las ventas en pesos corrientes es 0,98. Por lo tanto, aumentar los seguidores hace crecer las ventas.
+ En la recta de las bebidas frías vendidas por Grano Litoral según la temperatura máxima, $hat(Y) = -55,8 + 2,99 X$, la ordenada al origen indica que un día de 0 °C se venden en promedio −55,8 bebidas.
+ Si el coeficiente de contingencia de Pearson entre dos atributos es 0,90, hay una alta concordancia entre ellos.
+ Para medir la asociación entre dos variables ordinales no se puede usar el coeficiente de contingencia de Pearson.

#solucion[
a) Falso: el cambio promedio es la pendiente, −7,5. 0,92 es $|r| = sqrt(0\,8464)$; como $b < 0$, $r = -0,92$.

b) Verdadero: $hat(Y) = 20 - 7,5 dot 2 = 5$.

c) Falso: $r^2$ es la proporción de la variación de $Y$ explicada por $X$, no la proporción de puntos sobre la recta.

d) Falso: $r$ mide solo relación lineal; puede haber una relación de otra forma (por ejemplo, curva).

e) Verdadero: $S_e = sqrt(sum_(i=1)^n e_i^2 \/ (n - 2))$ vuelve a las unidades de $Y$.

f) Verdadero: es una propiedad de la recta de mínimos cuadrados (pasa por $(overline(X) ; overline(Y))$).

g) Falso: correlación no implica causalidad. Las dos series crecen con el tiempo; al deflactar las ventas con el IPC, la correlación baja a 0,49.

h) Falso: no hay días cercanos a 0 °C (el rango va de 22 °C a 31 °C) y no puede haber ventas negativas; la ordenada no se interpreta.

i) Falso: $C$ no indica sentido (concordancia o discordancia), solo grado de asociación. Además, su valor máximo depende de la cantidad de categorías y es siempre menor que 1.

j) Falso: se puede usar, porque no requiere orden, pero desaprovecha la información del orden; con dos variables ordinales es preferible el coeficiente de Spearman.
]

#recurso([Datos del TP Nº 2 en planilla], "https://docs.google.com/spreadsheets/d/10Df_YQRzuYOuqVDtiEY-jetGUG-thQC3naiPXd_wvUw/edit?usp=sharing", etiqueta: ([ACCESO], [BASE DE DATOS]))[Los datos de las actividades 2 a 5, listos para trabajar en Excel. Para la actividad 4 se incluye la base de los 535 clientes, para armar la tabla de contingencia con una tabla dinámica.]
