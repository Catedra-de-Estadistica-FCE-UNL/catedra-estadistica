#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: tp.with(asignatura: "ei", numero: 2, unidad: 2, titulo: [Números índice], resolucion: false, resoluciones: "mostaza")

#consignas[
  En la Argentina, una cifra en pesos casi nunca dice nada por sí sola: para saber si unas ventas, un salario o una exportación crecieron hay que separar precios de cantidades y descontar la inflación. En este trabajo vas a construir números índice, demostrar sus propiedades y usarlos con el IPC en distintos ámbitos del trabajo del economista, y vas a cerrar con el caso Panel Bursátil Litoral de las clases. En cada actividad, empezá por preguntarte *qué cambio* se quiere medir y *respecto de qué período*.
  - El trabajo es *individual* y está pensado para unas *20 horas de trabajo autónomo*. Cada actividad indica un tiempo estimado.
  - No se entrega: se corrige en clase en la fecha del cronograma. Las dudas se suben al *Espacio Colaborativo*.
  - Registrá todos los procedimientos y argumentos. Los cálculos son un medio: lo importante es *interpretar en el contexto económico* cada índice y cada variación.
  - Cada tabla o gráfico que construyas lleva título, encabezados en contexto, unidades, período base y fuente.
  - Junto al título de cada actividad se indican los *resultados de aprendizaje* que trabaja, tal como se enuncian al comienzo del Cuaderno Interactivo de Estudio de la Unidad 2.
  - *Demostraciones para justificar.* Varias actividades presentan los pasos de una demostración: tenés que escribir, al lado de cada paso, su justificación (la definición de índice, una propiedad de los cocientes o de la sumatoria, o una propiedad ya demostrada). Otras piden ordenar pasos, detectar errores o dar contraejemplos.
  - #semaforo-ia(declaracion: [Si usás IA, anotá una breve *declaración de uso*: qué herramienta, para qué la usaste y qué verificaste por tu cuenta. Controlá siempre los resultados con una planilla de cálculo.])
]

#aviso-resoluciones()

// =================== ACTIVIDAD 1 ===================
#actividad(titulo: [¿Cuánto aumentó la máquina?], tiempo: [1 h], ra: (4,), ia: "rojo")
#contexto(para: [Una pyme textil de Esperanza evalúa si conviene comprar ahora una tejedora importada o esperar. Antes de decidir, el contador quiere saber cuánto y a qué ritmo aumentó su precio.])[
#ttl[Precio de lista de una tejedora circular importada (millones de \$ corrientes). Diciembre de cada año]
#tabla(([Año], [2020], [2021], [2022], [2023], [2024], [2025]), ([Precio], [12,0], [16,8], [28,0], [84,0], [151,2], [168,0]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left,) + (right,) * 6, columnas: (1.8cm,) + (1.6cm,) * 6)
#fuente[Cotizaciones del importador (datos ficticios).]
]
+ Calculá la variación absoluta, la relativa y la porcentual del precio de cada año respecto de 2020. Interpretá las tres para 2025. ¿Cuál permitiría comparar el aumento de la tejedora con el de un insumo que cuesta \$ 50.000?
+ Construí los índices simples del precio con base 2020 = 100 e interpretá los de 2023 y 2025. Entre 2024 y 2025, ¿cuántos puntos aumentó el índice? ¿Cuánto aumentó el precio, en porcentaje? ¿Por qué no coinciden?
+ Cambiá la base a 2023 = 100. ¿Cambia la interpretación de la evolución del precio? ¿Qué cambia?
+ El vendedor le ofrece a la pyme: «Si espera, en 2026 le bajamos el precio un 20 % y en 2027 lo subimos un 20 %: vuelve a ser el mismo». ¿Es cierto? ¿Qué es lo que cambia entre una variación y la otra?
+ Respondé con un argumento: (i) ¿cuánto vale el índice en el período base? (ii) Si en 2025 el índice de precios de la tejedora (base 2020) es 1.400 y el de un auto es 1.100, ¿la tejedora es más cara que el auto?
#solucion[
#inc[a]
#tabla(([Año], [Var. absoluta (millones de \$)], [Var. relativa], [Var. porcentual], [Índice base 2020], [Índice base 2023]),
  ([2020], [0], [0], [0 %], [100,0], [14,3]), ([2021], [4,8], [0,40], [40 %], [140,0], [20,0]), ([2022], [16,0], [1,33], [133,3 %], [233,3], [33,3]),
  ([2023], [72,0], [6,00], [600 %], [700,0], [100,0]), ([2024], [139,2], [11,60], [1.160 %], [1.260,0], [180,0]), ([2025], [156,0], [13,00], [1.300 %], [1.400,0], [200,0]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right, right, right, right), columnas: (1.2cm, 3cm, 2cm, 2.2cm, 2.2cm, 2.2cm))
En diciembre de 2025 la tejedora costaba \$ 156 millones más que en diciembre de 2020 (absoluta, en millones de pesos); su precio aumentó 13 veces el de 2020 (relativa) o, lo que es lo mismo, un 1.300 % (porcentual). Para comparar con un insumo de \$ 50.000 sirven la relativa o la porcentual, que no tienen unidades; la absoluta depende del nivel de precio de cada bien.

#inc[b] Índices en la tabla. 2023: el precio de diciembre de 2023 era 7 veces el de 2020 (aumentó 600 %). 2025: era 14 veces el de 2020 (aumentó 1.300 %). Entre 2024 y 2025 el índice subió 140 puntos, pero el precio aumentó $1400 \/ 1260 - 1 approx 11,1$ %. Los puntos son una diferencia medida en «porcentajes de 2020»; la variación porcentual se mide respecto del período de partida (2024). Solo coinciden cuando el período de partida es la base.

#inc[c] La evolución no cambia: todos los índices se dividen por el mismo número (700) y los cocientes entre años se mantienen (por ejemplo, $200 \/ 180 = 1400 \/ 1260$). Cambia la referencia: con base 2023, el 200 de 2025 se lee «el precio de 2025 es el doble del de 2023» y el 14,3 de 2020, «el precio de 2020 era el 14,3 % del de 2023».

#inc[d] No: $168 dot 0,8 dot 1,2 = 161,28$ millones, un 3,2 % menos que el precio de 2025 ($0,8 dot 1,2 = 0,96$). El 20 % de la baja se calcula sobre \$ 168 millones y el 20 % de la suba sobre \$ 134,4 millones: cambia el período que se toma como base de cada variación.

#inc[e] (i) Siempre 100 (o 1, si no se multiplica por 100), sea de precios, de cantidades o de valor, ponderado o no: es el cociente del período base consigo mismo. No vale 0. (ii) No: cada índice compara un bien consigo mismo. La tejedora aumentó más que el auto desde 2020 (14 veces contra 11 veces), pero el índice no dice nada sobre el nivel de los precios.
]

