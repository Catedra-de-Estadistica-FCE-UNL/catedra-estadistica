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
- Tomar asistencia en el aula virtual: matricular manualmente a quienes falten y consten en actas o en la planilla de cursado.
- Los estudiantes muestran su DNI. Se ubican intercalando libres y regulares, al lado y detrás, y según el tema asignado, si corresponde.
- Los estudiantes deben dejar sus pertenencias al frente; solo pueden conservar hojas borrador.
- Remarcar que cualquier incumplimiento del protocolo implica la finalización inmediata del examen. Del incumplimiento se deja constancia por escrito, con la firma del docente y del estudiante, avisando inmediatamente al titular.

#encargados
- Cuando todos los estudiantes están en condiciones de comenzar el examen, se hacen visibles las tareas.

= Durante el examen

#encargados
- Cotejar la cantidad de estudiantes presentes en el aula con los que figuran en la tarea de entrega.

#general
- Circular por el aula y supervisar el desarrollo del examen.

= Finalización del examen

#encargados
- Cuando finaliza el tiempo, hacer visibles las pestañas ocultas y ocultar la tarea para la corrección.
- Descargar las entregas y subirlas a la carpeta correspondiente.
- Cargar los temarios en el repositorio.
- Publicar en el aula virtual la fecha de entrega de notas y la clase de consulta de exámenes (si corresponde).
- En exámenes finales, enviar un correo a Bedelía informando la clase de consulta y la fecha de entrega de notas (el formato está en la pestaña correspondiente).

= Control de conexiones (registro de IP)

Permite verificar que las entregas se hayan realizado desde la red de la facultad.

#encargados
- Una vez cerrada la tarea, ingresar al curso y seleccionar *Informes → Registros*.
- Configurar los filtros: _Todos los participantes_, el día del examen, _Todas las actividades_ y _Todas las acciones_. Seleccionar *Conseguir estos registros*.
- Al pie de la tabla, descargar los datos en formato Excel. Si se tomaron varios temas, se descarga un único archivo del día (incluye todas las tareas).
- Subir el archivo a Claude junto con el pedido que figura abajo y guardar el informe obtenido en la carpeta correspondiente, junto con las entregas.
- Si el informe señala algún cambio de IP antes de la entrega, comunicarlo al equipo para su análisis antes de la corrección.

#tener(titulo: [Pedido para Claude], en-linea: true, color: "primario", borde: 3pt)[
  _Adjunto el registro de Moodle del examen del día FECHA. Revisá, entre las HORA DE APERTURA y las HORA DE CIERRE (más 15 minutos), si algún estudiante cambió de dirección IP. Identificá la IP de la red de la facultad, indicá desde qué IP realizó cada estudiante su entrega y, para quienes aparezcan con otra IP, si fue antes o después de entregar y qué acciones realizó. Separá los resultados por tarea o tema._
]

#tener(titulo: [Criterios de lectura del informe], en-linea: true, color: "primario", borde: 3pt)[
  - La IP que se repite en casi todos los registros corresponde a la red de la facultad.
  - Un cambio de IP *después* de la entrega (por ejemplo, para consultar el estado del envío desde el celular) no constituye una irregularidad.
  - Un cambio de IP *antes* de la entrega indica que el estudiante accedió al aula desde otra red durante el examen y debe analizarse.
  - El registro no detecta el uso de otro dispositivo sin ingresar al aula con el usuario del estudiante; es un indicio complementario de la supervisión en el aula.
]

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