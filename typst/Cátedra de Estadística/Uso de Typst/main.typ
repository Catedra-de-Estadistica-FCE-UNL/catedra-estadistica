#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
#show: presentacion.with(
  asignatura: ("catedra", (paleta: "pizarra-coral")),
  titulo: [Uso elemental de Typst],
  subtitulo: [Cómo trabajamos los materiales de la cátedra en typst.app],
  sup: [Cátedra de Estadística · Guía para docentes],
)

== Contenido
#indice()

= Typst y la cátedra

== ¿Qué es Typst?

Typst es un sistema para escribir documentos: se escribe texto con algunas marcas y Typst arma el PDF al instante.

- Todos los materiales usan *la misma plantilla* (el paquete de la cátedra), así que se ven iguales sin que nadie tenga que darles formato.
- Cada documento es un *proyecto* en typst.app, guardado también en GitHub.

#v(4pt)
#flujo(
  ([Escribimos], [el texto en `main.typ`]),
  ([Typst compila], [con la plantilla de la cátedra]),
  ([Vemos el PDF], [en la vista previa, al instante]),
)

== La pantalla de inicio

#columnas(anchos: (3fr, 2fr),
  captura(image("src/pantalla-inicio.png"), alto: 5.6cm, recorte: (3%, 5%, 60%, 82%), marcas: (
    (5%, 23.5%, 52.5%, 31.5%),
    (5%, 58%, 21%, 21%),
  )),
  leyenda(
    [*Proyectos y carpetas.* Hay una carpeta por asignatura y una para la cátedra. Adentro están los documentos.],
    [*El paquete.* Es la plantilla que da estilo a todos los documentos.],
  ),
)

== El paquete: la plantilla de todos los documentos

#columnas(anchos: (2fr, 3fr),
  captura(image("src/proyecto-paquete.png"), alto: 6cm, recorte: (3%, 5%, 29%, 52%), marcas: (
    (4.6%, 14.6%, 23.2%, 3.6%),
    (4.6%, 38.3%, 23.2%, 3.6%, 1),
    (4.6%, 30.5%, 23.2%, 7.4%),
    (4.6%, 46.2%, 23.2%, 3.4%),
  )),
  [
    #leyenda(
      [`src/` y `lib.typ`: el código de la plantilla (colores, cajas, tablas, gráficos…).],
      [`GUIA.md` y `CLAUDE.md`: las instrucciones para escribir documentos.],
      [`typst.toml`: nombre y versión del paquete.],
    )
    #tener(titulo: [NO SE TOCA], color: "acento")[Lo mantiene Jonatán. Si falta algo, lo agrega él.]
  ],
)

== La plantilla no se toca

#tener(titulo: [BAJO NINGÚN CONCEPTO], color: "acento")[
  Los docentes *no* abren ni modifican el proyecto `plantilla-typst-catedra-estadistica`: ni su código, ni sus guías, ni su versión.
]

#v(2pt)
Todos los documentos de la cátedra dependen de ese único paquete. Un error ahí no queda en un documento: *se arrastra a todos*.

#v(2pt)
#flujo(
  ([Un error], [en la plantilla]),
  ([Se publica], [el paquete]),
  ([Se rompen], [cuadernos, TP, parciales, programas…]),
)

#v(2pt)
*Si falta algo:* el documento se hace igual y queda un aviso para Jonatán, que lo agrega a la plantilla para todos (última diapositiva).

== Cada documento importa el paquete

Las dos primeras líneas de todo `main.typ` cargan el paquete y eligen la plantilla:

```typ
#import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
#show: cuaderno.with(asignatura: "ea", unidad: 1, titulo: [...])
```

- `cuaderno`, `tp`, `consigna`, `examen`, `documento` o `presentacion`: una plantilla por tipo de documento.
- `asignatura: "ea"` elige la asignatura: nombre, pie de página y colores.
- Después se escribe el contenido con los componentes del paquete: `defi`, `tabla`, `actividad`, `solucion`…

