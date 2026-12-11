#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: presentacion.with(
  asignatura: ("catedra", (paleta: "pizarra-coral")),
  titulo: [Actualizar los paneles HTML del aula virtual],
  subtitulo: [Del repositorio de GitHub al aula, en cuatro pasos],
  sup: [Cátedra de Estadística · Guía para docentes],
)

== Contenido
#indice()

= El repositorio de los paneles

== ¿Por qué trabajar desde el repositorio?

Todos los paneles están juntos en un repositorio de GitHub. Esa es la ventaja cuando trabajamos con Claude:

#columnas(alinear: top,
  tener(titulo: [EDITANDO EN EL AULA], color: "acento")[
    Claude ve solo el código que le pegamos. No sabe cómo son los otros paneles ni a dónde llevan sus botones.
  ],
  tener(titulo: [DESDE EL REPOSITORIO], color: "ok")[
    Claude ve todos los paneles de las dos asignaturas:
    - el formato: colores, tipografía, botones;
    - todos los enlaces, con su número de `ENLACE`;
    - las imágenes y las fotos que usan.
  ],
)

*Resultado:* el HTML nuevo o corregido queda igual al resto del aula, con el mismo diseño y los enlaces correctos, sin copiar estilos a mano.

== Un repositorio para los paneles

Los paneles HTML que ven los estudiantes (bienvenida, unidades, enlaces, consultas, equipo docente…) se guardan en GitHub:

#enlace("https://github.com/Catedra-de-Estadistica-FCE-UNL/catedra-estadistica-banners")[github.com/Catedra-de-Estadistica-FCE-UNL/catedra-estadistica-banners]

- En el aula, cada panel es un `<iframe>` que muestra *la versión del repositorio*: cuando el archivo cambia, el aula lo muestra sola.
- Los enlaces están en cada panel, numerados con marcas `ENLACE`. Qué enlaces hay o faltan, se le pregunta a Claude.
- *El repositorio manda:* nunca se edita un panel en el aula.
- *Los archivos no se renombran ni se mueven:* de su nombre y su carpeta sale la dirección del `<iframe>`.

== La misma estructura que el aula

Una carpeta por asignatura y, adentro, una por sección del aula:

#tabla(([Carpeta], [Archivos]), columnas: (5.2cm, 1fr), alinear: left + horizon, ancho: 100%, tam: 8.5pt,
  ([Presentación], [`bienvenida.html`]),
  ([Unidades temáticas], [`seleccionar-unidad.html`, `unidad-1.html`, `unidad-2.html`…]),
  ([Actividades evaluativas], [`aatd-1.html`, `aatd-2.html`, `metacognicion.html`, `seleccionar-unidad.html`]),
  ([Exámenes finales], [`notas-y-consulta.html`, `examenes-finales-uso-interno.html`]),
  ([Apps y enlaces de utilidad], [`enlaces.html`]),
  ([Espacios de consulta], [`consulta.html`]),
  ([Materiales para evaluaciones], [`banner.html`, `recursos-para-examen.html`]),
  ([Verificación de matriculación _(LA)_], [`comision-1.html` … `comision-5.html`, `no-cursante.html`]),
  ([_(en la carpeta de la asignatura)_], [`avisos.html`, `equipo-docente.html`, `uso-interno.html`]),
)

= Los cuatro pasos

== El flujo completo

#flujo(
  ([Pull], [traer lo último de GitHub]),
  ([Editar], [pedirle el cambio a Claude]),
  ([Revisar], [las capturas que muestra Claude]),
  ([Push], [publicar el cambio]),
)

Es la misma regla que en typst.app: *pull antes de empezar, push al terminar*. El push es lo que publica: el aula muestra el cambio sola.

#tener(titulo: [TODO SE LO PEDIMOS A CLAUDE], color: "primario")[
  En palabras, sin tocar el código ni GitHub: «hacé un pull», «cambiá el enlace del TP2 en la unidad 2 de LA»,
  «hacé commit y push». Nosotros solo revisamos.
]