// =================== ACTIVIDAD 2 ===================
#actividad(titulo: [Tres bases para una misma serie], tiempo: [1,5 h], ra: (4, 5), ia: "rojo")
#contexto(para: [Una cámara de la construcción publica un índice del costo de los materiales. Cada vez que actualizó la base empezó una serie nueva, y un estudio de arquitectura necesita la serie completa para revisar un contrato.])[
#ttl[Índice del costo de los materiales de construcción, según la base de cada serie. Años 2016 a 2024]
#tabla(([Año], [2016], [2017], [2018], [2019], [2020], [2021], [2022], [2023], [2024]),
  ([Base 2016 = 100], [100], [125], [170], [255], [], [], [], [], []),
  ([Base 2019 = 100], [], [], [], [100], [140], [210], [399], [], []),
  ([Base 2022 = 100], [], [], [], [], [], [], [100], [300], [600]),
  filetes: true, cebra: false, inset: (x: 6pt, y: 3.6pt), alinear: (left,) + (right,) * 9, columnas: (2.8cm,) + (1.25cm,) * 9)
#fuente[Cámara de la construcción (datos ficticios).]
]
+ Completá la tabla: obtené la serie completa con cada una de las tres bases. Explicá el procedimiento que usaste.
+ ¿En qué porcentaje aumentó el costo de los materiales entre 2020 y 2024? ¿Depende de la base que uses?
+ Calculá el índice de 2020 con base 2024 = 100 e interpretalo.
+ Justificá cada paso de la demostración del procedimiento de cambio de base para un índice simple, donde $I_(t\/0)$ es el índice del período $t$ con base en el período 0 y $b$ es la nueva base.
#pasos((
  $I_(t\/b) = p_t / p_b dot 100$,
  $= (p_t \/ p_0) / (p_b \/ p_0) dot 100$,
  $= (I_(t\/0) \/ 100) / (I_(b\/0) \/ 100) dot 100$,
  $= I_(t\/0) / I_(b\/0) dot 100$,
))
5. El índice de la cámara es un índice de Laspeyres y, en cada cambio de base, también cambió la canasta de materiales. ¿Los valores que obtuviste en a) son exactamente los que se habrían obtenido con la canasta nueva? ¿Cómo se llama el procedimiento y qué supone?
#solucion[
#inc[a] Se usa un período en el que dos series conviven (2019 y 2022) y se multiplica (o divide) por el cociente entre ellas. Por ejemplo, base 2016 de 2020: $140 dot 255 \/ 100 = 357$; base 2016 de 2023: $300 dot 1017,45 \/ 100 approx 3052,4$.
#tabla(([Año], [2016], [2017], [2018], [2019], [2020], [2021], [2022], [2023], [2024]),
  ([Base 2016 = 100], [100], [125], [170], [255], [357], [535,5], [1.017,5], [3.052,4], [6.104,7]),
  ([Base 2019 = 100], [39,2], [49,0], [66,7], [100], [140], [210], [399], [1.197], [2.394]),
  ([Base 2022 = 100], [9,8], [12,3], [16,7], [25,1], [35,1], [52,6], [100], [300], [600]),
  filetes: true, cebra: false, inset: (x: 5pt, y: 3.6pt), alinear: (left,) + (right,) * 9, columnas: (2.6cm,) + (1.3cm,) * 9, tam: 8.5pt)

#inc[b] Con base 2019: $2394 \/ 140 = 17,1$, un aumento de 1.610 %. No depende de la base: con base 2016, $6104,7 \/ 357 = 17,1$; con base 2022, $600 \/ 35,09 approx 17,1$. Todas las series son proporcionales.

#inc[c] $I_(2020\/2024) = 140 \/ 2394 dot 100 approx 5,85$: el costo de los materiales en 2020 era el 5,85 % del de 2024 (en 2024 era 17,1 veces el de 2020).

#inc[d] (1) Definición de índice simple con base $b$. (2) Se dividen el numerador y el denominador por $p_0 > 0$ (el cociente no cambia). (3) Definición de índice simple con base 0: $p_t \/ p_0 = I_(t\/0) \/ 100$. (4) Se simplifica el factor 100 del numerador y del denominador. Es la propiedad de circularidad aplicada a los períodos $b$, 0 y $t$.

#inc[e] No necesariamente. Para un índice simple, el cambio de base es exacto. Para un Laspeyres con canastas distintas se trata de un *empalme*: supone que entre dos períodos las dos canastas varían en la misma proporción que en el período de enlace. Como Laspeyres no cumple la circularidad, el resultado es una aproximación; recalcularlo exigiría los precios de todos los años con una sola canasta.
]

// =================== ACTIVIDAD 3 ===================
#actividad(titulo: [El desayuno del comedor universitario], tiempo: [1,5 h], ra: (4,), ia: "rojo")
#contexto(para: [El comedor universitario debe justificar ante el Consejo cuánto aumentar el precio del desayuno de 2026. El área de compras propone un índice con cuatro insumos.])[
#ttl[Precio promedio y cantidad mensual comprada de los insumos del desayuno. Diciembre de 2024 y de 2025]
#tabla(([Insumo], [Unidad], [Precio 2024 (\$)], [Precio 2025 (\$)], [Cantidad mensual 2024]),
  ([Café], [kg], [18.000], [27.000], [40 kg]), ([Leche], [litro], [1.200], [1.380], [600 litros]),
  ([Pan], [kg], [2.500], [3.000], [300 kg]), ([Medialunas], [docena], [6.000], [7.200], [250 docenas]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, left, right, right, right), columnas: (2.4cm, 1.8cm, 2.6cm, 2.6cm, 3.4cm))
#fuente[Área de compras del comedor (datos ficticios).]
]
+ Calculá el índice simple de precio de cada insumo (base 2024 = 100). ¿Cuál aumentó más?
+ Calculá el índice agregativo simple (Bradstreet-Dutot) y la media aritmética de los índices simples (Sauerbeck). Interpretá cada uno.
+ *Contraejemplo.* El proveedor empieza a cotizar el café por paquete de 250 g (\$ 4.500 y \$ 6.750). Recalculá los dos índices de b). ¿Cuál cambió? ¿Qué propiedad no cumple?
+ Calculá el índice de precios de Laspeyres con las cantidades de 2024, primero con el café en kg y después en paquetes de 250 g (160 paquetes). ¿Qué observás? ¿Qué peso tiene cada insumo?
+ ¿Qué índice le recomendarías al comedor para fundamentar el aumento del desayuno? Argumentá.
#solucion[
#inc[a] Café 150; leche 115; pan 120; medialunas 120. El que más aumentó es el café (50 %).

#inc[b] Agregativo simple: $(27.000 + 1.380 + 3.000 + 7.200) \/ (18.000 + 1.200 + 2.500 + 6.000) dot 100 = 38.580 \/ 27.700 dot 100 approx 139,3$: la suma de los precios aumentó 39,3 %. Sauerbeck: $(150 + 115 + 120 + 120) \/ 4 = 126,25$: en promedio, los precios de los insumos aumentaron 26,25 %, con el mismo peso para cada uno.

