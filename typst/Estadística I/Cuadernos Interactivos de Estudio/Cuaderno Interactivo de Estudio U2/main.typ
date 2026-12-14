#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: cuaderno.with(asignatura: "ei", unidad: 2, titulo: [Números índice: medir cambios en precios, cantidades y valores], formulas-con-unidad: true)

En la Argentina, una cifra en pesos casi nunca dice nada por sí sola. Que las exportaciones, las ventas o un salario «aumentaron» puede ser cierto y engañoso a la vez: ¿aumentaron los precios, las cantidades o las dos cosas? ¿Le ganaron a la inflación? En esta unidad van a construir los *números índice*, la herramienta con la que se miden esos cambios, a demostrar sus propiedades y a usarlos para pasar de pesos corrientes a pesos constantes. Es la base de indicadores que se usan todos los días: el IPC, los salarios reales, la actualización de contratos y de estados contables.

#resultados(
  [Construir e interpretar números índice simples y complejos de precios, cantidades y valor, demostrar sus propiedades y elegir el índice adecuado según la pregunta económica.],
  [Usar el IPC para cambiar de base, acumular inflación, deflactar, actualizar montos y empalmar series, distinguiendo valores nominales de reales y valor real de volumen.],
  [Comunicar resultados en informes técnicos con argumentación lógica, uso crítico de la IA y del software, valorando la potencia y las limitaciones del método estadístico.],
  [Trabajar en equipo en el análisis de problemas económicos con datos y autorregular el propio aprendizaje a partir de la reflexión sobre los errores.],
  numeros: (4, 5, 8, 9),
)

#hoja-de-ruta()

#sec(none, [Sobre los ejemplos y las demostraciones], min: 5, oculta: true)

#tener(titulo: [SOBRE LOS EJEMPLOS])[Como en la Unidad 1, los ejemplos de este cuaderno recorren distintos ámbitos del trabajo del economista (una consultora de precios, una cooperativa exportadora, una cámara de la construcción, un observatorio de empleo, un estudio contable) y son diferentes del caso Panel Bursátil Litoral que se trabaja en las clases. Los datos del IPC son del INDEC; el resto, salvo que la fuente indique otra cosa, son ficticios.]

#tener(titulo: [SOBRE LAS DEMOSTRACIONES])[Las propiedades de los índices se demuestran con la definición de índice y el álgebra de cocientes y sumatorias. Cada paso lleva su justificación. Los recuadros *Para argumentar* proponen completar justificaciones, dar contraejemplos, decidir si un enunciado es verdadero o falso o auditar una respuesta de IA. Resuélvanlos antes de la clase y suban las dudas al Espacio Colaborativo.]

#sec([¿Qué es un número índice? Tres maneras de medir un cambio], min: 15)<s-que-es>

#pregunta("Consultora de precios")[El paquete de yerba mate de 1 kg costaba \$ 3.200 en diciembre de 2024 y \$ 4.150 en diciembre de 2025. ¿Cuánto aumentó? ¿Y si la pregunta fuera cuánto más barato era en 2024?]

#defi("Variación absoluta, relativa y porcentual")[Si una variable toma el valor $x_0$ en el período de comparación y $x_t$ en el período actual, la *variación absoluta* es $x_t - x_0$ y se expresa en la unidad de la variable. La *variación relativa* es $(x_t - x_0) \/ x_0$ y no tiene unidad; multiplicada por 100 es la *variación porcentual*.]

#formula([Variación relativa], $(x_t - x_0) / x_0 = x_t / x_0 - 1$)<f-var-rel>

#ejemplo("Consultora de precios")[La variación absoluta es $4.150 - 3.200 = 950$ pesos por paquete. La relativa, $950 \/ 3.200 approx 0,2969$: el precio subió un 29,7 %. Si se compara 2024 con 2025, la diferencia es la misma pero cambia el denominador: $(3.200 - 4.150) \/ 4.150 approx -0,2289$, es decir, en 2024 la yerba era un 22,9 % más barata.

#lectura[La variación absoluta permite decir «subió \$ 950», pero no comparar con el aceite o con el pan, que cuestan otra cosa. La relativa sí, porque no tiene unidad. El período que va en el denominador lo decide la pregunta.]]

#defi("Número índice")[Es una medida que refleja los cambios ocurridos en una variable o grupo de variables en el tiempo o en el espacio (Lobez Urquía y Casas). Compara el valor de un *período actual* con el de un *período base*, al que se le asigna el valor 100.]

#tabla(([Criterio], [Clases], [Ejemplo]),
  ([Cantidad de variables], [Simple (una variable) o complejo (un grupo)], [Precio de la yerba; precios de una canasta]),
  ([Qué se mide], [De precios, de cantidades o de valor], [IPC; índice de volumen exportado; índice de ventas]),
  ([Ponderación (complejos)], [Sin ponderar o ponderados], [Agregativo simple; Laspeyres, Paasche, Fisher]),
  titulo: [Clasificación de los números índice], fuente: [Cátedra de Estadística, FCE-UNL.], alinear: (left, left, left), columnas: (3.4cm, 5.2cm, 1fr))

#tener[Todo número índice indica *dos* períodos: el actual y el base. Un índice sin base no se puede leer.]

#sec([Índices simples de precio, cantidad y valor], min: 25)<s-simples>