== Si trabajamos con IA

#columnas(anchos: (2fr, 3fr),
  captura(image("src/proyecto-paquete-vista1.png"), marcas: (
    (2.5%, 33%, 39.5%, 19%),
    (2.5%, 57%, 39.5%, 19%),
  )),
  leyenda(
    [`CLAUDE.md`: qué es el paquete y dónde están los documentos.],
    [`GUIA.md`: cómo escribir un documento con el paquete y qué reglas seguir.],
  ),
)

#tener(titulo: [RECOMENDACIÓN], color: "primario")[
  Pasarle siempre a la IA el repositorio de los materiales, que ya los incluye:
  #link("https://github.com/Catedra-de-Estadistica-FCE-UNL/catedra-estadistica")[github.com/Catedra-de-Estadistica-FCE-UNL/catedra-estadistica]. \
  En última instancia, la organización completa:
  #link("https://github.com/orgs/Catedra-de-Estadistica-FCE-UNL/repositories")[github.com/orgs/Catedra-de-Estadistica-FCE-UNL].
]

= Un proyecto por dentro

== Una carpeta por asignatura

#captura(image("src/proyecto-ea-pantalla-inicio.png"), recorte: (4%, 21.5%, 90%, 56.5%), marcas: (
  (5.2%, 27.2%, 20.7%, 28%),
  (26.2%, 27.2%, 62.7%, 28%),
))

#v(4pt)
#columnas(alinear: top,
  leyenda([*Carpetas*: agrupan proyectos, como _TP y Resoluciones_ o _Cuadernos Interactivos de Estudio_.]),
  leyenda(desde: 2, [*Proyectos*: cada uno es un documento. Se abre con un clic.]),
)

== La vista de un proyecto

#columnas(anchos: (auto, 1fr), espacio: 0.45cm,
  captura(image("src/proyecto-ea-u1.png"), alto: 5.6cm, marcas: (
    (29%, 1.3%, 45.3%, 3%),
    (x: 4.2%, y: 5.1%, ancho: 10.7%, alto: 94%, insignia: center + horizon),
    (15.5%, 5.1%, 21.2%, 3.4%),
    (x: 15.5%, y: 9.4%, ancho: 41.3%, alto: 89.6%, insignia: center + horizon),
    (x: 57.6%, y: 9.4%, ancho: 41.4%, alto: 89.6%, insignia: center + horizon),
    (84.1%, 5.1%, 7.7%, 3.4%),
    (95.7%, 5.1%, 3.1%, 3.4%),
  )),
  {
    set text(size: 9pt)
    leyenda(espacio: 0.5em,
      [Ruta: dónde está el proyecto],
      [Archivos del proyecto],
      [Barra de marcado y comentarios],
      [Código: el texto que escribimos],
      [Vista previa del PDF],
      [Sincronizar con GitHub],
      [Descargar el PDF],
    )
  },
)

== El explorador de archivos

#columnas(anchos: (2fr, 3fr),
  captura(image("src/proyecto-ea-u1-vista2.png"), marcas: (
    (7%, 6%, 17%, 21%),
    (54%, 14%, 24.5%, 14.5%),
    (81.5%, 14%, 13%, 14.5%),
    (28.5%, 37.5%, 70.5%, 15.5%),
  )),
  leyenda(
    [Muestra u oculta el panel de archivos.],
    [Nuevo archivo y nueva carpeta.],
    [Más opciones.],
    [`main.typ` es el documento. El ojo indica cuál se ve en la vista previa.],
  ),
)

= GitHub: pull y push

== Antes de empezar y al terminar

