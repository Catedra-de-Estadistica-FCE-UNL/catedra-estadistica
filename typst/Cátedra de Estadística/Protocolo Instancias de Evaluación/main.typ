#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(
  titulo: [Protocolo para instancias de evaluación],
  subtitulo: [Organización · Para todas las asignaturas de la cátedra],
  sup: [Cátedra de Estadística · FCE-UNL],
  numerar: none,
)

#let encargados = heading(level: 2)[#etiqueta[Encargados de carrera]]
#let general = heading(level: 2)[#etiqueta[Todo el equipo]]

= Antes del examen

Preparación del aula física y virtual.

#encargados
- Cambiar la clave de matriculación de los grupos en exámenes finales o constatar que esté cerrada la autoselección de grupo.
- Verificar que todos los integrantes de los grupos consten en actas (en exámenes finales) o figuren como habilitados en la planilla de cursado.
- Ocultar las pestañas de contenidos y dejar visibles solo las relacionadas con la instancia de evaluación.

#general
- Verificar que las computadoras no tengan conexión a internet.
- Verificar que esté disponible el software necesario.
- Ante cualquier inconveniente técnico, comunicarse con el interno 137 de Informática.
- En lo posible, reservar sillas al frente del aula para que los estudiantes depositen sus pertenencias.

== Escribir en el pizarrón
- Hora de inicio.
- Hora de finalización (para libres y regulares, si corresponde).
- Fecha de entrega de notas (si corresponde).
- Clase de consulta de exámenes (si corresponde).

== Asistencia e ingreso
- Tomar asistencia en el aula virtual: borrar del grupo correspondiente a los ausentes y matricular manualmente a quienes falten y consten en actas (o en la planilla de cursado).
- Los estudiantes muestran su DNI. Se ubican intercalando libres y regulares, al lado y detrás, y según el tema asignado, si corresponde.
- Los estudiantes deben dejar sus pertenencias al frente; solo pueden conservar hojas borrador.
- Remarcar que cualquier incumplimiento del protocolo implica la finalización inmediata del examen. Del incumplimiento se deja constancia por escrito, con la firma del docente y del estudiante.

#encargados
- Cuando todos los estudiantes están en condiciones de comenzar el examen, se hacen visibles las tareas.

= Durante el examen

#encargados
- Cotejar la cantidad de estudiantes con los grupos matriculados.

#general
- Circular por el aula y supervisar el desarrollo del examen.

= Finalización del examen

#encargados
- Cuando finaliza el tiempo, se hacen visibles las pestañas ocultas, se oculta la tarea para la corrección y se descargan las entregas, que luego se suben a la carpeta correspondiente; además, se cargan los temarios en el repositorio. De esto se ocupa el encargado designado de la materia.
- En exámenes finales, los responsables de cada carrera envían un correo a Bedelía informando la clase de consulta y la fecha de entrega de notas (el formato está en la pestaña correspondiente).

= Para la corrección del examen

- Agendar la fecha límite para la corrección de los exámenes.
- A medida que se corrige, deben registrarse las notas en el Excel correspondiente (quien inicia la corrección carga cero en los demás ítems de la rúbrica para poder guardar).

#tener(titulo: [Criterios de corrección], en-linea: true, color: "primario", borde: 3pt)[
  - Para asignar el puntaje correspondiente, se debe cotejar la resolución con las rúbricas; ante dudas, consultar en el grupo de Telegram.
  - Se deben señalar con resaltador los errores, aunque no sean penalizados en el puntaje.
  - Los comentarios de retroalimentación deben ser escuetos y orientados a la reflexión sobre lo que hizo el estudiante (no sobre lo que debió responder).
  - Si el ejercicio está bien resuelto, se coloca un tilde verde; si el procedimiento está totalmente mal, una cruz roja.
]

= Para la entrega de notas

#encargados
- Al terminar la corrección, se descargan los archivos de retroalimentación (de a uno) y el Excel de calificaciones, y se suben a la carpeta correspondiente. De esto se ocupa el encargado designado de la materia.
- En exámenes finales: pasada la clase de consulta, se oculta la tarea y se suben las notas al SIU. Transcurridos 60 días, se vacían y eliminan los grupos y las entregas correspondientes.