#pregunta("Cooperativa exportadora")[Las exportaciones de leche en polvo de una cooperativa santafesina crecieron un 34 % en dólares entre 2021 y 2025. ¿Vendió un 34 % más de toneladas?]

#formula([Índice simple], $I_(t\/0) = x_t / x_0 dot 100$)<f-simple>

Si $x$ es un precio, $I$ es un *índice de precio*; si es una cantidad física (toneladas, personas, unidades), un *índice de cantidad*; si es un valor ($v = p dot q$), un *índice de valor*. Un índice simple de una variable positiva es positivo y vale 100 en el período base. $I - 100$ es la variación porcentual respecto de la base.

#ejemplo("Cooperativa exportadora")[
#tabla(([Año], [Precio (US\$ por t)], [Cantidad (t)], [Valor (millones de US\$)], [Índice de precio], [Índice de cantidad], [Índice de valor]),
  (2021, 3250, 12400, [40,30], [100,0], [100,0], [100,0]), (2022, 3900, 11800, [46,02], [120,0], [95,2], [114,2]), (2023, 3420, 10300, [35,23], [105,2], [83,1], [87,4]), (2024, 3610, 12900, [46,57], [111,1], [104,0], [115,6]), (2025, 3980, 13600, [54,13], [122,5], [109,7], [134,3]),
  titulo: [Exportaciones de leche en polvo de una cooperativa santafesina. Índices base 2021 = 100], fuente: [Registros de la cooperativa (datos ficticios).], columnas: (1.2cm, 2.2cm, 2cm, 2.4cm, 1.9cm, 2cm, 1.8cm))
#figura([Índices de precio y de cantidad de las exportaciones de leche en polvo de una cooperativa santafesina. Base 2021 = 100],
  lineas(("2021", "2022", "2023", "2024", "2025"), (100, 120.0, 105.2, 111.1, 122.5), (100, 95.2, 83.1, 104.0, 109.7),
    leyenda: ([Índice de precio], [Índice de cantidad]), min: 80, max: 130, paso: 10, ylab: [Índice (2021 = 100)], ancho: 11cm, alto: 4.2cm),
  fuente: [Registros de la cooperativa (datos ficticios).])

#lectura[Del aumento del 34,3 % del valor exportado entre 2021 y 2025, la mayor parte se explica por el precio (+22,5 %); la cantidad creció un 9,7 %. En 2023 se exportó un 16,9 % menos que en 2021: el índice de cantidad muestra la sequía que el índice de valor, con precios altos, disimula en parte.]]

#prop("El índice de valor es el producto de los índices de precio y de cantidad", [Si $v_t = p_t dot q_t$, entonces $I(V)_(t\/0) = I(P)_(t\/0) dot I(Q)_(t\/0) \/ 100$.],
  (
    ($I(V)_(t\/0) = v_t / v_0 dot 100 = (p_t q_t) / (p_0 q_0) dot 100$, [Definición de índice simple @f-simple; $v = p dot q$]),
    ($= p_t / p_0 dot q_t / q_0 dot 100$, [Producto de fracciones]),
    ($= (I(P)_(t\/0) / 100) dot (I(Q)_(t\/0) / 100) dot 100 = (I(P)_(t\/0) dot I(Q)_(t\/0)) / 100 quad square$, [Definición de índice simple, despejando cada cociente]),
  ), cierre: [En variaciones: si el precio varía en $p$ y la cantidad en $q$, el valor varía en $(1 + p)(1 + q) - 1$, no en $p + q$. Con los datos de 2025: $1,225 dot 1,097 approx 1,344$. La diferencia con 134,3 se debe al redondeo de los índices.])

#subsec[Comparar unidades de distinto tamaño]
Un índice compara a cada unidad consigo misma. Por eso permite comparar empresas, provincias o países de tamaños muy distintos, algo que la variación absoluta no permite.

#ejemplo("Cámara de exportadores")[
#tabla(([Empresa], [2021], [2025], [Variación absoluta], [Índice 2025 (2021 = 100)]),
  ([Agroexportadora A], 820, 1050, 230, [128,0]), ([Frigorífico B], 46, 78, 32, 169.6), ([Metalmecánica C], 12, 25, 13, 208.3),
  titulo: [Exportaciones de tres empresas asociadas a una cámara santafesina (millones de US\$). Años 2021 y 2025], fuente: [Cámara de exportadores (datos ficticios).], columnas: (3.4cm, 1.6cm, 1.6cm, 2.8cm, 3.2cm))
#figura(none, barras-h((("Metalmecánica C", 208.3), ("Frigorífico B", 169.6), ("Agroexportadora A", 128.0)), max: 260), epigrafe: [Índice de exportaciones 2025, base 2021 = 100.])

#lectura[Con la variación absoluta, la agroexportadora es la que «más creció» (+230 millones), pero solo porque es mucho más grande. Con el índice, la metalmecánica duplicó sus exportaciones y la agroexportadora las aumentó un 28 %.]]

#sec([Propiedades del índice simple y cambio de base], min: 20)<s-propiedades>

#pregunta("Cooperativa exportadora")[El directorio quiere comparar los precios de 2025 con los de 2023, el año de la sequía. ¿Hay que volver a los precios en dólares o alcanza con los índices base 2021?]