#inc[c] El agregativo simple pasa a $(6.750 + 1.380 + 3.000 + 7.200) \/ (4.500 + 1.200 + 2.500 + 6.000) dot 100 = 18.330 \/ 14.200 dot 100 approx 129,1$. Sauerbeck no cambia, porque el índice simple del café sigue siendo 150. El agregativo simple no cumple la *conmensurabilidad*: depende de las unidades de medida, porque suma precios de bienes distintos; el producto con precio por unidad más alto (el café por kg) domina.

#inc[d] $L = sum p_25 q_24 \/ sum p_24 q_24 dot 100 = 4.608.000 \/ 3.690.000 dot 100 approx 124,9$ con el café en kg; en paquetes, $27.000 dot 40 = 6.750 dot 160$ y $18.000 dot 40 = 4.500 dot 160$: el resultado es el mismo. El índice de Laspeyres no depende de las unidades, porque cada término es un gasto ($p dot q$). Pesos (gasto de 2024): medialunas 40,7 %; pan 20,3 %; café 19,5 %; leche 19,5 %.

#inc[e] El de Laspeyres: pondera cada insumo por lo que el comedor gasta en él, no depende de las unidades y usa cantidades que ya se conocen. El costo de los insumos del desayuno aumentó aproximadamente 24,9 %. Sauerbeck le da al café el mismo peso que a las medialunas, aunque en ellas se gasta el doble.
]

// =================== ACTIVIDAD 4 ===================
#actividad(titulo: [Las exportaciones de una cooperativa agrícola], tiempo: [2 h], ra: (4,), ia: "verde-claro")
#contexto(para: [Una cooperativa agrícola del centro-norte santafesino debe explicar a sus asociados por qué el valor exportado cayó en 2024 y 2025, si cosecharon y vendieron más.])[
#ttl[Precio FOB (US\$ por tonelada) y cantidad exportada (miles de toneladas) por la cooperativa, según grano. Años 2023 a 2025]
#tabla(([Grano], [$p$ 2023], [$p$ 2024], [$p$ 2025], [$q$ 2023], [$q$ 2024], [$q$ 2025]),
  ([Trigo], [290], [235], [245], [60], [95], [110]), ([Maíz], [230], [185], [190], [120], [150], [140]),
  ([Soja], [480], [390], [360], [150], [140], [120]), ([Girasol], [420], [360], [400], [30], [35], [45]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left,) + (right,) * 6, columnas: (2.2cm,) + (1.6cm,) * 6)
#fuente[Registros de la cooperativa (datos ficticios).]
]
+ Calculá los índices de precios de Laspeyres, Paasche y Fisher de 2024 y 2025 con base 2023 = 100. Interpretá los de 2025.
+ Calculá los índices de cantidad de Laspeyres, Paasche y Fisher de 2024 y 2025 e interpretalos.
+ Calculá el índice de valor de 2025. Verificá que $F^P dot F^Q \/ 100$ y $L^P dot P^Q \/ 100$ lo reproducen y que $L^P dot L^Q \/ 100$ no. ¿Cuánto de la caída del valor exportado se debe a los precios y cuánto a las cantidades?
+ En 2025, ¿por qué el índice de Paasche de precios supera al de Laspeyres? Relacioná la respuesta con los granos cuyo precio cayó menos y las cantidades que exportó la cooperativa. ¿Pasaría lo mismo con la canasta de un consumidor?
+ Con una planilla de cálculo (con o sin IA), armá la tabla de cálculos y un gráfico que muestre los índices de precio, cantidad y valor. Redactá un párrafo de cinco líneas para los asociados.
#solucion[
#inc[a] Sumas (miles de US\$): $sum p_23 q_23 = 129.600$; $sum p_24 q_23 = 105.600$; $sum p_25 q_23 = 103.500$; $sum p_24 q_24 = 117.275$; $sum p_23 q_24 = 143.950$; $sum p_25 q_25 = 114.750$; $sum p_23 q_25 = 140.600$.
#tabla(([Año], [$L^P$], [$P^P$], [$F^P$], [$L^Q$], [$P^Q$], [$F^Q$], [$V$]),
  ([2024], [81,5], [81,5], [81,5], [111,1], [111,1], [111,1], [90,5]),
  ([2025], [79,9], [81,6], [80,7], [108,5], [110,9], [109,7], [88,5]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left,) + (right,) * 7, columnas: (1.4cm,) + (1.5cm,) * 7)
2025: con la canasta exportada en 2023, los precios cayeron 20,1 % (Laspeyres); con la de 2025, 18,4 % (Paasche); Fisher, 19,3 %.

#inc[b] En 2025, el volumen exportado, valuado a precios de 2023, aumentó 8,5 % (Laspeyres); a precios de 2025, 10,9 % (Paasche); Fisher, 9,7 %. En 2024 los tres dan 11,1 %.

#inc[c] $V_2025 = 114.750 \/ 129.600 dot 100 approx 88,5$. $F^P dot F^Q \/ 100 = 80,73 dot 109,67 \/ 100 approx 88,5$; $L^P dot P^Q \/ 100 = 79,86 dot 110,87 \/ 100 approx 88,5$; en cambio, $L^P dot L^Q \/ 100 = 79,86 dot 108,49 \/ 100 approx 86,6$. El valor exportado cayó 11,5 % porque los precios cayeron cerca de 19 % y el volumen creció cerca de 10 %: la caída de precios más que compensó el aumento de las cantidades.

#inc[d] Los granos cuyo precio cayó menos (girasol: índice 95,2; trigo: 84,5) son los que más aumentaron sus toneladas (girasol: 150; trigo: 183,3), y la soja, cuyo precio cayó 25 %, bajó su volumen a 80. Paasche usa las cantidades de 2025, que dan más peso a los granos cuyo precio cayó menos. Un productor vende más de lo que se encareció relativamente: precios y cantidades se mueven en el mismo sentido y $P > L$. En la canasta de un consumidor suele pasar lo contrario: compra menos de lo que se encareció (sustitución) y $L > P$.

#inc[e] Ejemplo: «En 2025 la cooperativa exportó cerca de un 10 % más de toneladas que en 2023, pero los precios internacionales de los granos cayeron alrededor de 19 %, sobre todo el de la soja. Por eso el valor exportado, en dólares, fue 11,5 % menor. El aumento del volumen, impulsado por el trigo y el girasol, amortiguó la caída». El gráfico: barras agrupadas por año o líneas para los índices de precio, cantidad y valor, con la base marcada.
]

