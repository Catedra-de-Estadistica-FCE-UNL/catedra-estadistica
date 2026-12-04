#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
#show: documento.with(asignatura: "ea", portada: "banda", rotulo: [FÓRMULAS],
  sup: [Estadística para Administradores · Cátedra de Estadística],
  titulo: [Resumen de fórmulas],
  detalle: [Resumen de fórmulas],
  numerar: none)

= Estadística descriptiva univariada

#tener(titulo: none)[Si sus datos constituyen una muestra al azar, utilice «$n$» para simbolizar el tamaño muestral en las expresiones; si sus datos constituyen una población estadística, utilice «$N$» en lugar de «$n$» para simbolizar el tamaño de la población en las fórmulas.]

#formula([Regla empírica de Sturges], $k = [1 + 3,322 log_10 n]$)
#formula([Media aritmética], $overline(x) = 1/n sum_(i=1)^n x_i$)
#formula([Cuartiles], caso: [si los datos son agrupados se toma $n$ en vez de $n+1$],
  $"Posición" Q_i = (i (n+1))/4 quad "con" i = 1, 2 "y" 3$)
#formula([Varianza], $s^2 = 1/(n-1) sum_(i=1)^n (x_i - overline(x))^2$)
#formula([Coeficiente de variación], $"CV" = s/overline(x) dot 100 %$)
#formula([Rango], $R = x_"máx" - x_"mín"$)
#formula([Rango intercuartílico], $Q_3 - Q_1$)
#formula([Coeficiente de asimetría de Pearson], $A_p = (overline(x) - "Me")/s$)
#formula([Coeficiente de asimetría de Bowley], $A_B = ((Q_3 - "Me") - ("Me" - Q_1))/(("Me" - Q_1) + (Q_3 - "Me"))$)
#formula([Diagrama de caja], caso: [región de valores alejados],
  $[Q_1 - 3(Q_3 - Q_1); Q_1 - 1,5(Q_3 - Q_1)) union \
  (Q_3 + 1,5(Q_3 - Q_1); Q_3 + 3(Q_3 - Q_1)]$)
#formula([Diagrama de caja], caso: [región de valores muy alejados],
  $(-oo; Q_1 - 3(Q_3 - Q_1)) union (Q_3 + 3(Q_3 - Q_1); oo)$)

= Estadística descriptiva bivariada

#formula([Recta de regresión muestral], caso: [método de mínimos cuadrados],
  $hat(Y) = a + b X quad quad a = overline(y) - b overline(x) \
  b = (sum_(i=1)^n (x_i - overline(x))(y_i - overline(y)))/(sum_(i=1)^n (x_i - overline(x))^2) = (sum_(i=1)^n x_i y_i - n overline(x) overline(y))/(sum_(i=1)^n x_i^2 - n overline(x)^2)$)
#formula([Coeficiente de correlación muestral $r$],
  $r = (sum_(i=1)^n (x_i - overline(x))(y_i - overline(y)))/(sqrt(sum_(i=1)^n (x_i - overline(x))^2) sqrt(sum_(i=1)^n (y_i - overline(y))^2)) \
  = (sum_(i=1)^n x_i y_i - n overline(x) overline(y))/(sqrt(sum_(i=1)^n x_i^2 - n overline(x)^2) sqrt(sum_(i=1)^n y_i^2 - n overline(y)^2))$)
#formula([Coeficiente $chi^2$], $chi^2 = sum_(i=1)^k (o_i - e_i)^2/e_i$)
#formula([Coeficiente de contingencia de Pearson], $C = sqrt(chi^2/(N + chi^2))$)
#formula([Coeficiente de rangos de Spearman], $rho = 1 - (6 dot sum_(i=1)^N d_i^2)/(N^3 - N)$)

= Series de tiempo

#formula([Porcentaje de tendencia], $Y/hat(Y) times 100$)
#formula([Residuo cíclico relativo], $(Y - hat(Y))/hat(Y)$)

= Probabilidad básica

#formula([Regla de la adición], $P(A union B) = P(A) + P(B) - P(A inter B)$)
#formula([Probabilidad de $A$ condicionado a $B$], $P(A | B) = P(A inter B)/P(B), quad "con" P(B) != 0$)
#formula([Teorema de Bayes], caso: [siendo $B_1, B_2, dots, B_k$ eventos mutuamente excluyentes y colectivamente exhaustivos],
  $P(B_1 | A) = \
  (P(A | B_1) dot P(B_1))/(P(A | B_1) dot P(B_1) + P(A | B_2) dot P(B_2) + dots + P(A | B_k) dot P(B_k))$)