#prop("Identidad, reversión y circularidad", [Para una variable positiva y tres períodos $0$, $s$ y $t$: (i) $I_(0\/0) = 100$; (ii) $I_(0\/t) = 100^2 \/ I_(t\/0)$; (iii) $I_(t\/0) = I_(t\/s) dot I_(s\/0) \/ 100$.],
  (
    ($I_(0\/0) = x_0 / x_0 dot 100 = 100$, [(i) Definición de índice simple]),
    ($I_(0\/t) dot I_(t\/0) = x_0 / x_t dot x_t / x_0 dot 100^2 = 100^2$, [(ii) Definición; producto de fracciones]),
    ($I_(t\/s) dot I_(s\/0) = x_t / x_s dot x_s / x_0 dot 100^2 = x_t / x_0 dot 100^2 = I_(t\/0) dot 100 quad square$, [(iii) Definición; se simplifica $x_s$]),
  ))

De la circularidad se despeja la regla para *cambiar la base*: el índice de $t$ con la nueva base $s$ se obtiene dividiendo por el índice del nuevo año base.

#formula([Cambio de base], $I_(t\/s) = I_(t\/0) / I_(s\/0) dot 100$)<f-cambio-base>

#ejemplo("Cooperativa exportadora")[
#tabla(([Índice de precio], [2021], [2022], [2023], [2024], [2025]), ([Base 2021 = 100], [100,0], [120,0], [105,2], [111,1], [122,5]), ([Base 2023 = 100], [95,0], [114,0], [100,0], [105,6], [116,4]),
  titulo: [Índice de precio de la leche en polvo exportada, con dos bases], fuente: [Elaboración propia con la fórmula @f-cambio-base.], columnas: (3.4cm, 1.5cm, 1.5cm, 1.5cm, 1.5cm, 1.5cm))
Por ejemplo, $I_(2025\/2023) = 122,5 \/ 105,2 dot 100 approx 116,4$.

#lectura[El precio de 2025 es un 16,4 % mayor que el de 2023. Cambiar la base no cambia la evolución de los precios: cambia la referencia con la que se la lee.]]

#tener[*Puntos no son porcentajes.* De 2023 a 2025 el índice base 2021 pasa de 105,2 a 122,5: subió 17,3 *puntos*, pero el precio subió un 16,4 %. La variación porcentual entre dos períodos se calcula con el cociente de los índices, no con su diferencia, salvo que el período de partida sea la base.]

#argumentar("verdadero o falso")[Decidan si cada enunciado es verdadero o falso. Si es verdadero, demuéstrenlo; si es falso, den un contraejemplo.
+ Si un precio sube un 40 % y al año siguiente baja un 40 %, vuelve a su valor inicial.
+ Si el índice de precio de un bien es 250 con base 2021, el precio de 2021 es el 40 % del precio actual.
+ Si el índice de cantidad pasa de 80 a 100, la cantidad aumentó un 20 %.]

#sec([Índices complejos sin ponderar], min: 20)<s-sin-ponderar>

#pregunta("Cámara de la construcción")[Una cámara de la construcción quiere informar cuánto subieron los materiales en 2025. Releva el precio del cemento, del hierro y de los ladrillos. ¿Cómo se resumen tres precios en un solo número?]

#formula([Índice agregativo simple], caso: [de Bradstreet y Dutot], $I_(B D)^((t)) = (sum_(i=1)^n p_(i t)) / (sum_(i=1)^n p_(i 0)) dot 100$)<f-bd>
#formula([Índice media aritmética simple de relativos], caso: [de Sauerbeck], $I_S^((t)) = 1/n sum_(i=1)^n p_(i t) / p_(i 0) dot 100$)<f-sauerbeck>

#ejemplo("Cámara de la construcción")[
#tabla(([Material], [Unidad], [Precio 2024 (\$)], [Precio 2025 (\$)], [Índice simple 2025]),
  ([Cemento], [tonelada], 180000, 235000, 130.6), ([Hierro], [tonelada], 1150000, 1420000, 123.5), ([Ladrillo común], [millar], 95000, 138000, 145.3),
  titulo: [Precio promedio de tres materiales de construcción en la ciudad de Santa Fe. Años 2024 y 2025], fuente: [Relevamiento de la cámara (datos ficticios).], columnas: (2.8cm, 2cm, 2.6cm, 2.6cm, 2.6cm))
Con la fórmula @f-bd, $I_(B D) = 1.793.000 \/ 1.425.000 dot 100 approx 125,8$. Con la @f-sauerbeck, $I_S = (130,6 + 123,5 + 145,3) \/ 3 approx 133,1$.

#lectura[Los dos índices responden distinto porque pesan distinto a cada material. En el agregativo simple manda el hierro, el material más caro por tonelada, que fue el que menos subió. En la media de relativos, los tres pesan lo mismo.]]

#argumentar("contraejemplo")[Un colega afirma: «El índice agregativo simple no depende de las unidades en que se expresan los precios». Recalculen $I_(B D)$ con el hierro en pesos por kilo (1.150 y 1.420) y los otros dos materiales como están. ¿Qué concluyen? ¿Le pasa lo mismo a la media de relativos? Justifiquen con la fórmula. La propiedad que se busca se llama *conmensurabilidad*: el índice no debe depender de las unidades de medida.]

#tener[Los índices sin ponderar tratan a todos los bienes como si fueran igual de importantes. Que el ladrillo haya subido un 45 % pesa mucho menos en el costo de una obra que el aumento del cemento, porque se gasta mucho menos en ladrillos. Para tenerlo en cuenta hay que *ponderar*.]