// =================== ACTIVIDAD 5 ===================
#actividad(titulo: [Demostraciones sobre los índices ponderados], tiempo: [2 h], ra: (4,), ia: "rojo")
#contexto(para: [Las propiedades de los índices ponderados explican por qué se eligen en la práctica (el IPC es un Laspeyres) y qué errores hay que evitar al usarlos.])[
Notación: $p_(i 0)$ y $q_(i 0)$ son el precio y la cantidad del bien $i$ en el período base; $p_(i t)$ y $q_(i t)$, en el período $t$; $I_i = p_(i t) \/ p_(i 0) dot 100$ es su índice simple de precio.
]
+ Justificá cada paso de la demostración de que el índice de Laspeyres es un promedio de los índices simples ponderado por el gasto del período base. Después, comprobalo con los datos de 2025 de la Actividad 4.
#pasos((
  $L^P = (sum_i p_(i t) q_(i 0)) / (sum_i p_(i 0) q_(i 0)) dot 100 = (sum_i (p_(i t) / p_(i 0)) p_(i 0) q_(i 0)) / (sum_i p_(i 0) q_(i 0)) dot 100$,
  $= sum_i (p_(i t) / p_(i 0) dot 100) dot (p_(i 0) q_(i 0)) / (sum_j p_(j 0) q_(j 0))$,
  $= sum_i w_i I_i quad "con" quad w_i = (p_(i 0) q_(i 0)) / (sum_j p_(j 0) q_(j 0))$,
  $w_i > 0 quad "y" quad sum_i w_i = 1$,
))
2. *Proporcionalidad.* Demostrá que, si todos los precios se multiplican por la misma constante $k > 0$ entre el período base y el período $t$, los índices de Laspeyres, Paasche y Fisher valen $100 k$.
+ Los siguientes pasos demuestran que el índice de Fisher cumple la reversión de factores ($F^P dot F^Q \/ 100 = V$), pero están desordenados. Ordenalos y justificá cada uno.
    #tabla(none,
      ([(B)], [$display(F^P dot F^Q / 100 = sqrt(L^P dot P^P) dot sqrt(L^Q dot P^Q) / 100)$]),
      ([(A)], [$display(= sqrt((sum p_t q_0 dot sum p_t q_t dot sum p_0 q_t dot sum p_t q_t) / (sum p_0 q_0 dot sum p_0 q_t dot sum p_0 q_0 dot sum p_t q_0)) dot 100)$]),
      ([(D)], [$display(= sqrt(L^P dot P^P dot L^Q dot P^Q) / 100)$]),
      ([(C)], [$display(= (sum p_t q_t) / (sum p_0 q_0) dot 100 = V)$]),
      filetes: true, cebra: false, inset: (x: 7pt, y: 5pt), alinear: (left, left), columnas: (1cm, 1fr), ancho: 100%)
+ *Verdadero o falso.* «El índice de Laspeyres cumple la circularidad: $L_(2\/0) = L_(1\/0) dot L_(2\/1) \/ 100$». Comprobalo con dos bienes: en el período 0, ambos cuestan \$ 1 y se compra 1 unidad de cada uno; en el período 1, A cuesta \$ 2 y B \$ 1, y se compran 1 unidad de A y 3 de B; en el período 2, ambos cuestan \$ 2.
+ *Verdadero o falso.* «El índice de precios de Laspeyres no depende de las unidades en que se mide cada bien». Si es verdadero, demostralo; si es falso, da un contraejemplo.
#solucion[
#inc[a] (1) Definición de Laspeyres; se multiplica y divide cada término del numerador por $p_(i 0) > 0$. (2) El denominador no depende de $i$: sale como constante y el factor 100 entra en la sumatoria (linealidad). (3) Definición de índice simple y de $w_i$ (participación del bien $i$ en el gasto del período base). (4) Los gastos son positivos y la suma de las participaciones es el total sobre el total. Con la Actividad 4: $w = (0,134; 0,213; 0,556; 0,097)$ para trigo, maíz, soja y girasol, y $L^P_2025 = 0,134 dot 84,48 + 0,213 dot 82,61 + 0,556 dot 75,00 + 0,097 dot 95,24 approx 79,9$.

#inc[b] Si $p_(i t) = k p_(i 0)$ para todo $i$: $L^P = sum k p_(i 0) q_(i 0) \/ sum p_(i 0) q_(i 0) dot 100 = 100 k$ (la constante sale de la sumatoria y se simplifica); $P^P = sum k p_(i 0) q_(i t) \/ sum p_(i 0) q_(i t) dot 100 = 100 k$; $F^P = sqrt(100 k dot 100 k) = 100 k$. Con el resultado de a): $L = sum w_i (100 k) = 100 k sum w_i = 100 k$.

#inc[c] Orden: B, D, A, C. (B) Definición de Fisher de precio y de cantidad. (D) Producto de raíces cuadradas de números positivos. (A) Definiciones de $L^P$, $P^P$, $L^Q$ y $P^Q$ como cocientes de sumas (los cuatro factores 100 salen de la raíz como $100^2$ y queda un 100). (C) Se simplifican $sum p_t q_0$ y $sum p_0 q_t$, y queda la raíz de un cuadrado de un número positivo.

#inc[d]#vf("F") $L_(1\/0) = (2 dot 1 + 1 dot 1) \/ (1 + 1) dot 100 = 150$; $L_(2\/1) = (2 dot 1 + 2 dot 3) \/ (2 dot 1 + 1 dot 3) dot 100 = 160$; $L_(2\/0) = (2 + 2) \/ 2 dot 100 = 200$. Pero $150 dot 160 \/ 100 = 240 != 200$: cada eslabón usa una canasta distinta. Por eso, cuando se cambia la canasta, hay que empalmar.

#inc[e]#vf("V") Si el bien $i$ se mide en otra unidad, su precio pasa a ser $c p_(i)$ y su cantidad $q_(i) \/ c$ (con $c > 0$) en todos los períodos. Los productos $c p_(i t) dot q_(i 0) \/ c = p_(i t) q_(i 0)$ y $c p_(i 0) dot q_(i 0) \/ c = p_(i 0) q_(i 0)$ no cambian, y el índice tampoco: cada término es un gasto, que no depende de la unidad.
]

// =================== ACTIVIDAD 6 ===================
#actividad(titulo: [¿Sumar o multiplicar las inflaciones?], tiempo: [1,5 h], ra: (5,), ia: "rojo")
#contexto(para: [Un sindicato prepara la paritaria de 2026 y necesita la inflación acumulada de los últimos años para comparar con los aumentos salariales.])[
#ttl[IPC nacional, nivel general (base diciembre 2016 = 100) e inflación anual (%). Diciembre de cada año]
#tabla(([Año], [2019], [2020], [2021], [2022], [2023], [2024], [2025]),
  ([IPC de diciembre], [283,3], [385,6], [581,8], [1.133,4], [3.529,5], [7.687,2], [10.108,7]),
  ([Inflación anual (%)], [53,8], [36,1], [50,9], [94,8], [211,4], [117,8], [31,5]),
  filetes: true, cebra: false, inset: (x: 6pt, y: 3.6pt), alinear: (left,) + (right,) * 7, columnas: (3.2cm,) + (1.5cm,) * 7)