#columnas(anchos: (2fr, 3fr),
  captura(image("src/proyecto-ea-u1-vista1.png"), marcas: (
    (16.5%, 32%, 10.5%, 21%),
    (27%, 32%, 29.5%, 21%),
  )),
  leyenda(
    [*Pull* #boton[↓]: trae los últimos cambios. *Siempre antes de empezar.*],
    [*Push* #boton[↑]: guarda nuestros cambios en GitHub. *Siempre al terminar.* Al lado se ve cuándo fue la última sincronización.],
  ),
)

#v(2pt)
#flujo(
  ([Pull #boton[↓]], [al abrir el proyecto]),
  ([Editar], [el documento]),
  ([Push #boton[↑]], [con una descripción del cambio]),
)

== ¿Por qué es tan importante?

GitHub guarda *la copia común* de todos los materiales. Desde ahí trabajan typst.app, quienes editan en su computadora y la IA.

#tener(titulo: [SI NO SE HACE PULL Y PUSH], color: "acento")[
  - Sin *pull*, editamos una versión vieja y podemos pisar el trabajo de otra persona.
  - Sin *push*, nuestros cambios quedan solo en typst.app: nadie más los ve.
]

#columnas(alinear: top,
  [=== Al hacer push se pide una descripción
  Tiene que decir *qué* cambió, para encontrarlo después.],
  tener(titulo: [EJEMPLOS], color: "ok")[
    ✓ «TP2: corrijo el inciso c de la actividad 3» \
    ✗ «cambios», «up»
  ],
)

= Comentarios

== Dejar un comentario

#columnas(alinear: top,
  [
    #captura(image("src/proyecto-ea-u1-vista3.png"), alto: 3.7cm, marcas: (
      (13%, 81%, 86.5%, 7.5%),
      (88%, 4.5%, 9.5%, 13.5%),
    ))
    #leyenda(
      [Ubicarse en la línea que se quiere comentar.],
      [Apretar el botón del globo (el último de la barra).],
    )
  ],
  [
    #captura(image("src/proyecto-ea-u1-vista4.png"), alto: 3.7cm, marcas: (
      (3.5%, 72%, 64%, 16.5%, 3),
    ))
    #leyenda(desde: 3, [Escribir el comentario y confirmar con ✓.])
  ],
)

== Ver los comentarios

#columnas(anchos: (3fr, 2fr),
  captura(image("src/proyecto-ea-u1-vista5.png"), recorte: (0%, 4%, 62%, 84%), marcas: (
    (2.6%, 58.5%, 5.4%, 9.8%),
    (10.8%, 41.5%, 38.4%, 11.3%),
    (10.9%, 61.4%, 38.3%, 19%),
    (52.5%, 55.3%, 6%, 4.8%),
  )),
  leyenda(
    [Botón del lápiz: _See issues and suggestions_.],
    [Apartado _Comments_.],
    [Cada comentario: responder, resolver (✓) o borrar.],
    [La línea comentada queda marcada en el código.],
  ),
)

= Descargar el PDF

== Exportar el PDF

#columnas(anchos: (1fr, 1fr),
  captura(image("src/proyecto-ea-u1-vista6.png"), marcas: (
    (76%, 32.5%, 11%, 20%),
    (87%, 32.5%, 6%, 20%),
  )),
  leyenda(
    [*Quick export (PDF)*: descarga el PDF del documento.],
    [La flecha muestra más opciones de exportación.],
  ),
)

== Para recordar

#flujo(
  ([Pull #boton[↓]], [antes de empezar]),
  ([Editar], [con los componentes del paquete]),
  ([Revisar], [comentarios con el globo]),
  ([Push #boton[↑]], [con una descripción clara]),
  ([PDF], [Quick export]),
)

#v(6pt)
#tener(titulo: [¿FALTA ALGO EN LA PLANTILLA?], color: "primario")[
  *El documento se hace igual.* La IA resuelve esa parte de forma provisoria y deja un aviso al principio del PDF
  para Jonatán, que agrega lo que falta al paquete y vuelve a parametrizar el documento.
]
