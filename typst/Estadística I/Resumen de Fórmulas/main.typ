#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(asignatura: "ei", portada: "banda", rotulo: [FÓRMULAS],
  sup: [Estadística I · Cátedra de Estadística],
  titulo: [Resumen de fórmulas],
  detalle: [Resumen de fórmulas],
  numerar: none)

= Estadística descriptiva univariada

#tener(titulo: none)[Si sus datos constituyen una muestra al azar, utilice «$n$» para simbolizar el tamaño muestral en las expresiones; si sus datos constituyen una población estadística, utilice «$N$» en lugar de «$n$» para simbolizar el tamaño de la población en las fórmulas.]

#formula([Regla empírica de Sturges], $k = [1 + 3,322 log_10 n] approx [1 + log_2 n]$)
#formula([Media aritmética], $overline(x) = 1/n sum_(i=1)^n x_i$)
#formula([Cuartiles], caso: [si los datos son agrupados se toma $n$ en vez de $n+1$],
  $"Posición" Q_i = (i (n+1))/4 quad "con" i = 1, 2 "y" 3$)
#formula([Varianza], $s^2 = 1/(n-1) sum_(i=1)^n (x_i - overline(x))^2$)
#formula([Coeficiente de variación], $"CV" = s/overline(x) dot 100$)
#formula([Rango], $R = x_"máx" - x_"mín"$)
#formula([Rango intercuartílico], $Q_3 - Q_1$)
#formula([Coeficiente de asimetría de Pearson], $A_P = (3 (overline(x) - "Me"))/s$)
#formula([Coeficiente de asimetría de Bowley], $A_B = ((Q_3 - "Me") - ("Me" - Q_1))/(("Me" - Q_1) + (Q_3 - "Me"))$)
#formula([Diagrama de caja], caso: [región de valores alejados],
  $[Q_1 - 3(Q_3 - Q_1); Q_1 - 1,5(Q_3 - Q_1)) union \
  (Q_3 + 1,5(Q_3 - Q_1); Q_3 + 3(Q_3 - Q_1)]$)
#formula([Diagrama de caja], caso: [región de valores muy alejados],
  $(-oo; Q_1 - 3(Q_3 - Q_1)) union (Q_3 + 3(Q_3 - Q_1); oo)$)

= Números índices

#formula([Índice media aritmética simple], caso: [índice de Sauerbeck],
  $I_S^((t)) = (sum_(i=1)^n y_(i t)/y_(i 0))/n times 100$)
#formula([Índice media agregativa simple], caso: [índice de Bradstreet y Dutot],
  $I_(B D)^((t)) = (sum_(i=1)^n y_(i t))/(sum_(i=1)^n y_(i 0)) times 100$)
#formula([Índice de precios de Laspeyres], caso: [en el período $t$],
  $P_L^((t)) = (sum_(i=1)^n p_(i t) q_(i 0))/(sum_(i=1)^n p_(i 0) q_(i 0)) times 100$)
#formula([Índice de precios de Paasche], caso: [en el período $t$],
  $P_P^((t)) = (sum_(i=1)^n p_(i t) q_(i t))/(sum_(i=1)^n p_(i 0) q_(i t)) times 100$)
#formula([Índice de precios de Fisher], caso: [en el período $t$],
  $P_F^((t)) = sqrt(P_L^((t)) P_P^((t)))$)

= Probabilidad básica

#formula([Regla de la adición], $P(A union B) = P(A) + P(B) - P(A inter B)$)
#formula([Probabilidad de $A$ condicionado a $B$], caso: [$P(B) != 0$], $P(A | B) = P(A inter B) / P(B)$)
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

= Variables aleatorias conjuntas

#formula([Distribuciones marginales], caso: [variables discretas],
  $g(x) = sum_y f(x, y) quad quad h(y) = sum_x f(x, y)$)
#formula([Distribuciones marginales], caso: [variables continuas],
  $g(x) = integral_(-oo)^oo f(x, y) dif y quad quad h(y) = integral_(-oo)^oo f(x, y) dif x$)
#formula([Distribución condicional], caso: [siempre que $g(x) > 0$ y $h(y) > 0$, respectivamente],
  $f(y | x) = f(x, y)/g(x) quad quad f(x | y) = f(x, y)/h(y)$)