#fuente[INDEC. El nivel está calculado encadenando las variaciones diciembre-diciembre (hoja Macro del Panel Bursátil Litoral).]
]
+ Un delegado afirma: «Entre diciembre de 2022 y diciembre de 2025 la inflación fue $211,4 + 117,8 + 31,5 = 360,7$ %». Calculá la inflación acumulada correcta con el IPC y con las tasas anuales. ¿Por qué la suma subestima?
+ Justificá cada paso de la demostración de que la inflación acumulada se obtiene multiplicando los factores $(1 + pi_t)$.
#pasos((
  $1 + pi_(0, T) = I_T / I_0$,
  $= I_1 / I_0 dot I_2 / I_1 dot dots dot I_T / I_(T - 1)$,
  $= (1 + pi_1)(1 + pi_2) dots (1 + pi_T)$,
))
3. ¿Qué inflación anual constante habría producido la misma inflación acumulada entre 2022 y 2025? ¿Qué medida de posición de la Unidad 1 corresponde? En 2025 la inflación fue 31,5 %: ¿cuál fue la inflación mensual promedio? ¿Por qué no es $31,5 \/ 12$?
+ A efectos de este inciso, suponé que la inflación acumulada de un año fue 140 % y la del primer semestre, 60 %. ¿Cuál fue la inflación del segundo semestre?
+ Cambiá la base del IPC a diciembre 2019 = 100. ¿Cuánto vale el poder adquisitivo de \$ 1 de diciembre de 2025, medido en pesos de diciembre de 2019? Interpretá.
#solucion[
#inc[a] Con el IPC: $10.108,7 \/ 1.133,4 approx 8,919$: los precios aumentaron 791,9 %. Con las tasas: $(1 + 2,114)(1 + 1,178)(1 + 0,315) = 3,114 dot 2,178 dot 1,315 approx 8,919$. La suma subestima porque cada inflación se calcula sobre un nivel de precios que ya incluye las anteriores (interés compuesto): la de 2024 se aplica sobre precios que ya se habían triplicado en 2023.

#inc[b] (1) Definición de variación relativa del IPC entre 0 y $T$. (2) Se multiplica y divide por los índices intermedios $I_1, dots, I_(T-1)$, todos positivos (o propiedad de circularidad encadenada). (3) Definición de inflación de cada período: $I_t \/ I_(t-1) = 1 + pi_t$.

#inc[c] $root(3, "8,919") - 1 approx 1,074$: una inflación de 107,4 % anual durante tres años. Es la *media geométrica* de los factores $1 + pi_t$. Mensual de 2025: $root(12, "1,315") - 1 approx 0,0231$, un 2,31 % mensual. $31,5 \/ 12 = 2,63$ % sería correcto si las tasas se sumaran; con 2,63 % mensual compuesto, la inflación anual sería $"1,0263"^12 - 1 approx 36,5$ %.

#inc[d] $(1 + 1,40) = (1 + 0,60)(1 + pi_2)$, de donde $1 + pi_2 = 2,40 \/ 1,60 = 1,5$: la inflación del segundo semestre fue 50 % (no $140 - 60 = 80$ %).

#inc[e] Nueva serie (dividiendo por 283,3 y multiplicando por 100): 100; 136,1; 205,4; 400,1; 1.245,9; 2.713,4; 3.568,2. El poder adquisitivo de \$ 1 de diciembre de 2025 es $100 \/ 3.568,2 approx 0,028$ pesos de diciembre de 2019: con un peso de 2025 se compra el 2,8 % de lo que se compraba con un peso de 2019 (el poder adquisitivo del peso cayó 97,2 %). Es la inversa del índice de precios.
]

// =================== ACTIVIDAD 7 ===================
#actividad(titulo: [¿Le ganó el salario a la inflación?], tiempo: [1,5 h], ra: (5,), ia: "verde-claro")
#contexto(para: [El mismo sindicato quiere mostrar en la mesa paritaria qué pasó con el poder adquisitivo del salario básico de convenio desde 2019.])[
#ttl[Salario básico de convenio de un empleado administrativo (\$ corrientes). Diciembre de cada año]
#tabla(([Año], [2019], [2020], [2021], [2022], [2023], [2024], [2025]),
  ([Salario básico], [45.000], [58.000], [88.000], [170.000], [450.000], [1.050.000], [1.380.000]),
  filetes: true, cebra: false, inset: (x: 6pt, y: 3.6pt), alinear: (left,) + (right,) * 7, columnas: (2.8cm,) + (1.65cm,) * 7)
#fuente[Escalas del convenio (datos ficticios). Para el IPC, usá la tabla de la Actividad 6.]
]
+ Expresá el salario de cada año en pesos de diciembre de 2025 y calculá la variación real de cada año respecto del anterior. Representá el salario real en un gráfico adecuado e interpretá.
+ Construí el índice del salario nominal y el índice del salario real, base 2019 = 100. Justificá por qué el índice real es el cociente entre el índice nominal y el índice del IPC (multiplicado por 100).
+ ¿Cuánto debería haber sido el salario de diciembre de 2025 para tener el mismo poder adquisitivo que en diciembre de 2019?
+ Otro delegado expresa los salarios en pesos de 2019 y obtiene números mucho más chicos. ¿Cambian las variaciones reales y las conclusiones? Justificá.
#solucion[
#inc[a]
#tabla(([Año], [2019], [2020], [2021], [2022], [2023], [2024], [2025]),
  ([Salario en \$ de dic. 2025], [1.605.688], [1.520.499], [1.528.989], [1.516.216], [1.288.827], [1.380.754], [1.380.000]),
  ([Var. real anual], [], [−5,3 %], [+0,6 %], [−0,8 %], [−15,0 %], [+7,1 %], [−0,1 %]),
  ([Índice nominal], [100], [128,9], [195,6], [377,8], [1.000,0], [2.333,3], [3.066,7]),
  ([Índice del IPC], [100], [136,1], [205,4], [400,1], [1.245,9], [2.713,4], [3.568,2]),
  ([Índice real], [100], [94,7], [95,2], [94,4], [80,3], [86,0], [85,9]),
  filetes: true, cebra: false, inset: (x: 4pt, y: 3.6pt), alinear: (left,) + (right,) * 7, columnas: (3cm,) + (1.55cm,) * 7, tam: 8.5pt)
Salario real $= "salario"_t dot "IPC"_"dic 25" \/ "IPC"_t$. Corresponde un gráfico de líneas (serie de tiempo).
#grafico([Índice del salario básico real de convenio (base 2019 = 100). Diciembre de cada año], lineas(("2019", "2020", "2021", "2022", "2023", "2024", "2025"), (100, 94.7, 95.2, 94.4, 80.3, 86.0, 85.9), min: 70, max: 105, paso: 5), [Escalas del convenio (datos ficticios) e IPC del INDEC.])
El salario perdió poder adquisitivo en casi todo el período: la caída más fuerte fue en 2023 (−15 %); en 2024 recuperó parte, pero en diciembre de 2025 compraba 14,1 % menos que en diciembre de 2019.