#sec([Índices ponderados: Laspeyres, Paasche y Fisher], min: 35)<s-ponderados>

#pregunta("Cámara de la construcción")[Una constructora compró en 2024 y en 2025 las cantidades de la tabla. ¿Cuánto más le cuesta en 2025 la misma obra que hizo en 2024? ¿Y la que hizo en 2025?]

Para ponderar, cada precio se multiplica por una cantidad: así se suman *valores* (pesos), que tienen la misma unidad. La pregunta es qué cantidades usar.

#formula([Índice de precios de Laspeyres], caso: [cantidades del período base], $P_L^((t)) = (sum_(i=1)^n p_(i t) q_(i 0)) / (sum_(i=1)^n p_(i 0) q_(i 0)) dot 100$)<f-laspeyres>
#formula([Índice de precios de Paasche], caso: [cantidades del período actual], $P_P^((t)) = (sum_(i=1)^n p_(i t) q_(i t)) / (sum_(i=1)^n p_(i 0) q_(i t)) dot 100$)<f-paasche>
#formula([Índice de precios de Fisher], $P_F^((t)) = sqrt(P_L^((t)) dot P_P^((t)))$)<f-fisher>

#ejemplo("Cámara de la construcción")[
#tabla(([Material], [$q_0$ (2024)], [$q_t$ (2025)], [$p_0 q_0$], [$p_t q_0$], [$p_0 q_t$], [$p_t q_t$]),
  ([Cemento (t)], 900, 880, [162,0], [211,5], [158,4], [206,8]), ([Hierro (t)], 120, 140, [138,0], [170,4], [161,0], [198,8]), ([Ladrillo (millares)], 400, 300, [38,0], [55,2], [28,5], [41,4]), ([Total], [], [], [338,0], [437,1], [347,9], [447,0]),
  titulo: [Cantidades compradas por una constructora y valores (millones de \$). Años 2024 y 2025], fuente: [Elaboración propia con los precios de la tabla anterior (datos ficticios).], total: true, columnas: (3cm, 1.6cm, 1.6cm, 1.6cm, 1.6cm, 1.6cm, 1.6cm))
$ P_L = ("437,1") / ("338,0") dot 100 approx 129,32 quad quad P_P = ("447,0") / ("347,9") dot 100 approx 128,49 quad quad P_F = sqrt("129,32" dot "128,49") approx 128,90 $

#lectura[Hacer en 2025 la obra de 2024 cuesta un 29,3 % más; la obra de 2025, un 28,5 % más. Paasche da menos porque en 2025 la constructora compró más hierro (que subió menos) y menos ladrillos (que subieron más): *sustituyó* hacia lo que se encareció menos. Laspeyres, con la canasta fija de 2024, no lo registra.]]

#prop("Laspeyres es un promedio de relativos ponderado por el valor del período base", [$P_L^((t)) = sum_(i=1)^n w_i dot I_i$, donde $I_i = p_(i t) \/ p_(i 0) dot 100$ es el índice simple del bien $i$ y $w_i = p_(i 0) q_(i 0) \/ sum_j p_(j 0) q_(j 0)$ es su participación en el valor del período base.],
  (
    ($P_L^((t)) = (sum_i p_(i t) q_(i 0)) / (sum_j p_(j 0) q_(j 0)) dot 100$, [Definición @f-laspeyres]),
    ($= sum_i (p_(i t) / p_(i 0)) dot p_(i 0) q_(i 0) / (sum_j p_(j 0) q_(j 0)) dot 100$, [Se multiplica y divide cada término por $p_(i 0) > 0$; el denominador es constante]),
    ($= sum_i (p_(i 0) q_(i 0)) / (sum_j p_(j 0) q_(j 0)) dot (p_(i t) / p_(i 0) dot 100) = sum_i w_i I_i quad square$, [Conmutatividad; definiciones de $w_i$ e $I_i$]),
  ), cierre: [Los pesos suman 1. Por eso, si todos los precios suben en la misma proporción, Laspeyres refleja esa proporción, y el índice siempre queda entre el menor y el mayor de los índices simples.])

#ejemplo("Cámara de la construcción")[Las participaciones de 2024 son $162 \/ 338 approx 0,479$ (cemento), $0,408$ (hierro) y $0,112$ (ladrillo):
$ P_L approx 0,479 dot 130,6 + 0,408 dot 123,5 + 0,112 dot 145,3 approx 129,3 . $]

#tabla(([], [Laspeyres], [Paasche], [Fisher]),
  ([Ventajas], [Necesita las cantidades de un solo período: es más barato y rápido de calcular, y los índices de distintos años se comparan entre sí.], [Las ponderaciones están siempre actualizadas.], [Corrige el sesgo de los otros dos; cumple la reversión de factores (@s-cantidades).]),
  ([Desventajas], [Las ponderaciones dejan de ser representativas a medida que se alejan de la base: tiende a sobrestimar la suba de precios.], [Hay que relevar cantidades cada período; cambia el denominador y los índices de distintos años no se comparan directamente.], [Requiere toda la información de los dos anteriores.]),
  titulo: [Ventajas y desventajas de los índices ponderados], fuente: [Cátedra de Estadística, FCE-UNL.], alinear: (left, left, left, left), columnas: (2.2cm, 1fr, 1fr, 1fr))

