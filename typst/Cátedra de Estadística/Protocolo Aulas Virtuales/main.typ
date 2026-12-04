 #import "@local/plantilla-typst-catedra-estadistica:0.2.0": *
#show: documento.with(
  titulo: [Protocolo de edición del aula virtual],
  subtitulo: [Para todas las asignaturas de la cátedra],
  sup: [Cátedra de Estadística · FCE-UNL],
)
// hola
 
Este protocolo vale para todas las asignaturas de la cátedra. Su objetivo es que el aula se mantenga actualizada y coherente, y que cualquier integrante del equipo pueda modificar un material sin perder la versión de trabajo ni romper los enlaces.

= Cómo está organizada el aula

El aula funciona en dos niveles:

- *Paneles HTML interactivos (nivel visible).* Son los bloques con diseño que ven los estudiantes en cada sección: encabezado de la materia, bienvenida, unidades, apps y enlaces de utilidad, espacios de consulta, avisos de examen, equipo docente y panel de uso interno. Cada panel está pegado en el editor del aula (modo código) y sus botones contienen los enlaces a los materiales.
- *Materiales enlazados (nivel oculto).* Son los archivos a los que apuntan los botones de los paneles. Según su tipo, están en el Drive de la cátedra o subidos al aula como recurso oculto pero disponible.

Por eso, *cada vez que un material cambia de dirección, hay que actualizar el enlace en el panel que lo contiene* (ver sección 3).

== Dónde está cada material y cómo llega al aula

#tabla(([Tipo de material], [Versión de trabajo], [Cómo llega al panel]), columnas: (3.8cm, 1fr, 1fr), alinear: left + horizon, ancho: 100%, tam: 10pt,
  ([Documentos de texto (cuadernos, trabajos prácticos, guías, programas, protocolos)], [En los proyectos de Typst de la cátedra. Cada cierto tiempo se compilan y el PDF se actualiza en el Drive.], [El botón enlaza al archivo del Drive. Si se reemplaza la versión del archivo, el enlace no cambia y el aula se actualiza sola.]),
  ([Guiones de clase], [En PowerPoint, en el Drive de la cátedra. Se editan directamente allí.], [El botón enlaza al archivo del Drive, así que el aula siempre muestra la última versión. Las clases se presentan desde ese mismo archivo.]),
  ([Archivos HTML secundarios (actividades, tableros, recursos interactivos)], [Archivo HTML guardado en el Drive de la cátedra.], [Se suben debajo de la sección del aula como recurso *oculto pero disponible*, y su dirección se pega en el botón del panel.]),
  ([Otros archivos (planillas, videos, bases de datos)], [En el Drive de la cátedra.], [El botón enlaza al Drive, o al recurso oculto pero disponible si se subió al aula.]),
)

#tener(titulo: [Para no romper enlaces], en-linea: true, color: "primario", borde: 3pt)[
- *En el Drive:* para actualizar un PDF o un PowerPoint, no lo borres ni subas uno nuevo. Usá clic derecho → «Información del archivo» → «Administrar versiones» → «Subir versión nueva». Así se conserva el mismo enlace.
- *En el aula:* para actualizar un archivo HTML secundario, entrá al mismo recurso («Editar ajustes») y reemplazá el archivo. Si en cambio se crea un recurso nuevo, su dirección es otra y hay que cambiarla en el panel.
]

= Al agregar o modificar un archivo

+ Actualizar la versión de trabajo en el lugar que le corresponde según la tabla del punto 1.1: el proyecto de Typst o el Drive de la cátedra.
+ Para un archivo nuevo, hacer una copia de uno existente y luego modificarla, así se conserva el formato.
+ *Si es un documento de texto o un guion:* actualizarlo en el Drive con «Subir versión nueva». El enlace del panel no se toca.
+ *Si es un archivo HTML secundario:* subirlo debajo de la sección como recurso disponible pero no visible. En «Apariencia», elegir «Mostrar: En ventana emergente» y tildar «Mostrar fecha de subida/modificación».
+ *Si el material es nuevo o cambió su dirección:* copiar la nueva dirección y pegarla en el botón correspondiente del panel HTML (ver sección 3).

#tener(titulo: [Antes de terminar, controlar que], en-linea: true, color: "primario", borde: 3pt)[
- el archivo figure como «Disponible pero no visible en la página del curso»;
- muestre la fecha de modificación y se abra en ventana emergente;
- el botón del panel HTML lleve al archivo correcto (probarlo haciendo clic con la edición desactivada).
]

= Cómo cambiar un enlace en un panel HTML

== Cómo obtener la dirección del material

- *Archivo del Drive:* en el Drive, clic derecho sobre el archivo → «Compartir» → «Copiar vínculo». Verificar que el acceso permita verlo a quienes tienen el enlace.
- *Recurso oculto pero disponible del aula:* con la edición activada, abrir el recurso y copiar la dirección que aparece en la barra del navegador (tiene la forma `.../mod/resource/view.php?id=...`).

== Cómo localizar el enlace dentro del panel

+ Activar la edición del aula.
+ En el panel que se quiere modificar, abrir el menú de tres puntos (⋮) → «Editar ajustes».
+ En el editor, pasar al *modo código*: botón `</>` o «HTML» (si no se ve, tocar «Mostrar más botones»).
+ Buscar con *Ctrl + F* la palabra `ENLACE`. Cada botón está entre dos marcas bien visibles:

  `▼▼▼ ENLACE 3: "Trabajo Práctico" ▼▼▼` … `▲▲▲ FIN ENLACE 3 ▲▲▲`

  El comentario indica a qué botón corresponde ese enlace.
+ Entre esas marcas, ubicar `href="..."` y reemplazar *todo lo que está entre las comillas* por la nueva dirección, sin borrar las comillas.
+ Guardar los cambios y probar el botón con la edición desactivada.

== Cuidados

- El aula reescribe los enlaces vacíos (`href="#"`) como la dirección de la propia página. Por eso siempre hay que reemplazar todo el contenido entre comillas, no solo el símbolo `#`.
- Los enlaces marcados *NO TOCAR* (en el panel de apps: «Sitios de interés» y «Volver») sirven para cambiar de pantalla dentro del mismo panel y no deben modificarse.
- En el panel del equipo docente, las fotos se ubican igual: buscar `FOTO` y reemplazar lo que está entre las comillas de `src="..."`.
- No editar el panel en modo visual (sin código): el editor puede borrar el diseño. Ante cualquier error, volver a pegar el código original del panel, que se guarda en el Drive de la cátedra.
- Los paneles de uso interno y los archivos internos deben quedar siempre «Ocultado a los estudiantes».