#inc[b] Índices en la tabla. $I^"real"_t = ("salario"_t \/ "IPC"_t) \/ ("salario"_0 \/ "IPC"_0) dot 100 = ("salario"_t \/ "salario"_0) \/ ("IPC"_t \/ "IPC"_0) dot 100 = (I^"nominal"_t \/ 100) \/ (I^"IPC"_t \/ 100) dot 100$: definición de índice simple del salario real, reordenamiento de cocientes y definición de índice simple. Por ejemplo, $3.066,7 \/ 3.568,2 dot 100 approx 85,9$.

#inc[c] $45.000 dot 10.108,7 \/ 283,3 approx 1.605.688$ pesos: el salario de 2025 debería haber sido 16,4 % más alto ($1.605.688 \/ 1.380.000 approx 1,164$).

#inc[d] No. Expresar en pesos de 2019 en lugar de pesos de 2025 es multiplicar toda la serie real por la constante $283,3 \/ 10.108,7$: los cocientes entre años, y por lo tanto las variaciones reales y el índice real, no cambian. Solo cambia la unidad de medida (pesos de qué fecha).
]

// =================== ACTIVIDAD 8 ===================
#actividad(titulo: [Actualizar montos en un estudio contable], tiempo: [1,5 h], ra: (5,), ia: "rojo")
#contexto(para: [Un estudio contable de Rafaela prepara los estados contables de 2025 de sus clientes y tiene que expresar montos de distintas fechas en moneda de cierre.])[
Usá el IPC de la Actividad 6 y, cuando haga falta, el IPC promedio de cada año: 5.208,8 en 2024 y 8.815,2 en 2025 (hoja Macro del Panel Bursátil Litoral).
]
+ Una pyme compró un rodado en diciembre de 2021 por \$ 6.500.000. Expresá el valor de origen en moneda de diciembre de 2025. ¿Qué índice corresponde y por qué?
+ Las normas contables exigen el ajuste por inflación cuando la inflación acumulada de tres años alcanza o supera el 100 %. ¿Se cumple la condición en el cierre de 2024? ¿Y en el de 2025?
+ Las ventas de otro cliente fueron \$ 70 millones en 2024 y \$ 120 millones en 2025. Calculá la variación real deflactando con el IPC promedio y con el IPC de diciembre. ¿Cuál es correcta? ¿Por qué la diferencia es tan grande?
+ Un contrato de alquiler comercial de \$ 800.000 mensuales en diciembre de 2024 se actualiza anualmente por IPC. ¿Cuál es el alquiler de diciembre de 2025? ¿Cuánto vale el alquiler de diciembre de 2025 en pesos de diciembre de 2024?
#solucion[
#inc[a] $6.500.000 dot 10.108,7 \/ 581,8 approx 112.936.662$ pesos de diciembre de 2025 (el coeficiente es 17,37). Se usa el IPC de diciembre porque el rodado se compró en diciembre y el monto actualizado es un stock al 31/12/2025.

#inc[b] Cierre 2024 (dic. 2021 a dic. 2024): $7.687,2 \/ 581,8 - 1 approx 12,21$, es decir, 1.221 %. Cierre 2025 (dic. 2022 a dic. 2025): $10.108,7 \/ 1.133,4 - 1 approx 7,92$, es decir, 792 %. En los dos casos se cumple con holgura.

#inc[c] Variación nominal: $120 \/ 70 - 1 approx 71,4$ %. Con el IPC promedio: $1,714 \/ (8.815,2 \/ 5.208,8) - 1 = 1,714 \/ 1,692 - 1 approx 1,3$ %. Con el de diciembre: $1,714 \/ 1,315 - 1 approx 30,4$ %. Es correcta la primera: las ventas son un flujo que se genera a lo largo de todo el año, a los precios de cada mes, y el deflactor tiene que reflejar el nivel promedio de precios del año. La diferencia es grande porque en 2024 la inflación fue muy alta en los primeros meses: el IPC promedio de 2025 es 69 % mayor que el de 2024, aunque entre diciembres la suba fue 31,5 %.

#inc[d] $800.000 dot 1,315 = 1.052.000$ pesos. En pesos de diciembre de 2024 vale $1.052.000 \/ 1,315 = 800.000$: actualizar por IPC mantiene el poder adquisitivo del alquiler (su variación real es cero).
]

// =================== ACTIVIDAD 9 ===================
#actividad(titulo: [El sector de telecomunicaciones del panel], tiempo: [2,5 h], ra: (4, 5, 8), ia: "verde-claro")
#contexto(para: [Volvemos al caso de las clases: el comité del fondo regional le pide a Litoral Inversiones que evalúe el sector de telecomunicaciones y tecnología antes de decidir si lo incluye en la cartera.])[
#ttl[Ventas (millones de \$ corrientes) y empleados de las empresas del sector 7 del panel. Años 2019, 2023 y 2025]
#tabla(([Empresa], [Ventas 2019], [Ventas 2023], [Ventas 2025], [Empleados 2019], [Empleados 2025]),
  ([Cablevisión Setúbal S.A.], [25.388,0], [325.340,1], [1.541.721,0], [4.512], [6.826]),
  ([Conectividad del Sur S.A.], [18.428,1], [154.987,7], [629.770,4], [2.159], [1.923]),
  ([Software del Plata S.A.], [115.329,9], [835.872,3], [4.066.523,3], [8.309], [5.260]),
  ([Telecom Austral S.A.], [6.019,9], [58.147,0], [278.270,3], [903], [1.385]),
  ([Sector], [165.165,9], [1.374.347,1], [6.516.285,0], [15.883], [15.394]),
  filetes: true, cebra: false, inset: (x: 6pt, y: 3.6pt), total: true, alinear: (left,) + (right,) * 5, columnas: (4.2cm, 2cm, 2.1cm, 2.2cm, 1.9cm, 1.9cm), tam: 9pt)