#tener[Por su costo, la mayoría de los índices oficiales de precios, como el IPC, son de tipo Laspeyres: la canasta se fija con una encuesta de gastos y se mantiene hasta que se la actualiza.]

#sec([Índices de cantidad y descomposición del valor], min: 20)<s-cantidades>

#pregunta("Cámara de la construcción")[El gasto de la constructora en materiales creció un 32,2 %. ¿Cuánto de ese aumento es precio y cuánto es volumen de obra?]

Para medir cantidades se intercambian los papeles: se suman cantidades valorizadas a precios fijos.

#formula([Índice de cantidad de Laspeyres], caso: [precios del período base], $Q_L^((t)) = (sum_(i=1)^n p_(i 0) q_(i t)) / (sum_(i=1)^n p_(i 0) q_(i 0)) dot 100$)<f-cantidad-laspeyres>
#formula([Índice de cantidad de Paasche], caso: [precios del período actual], $Q_P^((t)) = (sum_(i=1)^n p_(i t) q_(i t)) / (sum_(i=1)^n p_(i t) q_(i 0)) dot 100$)<f-cantidad-paasche>
#formula([Índice de cantidad de Fisher], $Q_F^((t)) = sqrt(Q_L^((t)) dot Q_P^((t)))$)<f-cantidad-fisher>
#formula([Índice de valor], $I(V)^((t)) = (sum p_(i t) q_(i t)) / (sum p_(i 0) q_(i 0)) dot 100$)<f-valor>

#prop("El valor se descompone en precio y cantidad", [$I(V)^((t)) = P_L^((t)) dot Q_P^((t)) \/ 100 = P_P^((t)) dot Q_L^((t)) \/ 100$ y, en consecuencia, $I(V)^((t)) = P_F^((t)) dot Q_F^((t)) \/ 100$.],
  (
    ($P_L dot Q_P = (sum p_t q_0) / (sum p_0 q_0) dot (sum p_t q_t) / (sum p_t q_0) dot 100^2$, [Definiciones @f-laspeyres y @f-cantidad-paasche]),
    ($= (sum p_t q_t) / (sum p_0 q_0) dot 100^2 = I(V) dot 100$, [Se simplifica $sum p_t q_0$; definición @f-valor]),
    ($P_P dot Q_L = (sum p_t q_t) / (sum p_0 q_t) dot (sum p_0 q_t) / (sum p_0 q_0) dot 100^2 = I(V) dot 100$, [Análogo, simplificando $sum p_0 q_t$]),
    ($P_F dot Q_F = sqrt(P_L P_P Q_L Q_P) = sqrt((P_L Q_P) (P_P Q_L))$, [Definición de Fisher; conmutatividad]),
    ($= sqrt((I(V) dot 100)^2) = I(V) dot 100 quad square$, [Las dos igualdades anteriores]),
  ), cierre: [Fisher cumple la *reversión de factores*: el índice de precios por el de cantidades (del mismo tipo) da el de valor. Laspeyres no la cumple: $P_L dot Q_L \/ 100$ en general no es $I(V)$, porque mezcla canastas.])

#ejemplo("Cámara de la construcción")[El índice de valor es $I(V) = 447,0 \/ 338,0 dot 100 approx 132,25$. Los índices de cantidad son $Q_L approx 102,93$, $Q_P approx 102,26$ y $Q_F approx 102,60$. Se verifica que $P_F dot Q_F \/ 100 = 128,90 dot 102,60 \/ 100 approx 132,25$.

#lectura[Del aumento del 32,2 % del gasto en materiales, casi todo es precio (+28,9 % con Fisher); el volumen de materiales comprados creció apenas un 2,6 %.]]

#argumentar("auditar una respuesta de IA")[Una IA respondió: «Como $I(V) = I(P) dot I(Q) \/ 100$ vale para un solo bien, también vale con Laspeyres para varios: $P_L dot Q_L \/ 100 = I(V)$. Con los datos de la constructora, $129,32 dot 102,93 \/ 100 = 133,11$, que es el índice de valor». Verifiquen el cálculo, identifiquen el error del razonamiento y señalen qué paso de la demostración anterior falla si se usa $Q_L$ en lugar de $Q_P$.]

#sec([El índice de precios al consumidor], min: 20, video: 5)<s-ipc>

#pregunta("Observatorio de empleo")[Cada mes el INDEC publica la inflación. ¿Qué precios releva, de qué canasta y por qué una familia puede sentir que su inflación fue otra?]

El *índice de precios al consumidor* (IPC) del INDEC mide la evolución de los precios de los bienes y servicios que consumen los hogares. Sus rasgos principales:
- *Tipo de índice:* Laspeyres. La canasta y sus ponderaciones están fijas desde el período de referencia.
- *Base:* diciembre de 2016 = 100.
- *Ponderaciones:* surgen de la Encuesta Nacional de Gastos de los Hogares (ENGHo) 2004/05. La actualización con la ENGHo 2017/18 se postergó en 2026.
- *Cobertura:* nivel general, divisiones (alimentos, vivienda, transporte, salud, etc.) y seis regiones: GBA, Pampeana, Noreste, Noroeste, Cuyo y Patagonia.
- En la provincia, el IPEC publica su propio índice de precios al consumidor.