== Paso 1 · Pull

Antes de pedir cualquier cambio, traer los últimos cambios de GitHub.

#tener(titulo: [SE LO PEDIMOS A CLAUDE], color: "primario")[«Hacé un pull del repositorio de los banners.»]

#tener(titulo: [SIN PULL], color: "acento")[
  Claude edita una versión vieja del panel y, al publicarla, borramos lo que otra persona ya había actualizado.
]

== Paso 2 · Pedirle el cambio a Claude

Describimos *qué* queremos, no el código. Claude busca el archivo, respeta el diseño y actualiza los enlaces.

#columnas(alinear: top,
  tener(titulo: [CAMBIAR UN ENLACE], color: "primario")[
    «En la unidad 2 de LA, el botón del TP2 tiene que llevar a _(dirección)_.»
  ],
  tener(titulo: [PANEL NUEVO], color: "primario")[
    «Armá el panel de la unidad 5 de EI, igual a los de las otras unidades, con estos materiales: …»
  ],
)

Si falta algún dato (una dirección, el nombre de un material), Claude lo pregunta antes de inventarlo.

== Paso 3 · Revisar lo que hizo Claude

Claude muestra capturas del panel en computadora y en celular. Controlar que:

- el texto, las tildes y el orden de los botones estén bien;
- los botones nuevos lleven a donde tienen que llevar;
- el archivo esté en la carpeta de su asignatura y de su sección (una carpeta nueva solo si el aula tiene una sección nueva, con *el mismo nombre*).

#tener(titulo: [SI ALGO NO ESTÁ BIEN], color: "acento")[
  Se lo decimos a Claude en el mismo chat y lo corrige. No hace falta tocar el archivo a mano.
]

== Paso 4 · Commit y push

El *commit* guarda el cambio con una descripción; el *push* lo sube a GitHub y lo publica: en uno o dos minutos el aula lo muestra.

#columnas(alinear: top,
  [=== Se lo pedimos a Claude
  «Hacé commit y push de los cambios.»   Claude escribe la descripción: revisar que diga *qué* cambió.],
  tener(titulo: [EJEMPLOS], color: "ok")[
    ✓ «LA, unidad 2: enlace al TP2 actualizado»     ✓ «EI: panel nuevo de la unidad 5»     ✗ «cambios», «up»
  ],
)

#tener(titulo: [SIN PUSH], color: "acento")[
  El cambio queda solo en la compu: el aula sigue mostrando la versión anterior.
]

== Cuándo hay que tocar el aula

Solo en dos casos, y Claude avisa en los dos:

#columnas(alinear: top,
  tener(titulo: [PANEL NUEVO], color: "primario")[
    Claude da el `<iframe>` listo para pegar. Se pega *una sola vez*.
  ],
  tener(titulo: [EL PANEL CAMBIÓ DE ALTO], color: "primario")[
    Claude da el `<iframe>` nuevo y se reemplaza el anterior.
  ],
)

+ En el aula, con la edición activada: menú #boton[⋮] del recurso → «Editar ajustes».
+ Pasar al *modo código* (#boton[</>] o «HTML»), pegar el `<iframe>` y guardar.
+ Desactivar la edición y comprobar que el panel se vea.

Todos los `<iframe>`, con su vista previa, están en la portada: #link("https://catedra-estadistica-banners-production.up.railway.app")[catedra-estadistica-banners-production.up.railway.app].

== Para recordar

#flujo(
  ([Pull], [«hacé un pull»]),
  ([Editar], [pedirlo a Claude]),
  ([Revisar], [las capturas]),
  ([Push], [«hacé commit y push»]),
)

#tener(titulo: [DE DÓNDE SALEN LAS DIRECCIONES], color: "primario")[
  Para saber de dónde sacar la dirección de cada material, ver el _Protocolo de edición del aula virtual_.
]