#fuente[Panel Bursátil Litoral, hoja Empresas (datos simulados). IPC promedio (hoja Macro): 228,4 en 2019; 2.000,1 en 2023 y 8.815,2 en 2025.] \
Un analista le pidió a una IA un resumen y obtuvo: _«Software del Plata es la empresa del sector que más creció entre 2019 y 2025: sus ventas aumentaron \$ 3,95 billones, más del doble que cualquier otra. El sector creció 3.845 %, el promedio de sus empresas»._
]
+ Calculá el índice de ventas nominales de cada empresa (base 2019 = 100) y el del sector. Verificá que el índice del sector es un promedio de los índices de las empresas ponderado por su participación en las ventas de 2019. ¿Por qué no coincide con el promedio simple?
+ Deflactá con el IPC promedio y obtené el índice de ventas reales de cada empresa y del sector. ¿Qué empresas le ganaron a la inflación entre 2019 y 2025? Representá las variaciones reales en un gráfico adecuado.
+ Repetí el cálculo de las ventas reales con base 2023. ¿Cambia la conclusión sobre Software del Plata? ¿Cuál de las dos lecturas es correcta?
+ Calculá el índice de ventas reales por empleado de cada empresa (base 2019 = 100) y justificá por qué es el cociente de dos índices. Interpretá los casos de Software del Plata y de Telecom Austral.
+ Auditá el resumen de la IA: señalá cada error y reescribilo en cinco líneas para el comité.
#solucion[
#inc[a] Deflactores: $8.815,2 \/ 228,4 approx 38,595$ (2019-2025) y $8.815,2 \/ 2.000,1 approx 4,407$ (2023-2025).
#tabla(([Empresa], [Peso 2019], [Índice nominal], [Índice real], [Real base 2023], [Índice empleados], [Real por empleado]),
  ([Cablevisión Setúbal], [15,4 %], [6.072,6], [157,3], [107,5], [151,3], [104,0]),
  ([Conectividad del Sur], [11,2 %], [3.417,4], [88,5], [92,2], [89,1], [99,4]),
  ([Software del Plata], [69,8 %], [3.526,0], [91,4], [110,4], [63,3], [144,3]),
  ([Telecom Austral], [3,6 %], [4.622,5], [119,8], [108,6], [153,4], [78,1]),
  ([Sector], [100 %], [3.945,3], [102,2], [107,6], [96,9], [105,5]),
  filetes: true, cebra: false, inset: (x: 5pt, y: 3.6pt), total: true, alinear: (left,) + (right,) * 6, columnas: (3.3cm, 1.6cm, 1.9cm, 1.7cm, 1.9cm, 1.9cm, 1.9cm), tam: 8.5pt)
Sector: $6.516.285,0 \/ 165.165,9 dot 100 approx 3.945,3 = 0,154 dot 6.072,6 + 0,112 dot 3.417,4 + 0,698 dot 3.526,0 + 0,036 dot 4.622,5$. Es un Laspeyres de empresas: el total es un promedio de relativos ponderado por el período base (la misma demostración de la Actividad 5). El promedio simple (4.409,6) le da a Telecom Austral, que vendía el 3,6 % del sector, el mismo peso que a Software del Plata, que vendía el 69,8 %.

#inc[b] Índice real = índice nominal / 38,595. Le ganaron a la inflación Cablevisión Setúbal (+57,3 %) y Telecom Austral (+19,8 %); perdieron Conectividad del Sur (−11,5 %) y Software del Plata (−8,6 %). El sector creció apenas 2,2 % real, arrastrado por el peso de Software del Plata.
#grafico([Variación real de las ventas de las empresas del sector 7 (%). 2025 respecto de 2019], bidireccional(("Cablevisión Setúbal", "Conectividad del Sur", "Software del Plata", "Telecom Austral", "Sector"), (57.3, -11.5, -8.6, 19.8, 2.2), rotulo: 3.2cm), [Panel Bursátil Litoral, hojas Empresas y Macro (deflactado con el IPC promedio).])

#inc[c] Con base 2023, Software del Plata creció 10,4 % real ($486,5 \/ 4,407$), y es la que más creció desde 2023. Las dos lecturas son correctas, pero responden preguntas distintas: desde 2023, el peor año, se recuperó; quien la eligió en 2019 todavía no recuperó el nivel real de ventas. Un informe tiene que justificar el período base que elige.

#inc[d] Ventas reales por empleado $= (V_t \/ "IPC"_t \/ E_t) \/ (V_0 \/ "IPC"_0 \/ E_0) dot 100 = I^"real" \/ I^E dot 100$ (el índice simple de un cociente es el cociente de los índices simples, por la definición y el reordenamiento de cocientes). Software del Plata vende 8,6 % menos en términos reales, pero con 36,7 % menos empleados: cada empleado vende 44,3 % más. Telecom Austral creció 19,8 % real, pero aumentó su dotación 53,4 %: cada empleado vende 21,9 % menos.

#inc[e] Errores: (1) compara variaciones absolutas en pesos corrientes: Software del Plata aumentó más pesos porque es la más grande, no porque haya crecido más (en relativo, la que más creció fue Cablevisión Setúbal); (2) la variación del sector es 3.845,3 % (índice 3.945,3; confunde puntos con variación), y no es el promedio simple de las empresas, sino el ponderado por las ventas de 2019; (3) no descuenta la inflación: en términos reales el sector creció 2,2 % y Software del Plata cayó 8,6 %. Reescritura posible: «Entre 2019 y 2025 las ventas del sector crecieron 2,2 % en términos reales. Las de Cablevisión Setúbal y Telecom Austral le ganaron a la inflación (+57,3 % y +19,8 %), y las de Software del Plata, que vende el 62 % del sector, cayeron 8,6 %, aunque se recuperaron 10,4 % desde 2023 y aumentaron mucho sus ventas por empleado».
]

// =================== ACTIVIDAD 10 ===================
#actividad(titulo: [La aceitera después de la sequía], tiempo: [2,5 h], ra: (4, 5), ia: "verde-claro")
#contexto(para: [En las clases se analizó Aceitera Esperanza S.A. con base 2019. El comité quiere saber cómo le fue desde 2023, el año de la sequía, para decidir si la incorpora a la cartera.])[
#ttl[Precio promedio de venta (\$ por tonelada) y cantidad vendida (toneladas) de Aceitera Esperanza S.A., por producto. Años 2023 y 2025]
#tabla(([Producto], [Precio 2023], [Precio 2025], [Cantidad 2023], [Cantidad 2025]),
  ([Harina de soja], [2.127.500], [5.682.400], [408.800], [607.400]),
  ([Aceite de soja], [6.222.400], [23.362.000], [97.000], [133.800]),
  ([Harina de trigo], [1.307.700], [3.676.800], [93.800], [100.000]),
  ([Arroz elaborado], [3.673.000], [11.798.000], [35.400], [41.400]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left,) + (right,) * 4, columnas: (3.2cm, 2.4cm, 2.4cm, 2.4cm, 2.4cm))
#fuente[Panel Bursátil Litoral, hoja Productos (datos simulados).]
]
+ Calculá los índices de precios y de cantidad de Laspeyres, Paasche y Fisher de 2025 con base 2023 = 100 y el índice de valor. Separá la variación del valor en precio y cantidad.
+ ¿Los precios de la aceitera aumentaron más o menos que el IPC promedio entre 2023 y 2025 ($8.815,2 \/ 2.000,1$)? Calculá el índice del precio relativo e interpretalo.
+ Calculá el valor vendido deflactado con el IPC y comparalo con el índice de volumen (Fisher de cantidad). ¿Por qué no coinciden? ¿Cuál mide cuántas toneladas más vendió la aceitera?
+ En la clase se obtuvo, con base 2019 y la canasta de 2019, $L^P_2023 = 1.409,5$ y $L^P_2025 = 4.416,9$. Un compañero cambia la base dividiendo: $4.416,9 \/ 1.409,5 dot 100$. ¿Obtiene el Laspeyres de a)? ¿Por qué?
#solucion[
#inc[a] Sumas (millones de \$): $sum p_23 q_23 approx 1.725.981$; $sum p_25 q_23 approx 5.351.612$; $sum p_25 q_25 approx 7.433.443$; $sum p_23 q_25 approx 2.407.633$.
#tabla(([Índice (base 2023)], [Laspeyres], [Paasche], [Fisher]),
  ([Precios], [310,1], [308,7], [309,4]), ([Cantidades], [139,5], [138,9], [139,2]), ([Valor], [430,7], [430,7], [430,7]),
  filetes: true, cebra: false, inset: (x: 7pt, y: 3.6pt), alinear: (left, right, right, right), columnas: (3.6cm, 2.2cm, 2.2cm, 2.2cm))