#tabla(([Año], [2016], [2017], [2018], [2019], [2020], [2021], [2022], [2023], [2024], [2025]),
  ([IPC de diciembre], [100,0], [124,8], [184,2], [283,3], [385,6], [581,8], [1.133,4], [3.529,5], [7.687,2], [10.108,7]),
  ([Inflación anual (%)], [—], 24.8, 47.6, 53.8, 36.1, 50.9, 94.8, 211.4, 117.8, 31.5),
  titulo: [IPC nacional, nivel general. Diciembre de cada año. Base diciembre 2016 = 100], fuente: [INDEC. El nivel está calculado encadenando las variaciones diciembre-diciembre publicadas.], tam: 8.5pt)

#tener[El IPC mide los precios de una *canasta promedio*. Un hogar que gasta una proporción mayor en alquiler o en transporte que la canasta tiene su propia inflación, que puede ser mayor o menor. Y una canasta vieja (de 2004/05) pondera mal los bienes y servicios que hoy pesan más en el gasto, como los servicios digitales o las tarifas.]

#video([Dos cifras de pobreza], "https://youtu.be/v78m10LRSQ4", dur: 4.5)[Por qué la UCA y el INDEC informan cifras de pobreza distintas: las canastas básicas (CBA y CBT) se valorizan con los precios del IPC, la canasta del IPC pondera con la ENGHo 2004/05 y los ingresos de los hogares se comparan con esas canastas. Un ejemplo de cómo la elección de la canasta y del índice cambia un indicador.]

#recurso([Calculadora de actualización del INDEC], "https://www.indec.gob.ar/ftp/calculadora_ipc/calculadora-actualizado.html", etiqueta: ([INDEC], [CALCULADORA]))[Permite actualizar un monto entre dos meses con el IPC oficial. Úsenla para verificar los ejemplos de las secciones @s-deflactar[] y @s-actualizar[].]

#sec([Cambio de base del IPC e inflación acumulada], min: 20)<s-inflacion>

#pregunta("Consultora")[Entre 2017 y 2019 la inflación fue del 24,8 %, el 47,6 % y el 53,8 %. ¿Los precios subieron un 126,2 % en esos tres años?]

#prop("La inflación acumulada es el producto de los factores", [Si $pi_k$ es la inflación del período $k$ y $pi_(0,t)$ la acumulada entre $0$ y $t$, entonces $1 + pi_(0,t) = (1 + pi_1)(1 + pi_2) dots.c (1 + pi_t)$.],
  (
    ($1 + pi_(0,t) = "IPC"_t / "IPC"_0$, [Definición de variación relativa @f-var-rel]),
    ($= "IPC"_t / "IPC"_(t-1) dot "IPC"_(t-1) / "IPC"_(t-2) dots.c "IPC"_1 / "IPC"_0$, [Se multiplica y divide por cada IPC intermedio (circularidad)]),
    ($= (1 + pi_t)(1 + pi_(t-1)) dots.c (1 + pi_1) quad square$, [Definición de variación relativa de cada período]),
  ))

#formula([Inflación acumulada], $pi_(0,t) = product_(k=1)^t (1 + pi_k) - 1$)<f-acumulada>

#ejemplo("Consultora")[$1,248 dot 1,476 dot 1,538 - 1 approx 1,833$: los precios subieron un 183,3 % entre diciembre de 2016 y diciembre de 2019, lo mismo que dice el IPC: $283,3 \/ 100 - 1 = 1,833$. La suma de las inflaciones (126,2 %) subestima en 57 puntos.

Para leer el IPC con base 2019, se aplica la fórmula @f-cambio-base: $"IPC"_(2025) = 10.108,7 \/ 283,3 dot 100 approx 3.568,1$.

#lectura[Sumar inflaciones solo es una buena aproximación cuando son chicas: la suma ignora que cada aumento se aplica sobre precios que ya habían subido.]]

#tener[*IPC de diciembre o IPC promedio.* Para comparar *stocks* medidos en una fecha (un saldo bancario, el activo de una empresa al 31/12) se usa el IPC de ese mes. Para *flujos* acumulados durante el año (ventas, salarios del año, recaudación) corresponde el IPC promedio del año, porque esos pesos se cobraron con los precios de cada mes.]

#sec([Deflactar: de pesos corrientes a pesos constantes], min: 25)<s-deflactar>

#pregunta("Observatorio de empleo")[El salario básico de un convenio pasó de \$ 98.000 en diciembre de 2021 a \$ 1.380.000 en diciembre de 2025. Se multiplicó por 14. ¿Mejoró el poder adquisitivo?]

#formula([Monto a precios constantes], $V_t^((j)) = V_t dot "IPC"_(j\/0) / "IPC"_(t\/0)$)<f-deflactar>

donde $V_t$ es el monto del período $t$ a precios corrientes y $"IPC"_(t\/0)$ y $"IPC"_(j\/0)$ son los índices de los períodos $t$ y $j$, con base en el período $0$. Así, $V_t^((j))$ es el monto del período $t$ expresado en pesos del período $j$.

