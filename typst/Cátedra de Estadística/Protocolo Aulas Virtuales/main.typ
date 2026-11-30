#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(
  titulo: [Protocolo de edición del aula virtual],
  subtitulo: [Para todas las asignaturas de la cátedra],
  sup: [Cátedra de Estadística · FCE-UNL],
)

Este protocolo vale para todas las asignaturas de la cátedra. Su objetivo es que el aula se mantenga actualizada y coherente, y que cualquier integrante del equipo pueda modificar un material sin perder la versión de trabajo ni romper los enlaces.

= Cuestiones organizativas

Debajo de cada sección del aula se ubican los archivos vinculados a los Genially y, en cada unidad, el guion de clases. Todos deben mantenerse actualizados y coherentes entre sí.

== Dónde se guardan las versiones de trabajo

La última versión de cada material se conserva según su tipo:

#tabla(([Tipo de material], [Dónde está la versión de trabajo]), columnas: (4.6cm, 1fr), alinear: left + horizon, ancho: 100%, tam: 11pt,
  ([Documentos de texto (cuadernos, trabajos prácticos, guías, programas, protocolos)], [En los proyectos de Typst de la cátedra. En el aula se sube el PDF compilado.]),
  ([Guion de clases], [En PowerPoint, en la sección de cada unidad.]),
  ([Otros archivos (planillas, tableros y actividades en HTML, videos, bases de datos)], [Vinculados al Drive de la cátedra o subidos como recurso oculto pero disponible.]),
)

== Archivos vinculados a los Genially

- Se ubican debajo de cada sección.
- Están disponibles pero no visibles en el aula: los estudiantes acceden a ellos desde el Genially.
- Se abren siempre en ventana emergente y muestran su fecha de modificación.
- Se debe respetar el formato de los archivos existentes.

= Al agregar o modificar un archivo

+ Actualizar la versión de trabajo en el lugar que le corresponde según el punto 1.1: el proyecto de Typst, el PowerPoint de la unidad o el Drive de la cátedra.
+ Para un archivo nuevo, hacer una copia de uno existente y luego modificarla, así se conserva el formato.
+ Subir el archivo debajo de la sección como disponible pero no visible.
+ En «Apariencia», elegir «Mostrar: En ventana emergente» y tildar «Mostrar fecha de subida/modificación».
+ Actualizar el link en el Genially cada vez que se modifica el archivo.

#tener(titulo: [Antes de terminar, controlar que], en-linea: true, color: "primario", borde: 3pt)[el archivo figure como «Disponible pero no visible en la página del curso», muestre la fecha de modificación, se abra en ventana emergente desde el Genially y que la versión de trabajo haya quedado actualizada.]