El valor vendido se multiplicó por 4,31: los precios, por 3,09 (Fisher), y el volumen, por 1,39. Comprobación: $309,4 dot 139,2 \/ 100 approx 430,7$ y $310,1 dot 138,9 \/ 100 approx 430,7$.

#inc[b] El IPC promedio se multiplicó por $8.815,2 \/ 2.000,1 approx 4,407$ (aumentó 340,7 %); los precios de la aceitera, por 3,094 (209,4 %). Precio relativo: $309,4 \/ 440,7 dot 100 approx 70,2$: los productos de la aceitera se abarataron 29,8 % respecto de la canasta del consumidor.

#inc[c] Valor deflactado con el IPC: $430,7 \/ 4,407 approx 97,7$: el poder de compra del valor vendido, medido en canastas de consumo, cayó 2,3 %. Volumen: 139,2: la aceitera vendió 39,2 % más toneladas (valuadas a precios fijos). No coinciden porque los precios de la aceitera subieron menos que el IPC; el volumen se obtiene deflactando con el índice de los propios precios: $430,7 \/ 309,4 dot 100 approx 139,2$. Las dos lecturas sirven, para preguntas distintas: el volumen mide la actividad física; el valor deflactado con el IPC, el poder adquisitivo de los ingresos.

#inc[d] No: $4.416,9 \/ 1.409,5 dot 100 approx 313,4$, distinto de 310,1. Los dos Laspeyres de la clase usan la canasta de 2019; el de a), la de 2023. Laspeyres no cumple la circularidad: el cambio de base por cociente conserva la canasta vieja y es un empalme, no un índice con canasta 2023.
]

// =================== ACTIVIDAD 11 ===================
#actividad(titulo: [Verdadero o falso con el Panel Bursátil Litoral], tiempo: [2 h], ra: (4, 5), ia: "rojo")
#contexto(para: [Antes de presentar el informe, el comité revisa afirmaciones que circularon sobre las empresas del panel y necesita saber cuáles son correctas.])[
Indicá si cada afirmación es verdadera o falsa y justificá con los datos de la base (hojas Empresas, Macro y Productos) o con las propiedades de la unidad. Si es falsa, reescribila para que sea verdadera.

#vof("a")[«Entre 2019 y 2025 el IPC promedio pasó de 228,4 a 8.815,2: los precios aumentaron 8.586,8 %.»]
#vof("b")[«En 2023 la inflación fue 211,4 % y en 2024, 117,8 %: en los dos años juntos los precios aumentaron 329,2 %.»]
#vof("c")[«Como la inflación de 2025 fue 31,5 %, el IPC de diciembre de 2024 con base diciembre 2025 = 100 vale 76,0.»]
#vof("d")[«Las ventas del sector Industria (sector 5) se multiplicaron por 32,5 entre 2019 y 2025; por lo tanto, crecieron en términos reales.»]
#vof("e")[«Para expresar en moneda de cierre el activo al 31/12 de cada empresa corresponde usar el IPC de diciembre, y para las ventas, el IPC promedio del año.»]
#vof("f")[«Si se cambia la base del IPC a 2019 = 100, la variación real de las ventas del panel entre 2019 y 2025 (+15,8 %) cambia.»]
#vof("g")[«Con base 2023, el índice de precios de Laspeyres de la aceitera es 310,1 y el de cantidad de Laspeyres, 139,5; por lo tanto, el valor vendido se multiplicó por $3,101 dot 1,395 approx 4,33$.»]
#vof("h")[«El empleo de Software del Plata cayó 36,7 % y sus ventas reales, 8,6 %: sus ventas reales por empleado cayeron 45,3 %.»]
#vof("i")[«Si todos los productos de la aceitera hubieran aumentado su precio un 200 %, los índices de Laspeyres, Paasche y Fisher de precios valdrían 300.»]
#vof("j")[«Un índice de Laspeyres de precios siempre es mayor que el de Paasche.»]
]
#solucion[
#inc[a]#vf("F") 8.586,8 son puntos. La variación es $8.815,2 \/ 228,4 - 1 approx 37,595$: los precios aumentaron 3.759,5 % (se multiplicaron por 38,6).

#inc[b]#vf("F") Las inflaciones se multiplican: $3,114 dot 2,178 - 1 approx 5,782$. Los precios aumentaron 578,2 % en los dos años.

#inc[c]#vf("V") $7.687,2 \/ 10.108,7 dot 100 approx 76,0 = 100 \/ 1,315$ (reversión).

#inc[d]#vf("F") El IPC promedio se multiplicó por 38,6, más que las ventas: el índice real es $3.250 \/ 38,595 approx 84,2$. Reescritura: «…se multiplicaron por 32,5, pero en términos reales cayeron 15,8 %».

#inc[e]#vf("V") El activo es un stock al cierre, valuado a precios de diciembre; las ventas son un flujo que se genera a los precios de todo el año.

#inc[f]#vf("F") Cambiar la base multiplica todo el IPC por una constante: el cociente entre los IPC de 2025 y 2019, y por lo tanto la variación real, no cambian.

#inc[g]#vf("F") $L^P dot L^Q \/ 100$ no reproduce el índice de valor (Laspeyres no cumple la reversión de factores). El valor se multiplicó por 4,307; lo reproducen $L^P dot P^Q \/ 100$ o $F^P dot F^Q \/ 100$.

#inc[h]#vf("F") El índice de un cociente es el cociente de los índices: $91,4 \/ 63,3 dot 100 approx 144,3$. Las ventas reales por empleado aumentaron 44,3 %.

#inc[i]#vf("V") Es la propiedad de proporcionalidad con $k = 3$: $L = P = F = 100 dot 3 = 300$ (Actividad 5).

#inc[j]#vf("F") Depende de cómo se relacionen precios y cantidades. En la cooperativa de la Actividad 4, en 2025, $P^P = 81,6 > L^P = 79,9$, porque exportó más de los granos que se abarataron menos. Con base 2023, en la aceitera $L > P$ (310,1 y 308,7).
]

#recurso([Panel Bursátil Litoral: base de datos de las empresas], none, etiqueta: ([AULA VIRTUAL], [BASE DE DATOS]))[Las hojas Empresas, Macro y Productos reúnen los datos que se usan en las actividades 6, 9, 10 y 11 y en los guiones de clase.]