#prop("Índice real = índice nominal / índice de precios", [El índice de los montos a precios constantes es $I(V^((j)))_(t\/0) = I(V)_(t\/0) \/ I("IPC")_(t\/0) dot 100$, y no depende del período $j$ elegido.],
  (
    ($I(V^((j)))_(t\/0) = (V_t dot "IPC"_(j\/0) \/ "IPC"_(t\/0)) / (V_0 dot "IPC"_(j\/0) \/ "IPC"_(0\/0)) dot 100$, [Definición de índice simple y de monto a precios constantes @f-deflactar]),
    ($= (V_t \/ V_0) / ("IPC"_(t\/0) \/ "IPC"_(0\/0)) dot 100$, [Se simplifica $"IPC"_(j\/0)$; álgebra de cocientes]),
    ($= I(V)_(t\/0) / I("IPC")_(t\/0) dot 100 quad square$, [Definición de índice simple]),
  ), cierre: [Es la variación real de la Unidad 1 escrita con índices: $1 + r = (1 + n) \/ (1 + pi)$. El período de los pesos constantes cambia el nivel de la serie, no su evolución. La misma idea da otra propiedad: el índice de un cociente es el cociente de los índices (por ejemplo, ventas por empleado).])

#ejemplo("Observatorio de empleo")[
#tabla(([Diciembre de], [Salario (\$ corrientes)], [IPC (dic. 2016 = 100)], [Salario (\$ de dic. 2025)], [Índice nominal], [Índice real]),
  (2021, 98000, [581,8], 1702618, [100,0], [100,0]), (2022, 185000, [1.133,4], 1649962, [188,8], [96,9]), (2023, 520000, [3.529,5], 1489316, [530,6], [87,5]), (2024, 1100000, [7.687,2], 1446500, [1.122,4], [85,0]), (2025, 1380000, [10.108,7], 1380000, [1.408,2], [81,1]),
  titulo: [Salario básico de convenio de una actividad, a precios corrientes y constantes. Diciembre de cada año. Índices base 2021 = 100], fuente: [Escalas del convenio (datos ficticios) e IPC del INDEC.], columnas: (2cm, 2.6cm, 2.4cm, 2.6cm, 1.9cm, 1.8cm))
Por ejemplo, el salario de 2023 en pesos de diciembre de 2025 es $V_2023^((2025)) = 520.000 dot 10.108,7 \/ 3.529,5 approx 1.489.316$; el índice real de 2025 es $1.408,2 \/ (10.108,7 \/ 581,8 dot 100) dot 100 approx 81,1$.
#figura([Índice del salario básico de convenio a precios constantes. Diciembre de cada año. Base 2021 = 100],
  lineas(("2021", "2022", "2023", "2024", "2025"), (100, 96.9, 87.5, 85.0, 81.1), min: 70, max: 105, paso: 5, ylab: [Índice real (2021 = 100)], ancho: 10cm, alto: 4cm),
  fuente: [Elaboración propia con datos del convenio (ficticios) e IPC del INDEC.])

#lectura[Aunque el salario nominal se multiplicó por 14, su poder adquisitivo cayó un 18,9 % entre 2021 y 2025. Entre diciembre de 2024 y diciembre de 2025 cayó un 4,6 %, como vimos en la Unidad 1.]]

#tener[*Deflactar con el IPC no es medir cantidades.* El monto deflactado mide poder de compra en términos de la canasta del consumidor, no cuántas unidades se vendieron. Si las ventas de una empresa se deflactan con el IPC, el resultado mezcla el volumen vendido con el *precio relativo* de sus productos frente a la canasta. Para medir volumen hay que deflactar con un índice de los precios propios, como en la sección @s-cantidades[].]

#sec([Actualizar montos], min: 15)<s-actualizar>

#pregunta("Estudio contable")[Un inquilino dejó un depósito de garantía de \$ 350.000 en diciembre de 2022. Si el contrato prevé devolverlo actualizado por el IPC en diciembre de 2025, ¿cuánto hay que devolver?]

#formula([Coeficiente de actualización], caso: [del período $0$ al período $t$], $c_(0,t) = "IPC"_t / "IPC"_0$)<f-actualizacion>
#formula([Monto actualizado], $"monto actualizado" = c_(0,t) dot "monto"_0$)

#ejemplo("Estudio contable")[$c = 10.108,7 \/ 1.133,4 approx 8,9187$ y el monto actualizado es $350.000 dot 8,9187 approx 3.121.550$ pesos.

#lectura[Devolver los \$ 350.000 nominales equivaldría a devolver menos del 12 % del poder de compra del depósito ($1 \/ 8,9187 approx 0,112$).]]

#tener[La actualización es la otra cara de la deflactación: se lleva un monto del pasado a pesos de hoy. Es la idea del *ajuste por inflación* de los estados contables: la Federación Argentina de Consejos Profesionales de Ciencias Económicas (FACPCE) publica un índice para reexpresarlos, que exige el ajuste cuando la inflación de tres años supera el 100 % (Resolución Técnica 6 y Resolución JG 539/18).]

#sec([Empalmar series con distinta base], min: 15)<s-empalme>

#pregunta("Cámara de la construcción")[La cámara publicó un índice de costos base 2020 hasta 2023. Desde 2023 lo calcula con una canasta nueva y base 2023 = 100. ¿Cómo se arma una serie continua de 2020 a 2025?]

Cuando un índice cambia de canasta o de metodología, se obtienen dos series que se superponen en un período común. Para *empalmarlas*, se lleva una a la base de la otra con un *coeficiente de enlace*.

#formula([Coeficiente de enlace], $k = "índice del período común en la base deseada" / "índice del período común en la otra base"$)<f-enlace>