= Variables aleatorias

#formula([Valor esperado], caso: [variable aleatoria discreta], $mu_X = E(X) = sum_(i=1)^n [x_i dot P(X = x_i)]$)
#formula([Valor esperado], caso: [variable aleatoria continua], $mu_X = E(X) = integral_(-oo)^oo x dot f(x) dif x$)
#formula([Varianza], $sigma_X^2 = V(X) = E[(X - mu_X)^2] = E(X^2) - mu_X^2$)
#formula([Varianza], caso: [variable aleatoria discreta], $sigma_X^2 = V(X) = sum_(i=1)^n (x_i - mu_X)^2 dot P(X = x_i)$)
#formula([Varianza], caso: [variable aleatoria continua], $sigma_X^2 = V(X) = integral_(-oo)^oo (x - mu_X)^2 dot f(x) dif x$)
#formula([Propiedades del valor esperado], caso: [$k$ constante; en el producto, $X_1, dots, X_n$ independientes],
  $E(k) = k quad quad E(k X) = k E(X) quad quad E(X + k) = E(X) + k \
  E(X_1 plus.minus X_2 plus.minus dots plus.minus X_n) = E(X_1) plus.minus E(X_2) plus.minus dots plus.minus E(X_n) \
  E(X_1 dot X_2 dot dots dot X_n) = E(X_1) dot E(X_2) dot dots dot E(X_n)$)
#formula([Propiedades de la varianza], caso: [$k$ constante; en la suma, $X_1, dots, X_n$ independientes],
  $V(k) = 0 quad quad V(k X) = k^2 V(X) quad quad V(X + k) = V(X) \
  V(X_1 plus.minus X_2 plus.minus dots plus.minus X_n) = V(X_1) + V(X_2) + dots + V(X_n)$)

= Distribuciones de probabilidad

#formula([Distribución binomial], caso: [para $x = 0, 1, dots, n$],
  $X tilde "Bin"(n; p) quad quad P(X = x) = binom(n, x) dot p^x dot (1-p)^(n-x) \
  binom(n, x) = (n!)/(x! dot (n-x)!) \
  E(X) = n dot p quad quad V(X) = n dot p dot (1-p)$)
#formula([Distribución normal], caso: [$-oo < x < oo$],
  $X tilde "Normal"(mu_X; sigma_X) quad quad f(x) = 1/(sigma_X sqrt(2 pi)) e^(-(x - mu_X)^2/(2 sigma_X^2)) \
  E(X) = mu_X quad quad V(X) = sigma_X^2$)
#formula([Estandarización de $X$], $Z = (X - mu_X)/sigma_X tilde "Normal"(0; 1)$)

= Aproximaciones entre distribuciones

#formula([Binomial a normal], caso: [cuando $n dot p >= 5$ y $n dot (1-p) >= 5$],
  $X tilde "Bin"(n; p) -> "Normal"(mu = n dot p; sigma = sqrt(n dot p dot (1-p)))$)
#formula([$t$ de Student a normal], caso: [cuando $n > 30$],
  $T tilde t_n " " (n = "grados de libertad") => T -> "Normal"(0; 1)$)

= Estimadores

#formula([Media muestral], caso: [$X_1, dots, X_n$ independientes e idénticamente distribuidas, con $E(X_i) = mu$ y $V(X_i) = sigma^2$],
  $overline(X) = 1/n sum_(i=1)^n X_i quad quad E(overline(X)) = mu quad quad V(overline(X)) = sigma^2/n$)
#formula([Media muestral], caso: [si $overline(X)$ se distribuye o tiende a la distribución normal y $sigma^2$ se desconoce],
  $T_(n-1) = (overline(X) - mu_0)/(s_(n-1) \/ sqrt(n))$)
#formula([Proporción muestral], caso: [siendo $X tilde "Bin"(n, p)$],
  $overline(P) = X/n quad quad E(overline(P)) = p quad quad V(overline(P)) = (p dot (1-p))/n$)
#formula([Factor de corrección por población finita], caso: [despreciable para $n\/N <= 0,05$],
  $"fpc" = (N - n)/(N - 1)$)

= Intervalos de confianza

#formula([Intervalo de confianza], caso: [$Theta$: parámetro a estimar; $D$: distribución estandarizada de $hat(Theta)$],
  $Theta in [hat(theta) plus.minus D_(alpha\/2) sigma_(hat(theta))] "al" (1 - alpha) % "de confianza"$)