#formula([Valor esperado de una función $g(X, Y)$], caso: [variables discretas],
  $mu_(g(X,Y)) = E[g(X, Y)] = sum_x sum_y g(x, y) f(x, y)$)
#formula([Valor esperado de una función $g(X, Y)$], caso: [variables continuas],
  $mu_(g(X,Y)) = E[g(X, Y)] = integral_(-oo)^oo integral_(-oo)^oo g(x, y) f(x, y) dif x dif y$)
#formula([Covarianza de $X$ e $Y$], caso: [variables discretas],
  $sigma_(X Y) = E[(X - mu_X)(Y - mu_Y)] = sum_x sum_y (x - mu_X)(y - mu_Y) f(x, y)$)
#formula([Covarianza de $X$ e $Y$], caso: [variables continuas],
  $sigma_(X Y) = E[(X - mu_X)(Y - mu_Y)] = \
  integral_(-oo)^oo integral_(-oo)^oo (x - mu_X)(y - mu_Y) f(x, y) dif x dif y$)
#formula([Covarianza de $X$ e $Y$], $sigma_(X Y) = E(X dot Y) - E(X) dot E(Y)$)
#formula([Coeficiente de correlación lineal de $X$ e $Y$],
  $rho_(X Y) = sigma_(X Y)/(sigma_X dot sigma_Y), quad "con" -1 <= rho_(X Y) <= 1$)

= Distribuciones de probabilidad

#formula([Distribución binomial], caso: [para $x = 0, 1, dots, n$],
  $X tilde "Bin"(n; p) quad quad P(X = x) = binom(n, x) dot p^x dot (1-p)^(n-x) \
  binom(n, x) = (n!)/(x! dot (n-x)!) \
  E(X) = n dot p quad quad V(X) = n dot p dot (1-p)$)
#formula([Distribución hipergeométrica], caso: [para $x = 0, 1, dots, n$, siendo $n <= A$],
  $X tilde "Hiperg."(n, N; A) quad quad P(X = x) = (binom(A, x) dot binom(N - A, n - x))/binom(N, n) \
  E(X) = n dot A/N quad quad V(X) = n dot A/N dot (1 - A/N) dot (N - n)/(N - 1)$)
#formula([Distribución de Poisson], caso: [para $x = 0, 1, 2, dots$],
  $X tilde "Poisson"(lambda) quad quad P(X = x) = (lambda^x dot e^(-lambda))/(x!) \
  E(X) = lambda quad quad V(X) = lambda$)
#formula([Distribución geométrica], caso: [para $x = 1, 2, 3, dots$],
  $X tilde "Geom"(p) quad quad P(X = x) = p dot q^(x-1), quad q = 1 - p \
  E(X) = 1/p quad quad V(X) = (1 - p)/p^2$)
#formula([Distribución normal], caso: [$-oo < x < oo$],
  $X tilde "Normal"(mu_X; sigma_X) quad quad f(x) = 1/(sigma_X sqrt(2 pi)) e^(-(x - mu_X)^2/(2 sigma_X^2)) \
  E(X) = mu_X quad quad V(X) = sigma_X^2$)
#formula([Estandarización de $X$], $Z = (X - mu_X)/sigma_X tilde "Normal"(0; 1)$)

#formula([Distribución gamma], caso: [para $x > 0$, con $alpha > 0$ y $beta > 0$],
  $X tilde Gamma(alpha; beta) quad quad f(x) = 1/(beta^alpha Gamma(alpha)) x^(alpha - 1) e^(-x\/beta) \
  E(X) = alpha dot beta quad quad V(X) = alpha dot beta^2$)
#formula([Distribución exponencial], caso: [para $x > 0$, con $beta > 0$],
  $X tilde "Exp"(beta) quad quad f(x) = 1/beta e^(-x\/beta) \
  E(X) = beta quad quad V(X) = beta^2$)


= Aproximaciones entre distribuciones

#formula([Hipergeométrica a binomial], caso: [cuando $n <= 0,05 N$],
  $X tilde "Hiperg"(n; N; A) -> "Bin"(n, p = A/N)$)
#formula([Binomial a normal], caso: [cuando $n dot p >= 5$ y $n dot (1-p) >= 5$],
  $X tilde "Bin"(n; p) -> "Normal"(mu = n dot p; sigma = sqrt(n dot p dot (1-p)))$)