#ejemplo("Cámara de la construcción")[
#tabla(([Índice de costos], [2020], [2021], [2022], [2023], [2024], [2025]),
  ([Serie anterior (2020 = 100)], [100,0], [152,3], [298,6], [905,4], [], []), ([Serie nueva (2023 = 100)], [], [], [], [100,0], [241,2], [318,7]), ([Serie empalmada (2020 = 100)], [100,0], [152,3], [298,6], [905,4], [2.183,8], [2.885,5]),
  titulo: [Índice de costos de materiales de una cámara de la construcción. Empalme de dos series], fuente: [Cámara de la construcción (datos ficticios).], columnas: (4.2cm, 1.4cm, 1.4cm, 1.4cm, 1.4cm, 1.4cm, 1.4cm))
El período común es 2023: $k = 905,4 \/ 100 = 9,054$. Cada valor de la serie nueva se multiplica por $k$: por ejemplo, $241,2 dot 9,054 approx 2.183,8$.

#lectura[El empalme supone que, entre 2023 y 2025, los costos evolucionaron como indica la canasta nueva. También se puede empalmar hacia atrás, con base 2023: se divide la serie anterior por 9,054.]]

#tener[*¡Cuidado!* Una serie empalmada no es necesariamente homogénea: la cobertura, las ponderaciones y la metodología pueden cambiar entre bases. Es lo que ocurrió con los precios en la Argentina entre 2007 y 2015, cuando organismos y estudios recurrieron a índices provinciales para completar la serie del IPC.]

#argumentar("completar la justificación")[Justifiquen cada paso de esta demostración de que el empalme conserva las variaciones de la serie nueva. Sea $N_t$ la serie nueva (base $s$), $A_s$ el valor de la serie anterior en el período común y $E_t = N_t dot A_s \/ 100$ la serie empalmada.
#pasos((
  $E_t / E_u = (N_t dot A_s \/ 100) / (N_u dot A_s \/ 100)$,
  $= N_t / N_u$,
  [La variación entre $u$ y $t$ es la misma en las dos series],
))
¿Por qué, en cambio, la serie empalmada puede no coincidir con la que se obtendría calculando un Laspeyres con la canasta anterior hasta 2025?]
#sec([Del índice al informe], min: 10)<s-informe>

#pregunta("Consultora")[Un cliente recibe un informe que dice «las ventas crecieron un 4.000 %». ¿Qué información le faltaría a esa frase para que resulte útil al momento de decidir?]

No hay una única forma de incorporar números índice a un informe técnico, pero algunos criterios suelen ayudar a que los resultados se interpreten correctamente. Se sugiere:
- indicar el *período actual* y el *período base*, y aclarar si los montos están a precios corrientes o constantes (y de qué período);
- elegir el índice según la pregunta que se quiere responder: de precios, de cantidad o de valor; Laspeyres, Paasche o Fisher;
- distinguir *puntos* de *porcentajes* y evitar sumar inflaciones de distintos períodos;
- deflactar los flujos con el IPC promedio y los stocks con el IPC del mes, sin presentar un valor real como si fuera un volumen;
- comparar unidades de distinto tamaño mediante índices, más que con variaciones absolutas;
- advertir cuando una serie está empalmada y señalar los posibles problemas de homogeneidad.

#video([Del dato al informe: los números índice en el informe estadístico], "https://studio.youtube.com/video/EQt_Br4cxOA/edit", dur: 4)[Algunas formas de incorporar los números índice en las distintas partes de un informe: preguntas sobre la evolución, métodos, tablas y gráficos en términos reales, redacción y conclusiones. Al final, una lista de preguntas para revisar el propio informe.]

#tener[Si usan inteligencia artificial para calcular o redactar, verifiquen cada número con la planilla. Errores frecuentes de la IA con índices: sumar inflaciones, tratar puntos como porcentajes, deflactar con el IPC de diciembre un flujo anual y afirmar que Laspeyres cumple la circularidad.]

#reforzar(
  libro([Lind, D. A., Marchal, W. G. y Wathen, S. A. (2020). _Estadística aplicada a los negocios y la economía_ (17.ª ed.). McGraw-Hill.],
    ([17], [Números índice: simples, agregados, Laspeyres, Paasche, Fisher, IPC y deflactación.], [2.1 a 2.9])),
  libro([Cátedra de Estadística, FCE-UNL (2014). _Números índice_. Apunte de cátedra.],
    ([—], [Definición, clasificación, propiedades, cambio de base y empalme.], [2.1 a 2.6 y 2.11])))

#ideas-clave(
  [Un número índice compara un período actual con un período base (= 100); sin base no se puede leer.],
  [La variación relativa no tiene unidad: permite comparar bienes, empresas y regiones de distinto tamaño.],
  [El índice simple cumple identidad, reversión y circularidad; la circularidad justifica el cambio de base.],
  [El índice de valor es el producto de los de precio y cantidad: $I(V) = I(P) dot I(Q) \/ 100$.],
  [Los índices sin ponderar dependen de las unidades (agregativo simple) o pesan igual a todos los bienes (media de relativos).],
  [Laspeyres pondera con la canasta del período base y es un promedio de relativos ponderado por el valor; Paasche usa la canasta actual; Fisher cumple la reversión de factores.],
  [El IPC es un Laspeyres con canasta fija; su inflación acumulada es un producto, no una suma.],
  [Deflactar lleva montos a pesos constantes: índice real = índice nominal / índice de precios · 100. Valor real no es volumen.],
  [Actualizar y empalmar también son aplicaciones de la circularidad; una serie empalmada puede no ser homogénea.],
)
