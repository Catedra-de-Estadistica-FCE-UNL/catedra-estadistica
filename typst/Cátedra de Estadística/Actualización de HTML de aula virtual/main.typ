#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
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

#v(4pt)
*Resultado:* el HTML nuevo o corregido queda igual al resto del aula, con el mismo diseño y los enlaces correctos, sin copiar estilos a mano.

== Un repositorio para los paneles

Los paneles HTML que ven los estudiantes (bienvenida, unidades, enlaces, consultas, equipo docente…) se guardan en GitHub:

#enlace("https://github.com/Catedra-de-Estadistica-FCE-UNL/catedra-estadistica-banners")[github.com/Catedra-de-Estadistica-FCE-UNL/catedra-estadistica-banners]

- El repositorio tiene la *versión de trabajo* de cada panel. El aula tiene una copia pegada.
- `ENLACES.md` es el inventario de todos los enlaces de los paneles, con su número de `ENLACE`.

#tener(titulo: [EL REPOSITORIO MANDA], color: "acento")[
  Si se cambia un panel directamente en el aula, el cambio se pierde la próxima vez que alguien copie el archivo
  desde el repositorio. *Todo cambio se hace primero en el archivo.*
]

== La misma estructura que el aula

Una carpeta por asignatura y, adentro, una carpeta por sección del aula:

#tabla(([Carpeta], [Archivos]), columnas: (5.2cm, 1fr), alinear: left + horizon, ancho: 100%, tam: 8.5pt,
  ([Presentación], [`bienvenida.html`]),
  ([Unidades temáticas], [`seleccionar-unidad.html`, `unidad-1.html` … `unidad-4.html`]),
  ([Actividades evaluativas], [`aatd-1.html`, `aatd-2.html`, `metacognicion.html`, `seleccionar-unidad.html`]),
  ([Apps y enlaces de utilidad], [`enlaces.html`]),
  ([Espacios de consulta], [`consulta.html`]),
  ([Materiales para evaluaciones], [`banner.html`, `recursos-para-examen.html`]),
  ([_(en la carpeta de la asignatura)_], [`equipo-docente.html`, `uso-interno.html`]),
)

= Los cuatro pasos

== El flujo completo

#flujo(
  ([Pull], [traer lo último de GitHub]),
  ([Editar], [pedirle el cambio a Claude]),
  ([Copiar], [el archivo al aula]),
  ([Push], [guardar el cambio en GitHub]),
)

#v(6pt)
Es la misma regla que en typst.app: *pull antes de empezar, push al terminar*. Lo nuevo es el paso 3: pegar el panel en el aula.

#v(4pt)
#tener(titulo: [LOS PASOS 1, 2 Y 4 SE LOS PEDIMOS A CLAUDE], color: "primario")[
  En palabras, sin tocar el código ni GitHub: «hacé un pull», «cambiá el enlace del TP2 en la unidad 2 de LA»,
  «hacé commit y push». El paso 3 lo hacemos siempre nosotros, en el aula.
]

== Paso 1 · Pull

Antes de pedir cualquier cambio, traer los últimos cambios de GitHub.

#tener(titulo: [SE LO PEDIMOS A CLAUDE], color: "primario")[«Hacé un pull del repositorio de los banners.»]

#v(4pt)
#tener(titulo: [SIN PULL], color: "acento")[
  Claude edita una versión vieja del panel y, al pegarla en el aula, borramos lo que otra persona ya había actualizado.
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

#v(4pt)
Si falta algún dato (una dirección, el nombre de un material), Claude lo pregunta antes de inventarlo.

== Paso 2 · Revisar lo que hizo Claude

Antes de pegar el panel en el aula, controlar que:

- el archivo esté en la carpeta de su asignatura y de su sección (una carpeta nueva solo si el aula tiene una sección nueva, con *el mismo nombre*);
- un panel nuevo se haya hecho copiando uno existente, así conserva el diseño y las marcas `ENLACE`;
- si cambió un enlace, también se haya actualizado `ENLACES.md`.

#v(4pt)
#tener(titulo: [SI ALGO NO ESTÁ BIEN], color: "acento")[
  Se lo decimos a Claude en el mismo chat y lo corrige. No hace falta tocar el archivo a mano.
]

== Paso 3 · Copiar el panel al aula

+ En VS Code, abrir el archivo, seleccionar todo con #boton[Ctrl + A] y copiar con #boton[Ctrl + C].
+ En el aula, con la edición activada: menú #boton[⋮] del panel → «Editar ajustes».
+ Pasar al *modo código* (#boton[</>] o «HTML»), seleccionar todo el código, pegar encima y guardar.
+ Desactivar la edición y *probar los botones* que cambiaron.

#v(4pt)
#tener(titulo: [CUIDADOS], color: "acento")[
  - Nunca editar el panel en modo visual: el editor puede borrar el diseño.
  - Si algo se rompe, volver a pegar el archivo del repositorio: es la copia buena.
]

== Paso 4 · Commit y push

El *commit* guarda el cambio con una descripción; el *push* lo sube a GitHub para que lo vea el resto.

#columnas(alinear: top,
  [=== Se lo pedimos a Claude
  «Hacé commit y push de los cambios.»   Claude escribe la descripción: revisar que diga *qué* cambió.],
  tener(titulo: [EJEMPLOS], color: "ok")[
    ✓ «LA, unidad 2: enlace al TP2 actualizado»     ✓ «EI: panel nuevo de la unidad 5»     ✗ «cambios», «up»
  ],
)

#v(4pt)
#tener(titulo: [SIN PUSH], color: "acento")[
  El aula queda con un cambio que GitHub no tiene. El próximo que copie el archivo desde el repositorio lo borra.
]

== Para recordar

#flujo(
  ([Pull], [«hacé un pull»]),
  ([Editar], [pedirlo a Claude y revisar]),
  ([Copiar], [en modo código y probar los botones]),
  ([Push], [«hacé commit y push»]),
)

#v(6pt)
#tener(titulo: [SI CAMBIA UN ENLACE], color: "primario")[
  Además del panel, se actualiza `ENLACES.md`. Para saber de dónde sacar la dirección de cada material,
  ver el _Protocolo de edición del aula virtual_.
]
