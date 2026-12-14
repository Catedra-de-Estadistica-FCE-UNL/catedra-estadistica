#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: documento.with(
  asignatura: ("catedra", (paleta: "pizarra-coral")),
  titulo: [Manual para docentes],
  subtitulo: [El bot de profes, los bots de las asignaturas y el cronograma en Google Sheets],
  sup: [Cátedra de Estadística · Guía para docentes],
  detalle: [Manual para docentes · Bots de Telegram],
)

La cátedra tiene un bot de Telegram por asignatura, para los estudiantes, y un *bot de profes*, para el equipo docente.
Con el bot de profes se lleva la agenda de tareas de la cátedra, se ve qué se cursa cada día, se leen las consultas
de los estudiantes, se suspenden clases y se publican materiales. Los bots de las asignaturas toman las clases, los
feriados y las evaluaciones de un *cronograma en Google Sheets*, que el equipo docente también edita a mano.

#tabla(([Para…], [se usa…], [Sección]), columnas: (1fr, 5.2cm, 1.6cm), alinear: (left + horizon, left + horizon, center + horizon), ancho: 100%,
  ([ver y actualizar mis tareas, o crear una nueva], [`/tareas`], [@tareas]),
  ([elegir cuándo me llega el recordatorio de tareas y qué avisos de tareas recibo], [`/mis_recordatorios`], [@recordatorios]),
  ([saber qué comisiones cursan hoy y qué ven], [`/hoy`], [@hoy]),
  ([leer un protocolo o una guía de la cátedra], [`/guias`], [@guias]),
  ([leer las consultas anónimas de los estudiantes], [`/consultas`], [@consultas]),
  ([suspender una clase, recuperarla o quitar la suspensión], [`/suspender`, `/suspensiones`], [@suspender]),
  ([mostrar u ocultar la resolución de un TP], [`/publicar`, `/ocultar`], [@publicar]),
  ([revisar qué está publicado y si el cronograma tiene errores], [`/estado`], [@estado]),
  ([agregar una clase extra, un tema propio o un horario], [la planilla del cronograma], [@cronograma]),
)

= Los bots

== Qué ven los estudiantes

Cada estudiante elige su comisión la primera vez que le escribe al bot de su asignatura. Desde ahí ve solo lo de su
comisión: sus clases, sus días de cursado y los feriados que le sacan una clase. Conviene conocer estos comandos para
poder orientarlos.

#tabla(([Comando], [Qué muestra]), columnas: (3.6cm, 1fr), alinear: left + horizon, ancho: 100%,
  ([`/hoy`], [Si hoy hay clase (o si es feriado o se suspendió), el horario, lo que se ve esta semana y si mañana hay
    parcial o entrega.]),
  ([`/semana`], [Lo que hay de lunes a domingo: temas, páginas del cuaderno, ejercicios del TP, evaluaciones y feriados.]),
  ([`/fechas`, `/calendario`], [Lo que viene en el cronograma; `/calendario` lo da como archivo para el calendario del celular.]),
  ([`/material`, `/enlaces`], [Los materiales por unidad y los enlaces al aula virtual.]),
  ([`/feriados`], [Los feriados, asuetos y períodos del calendario académico, mes por mes.]),
  ([`/condiciones`], [Cómo se evalúa, con un botón por instancia (Parcial 1, AATD 1…).]),
  ([`/comision`], [Cambiar de comisión; muestra también el horario, el aula y los docentes.]),
  ([`/preguntar`], [Manda una duda sobre los temas de la asignatura. Es *anónima*: no recibe respuesta personal.]),
  ([`/reportar_error`], [Cuenta algo que no anda (un enlace roto, una fecha equivocada). También es anónimo.]),
  ([`/recordatorios`], [Elige si recibe avisos de clases, parciales y entregas (todo, solo parciales y entregas, o
    nada). Con las dos primeras opciones también le llegan los avisos de la cátedra.]),
)

#tener(titulo: [Lo que sale del cronograma])[
  `/hoy`, `/semana`, `/fechas`, `/calendario` y los recordatorios salen del cronograma de la planilla.
  Un cambio en la planilla les llega a los estudiantes en unos 5 minutos, sin hacer nada más.
]

== Entrar al bot de profes

Solo lo pueden usar los docentes habilitados. A cualquier otra persona el bot le contesta con su número de
identificación de Telegram (ID), que es lo que hace falta para habilitarla:

#chat(titulo: [Bot de profes],
  vos[/start],
  bot([Este bot es solo para docentes de la cátedra.

    Tu ID de Telegram es `987654321`. Si sos docente, pasáselo a quien administra los bots para que te habilite.]),
)

Quien administra los bots lo agrega a la lista con el nombre con que se firman sus avisos y su *alias*: el nombre corto
con que figura en la planilla de tareas y en la hoja Horarios del cronograma. No hace falta reiniciar nada. A cada docente
se le puede activar, además, que vea las tareas de todos (para quienes coordinan) y que le lleguen las consultas nuevas o
las fallas de los bots (@alertas).

== Cómo se usa

- El menú de comandos (el botón #boton[Menú] o la barra `/`) está ordenado por uso: primero lo de todos los días,
  después lo que toca a los estudiantes y al final lo administrativo. `/ayuda` explica cada comando.
- Casi todo se hace tocando botones. Cuando el bot necesita un texto (un motivo, una fecha, una tarea), lo pide.
- Las fechas se escriben como día/mes (*25/3*); donde hace falta el año, día/mes/año (*25/3/2027*).
- `/cancelar` abandona lo que se está haciendo, en cualquier paso. `/miid` muestra el propio ID de Telegram.

#tener(titulo: [Nada llega a los estudiantes hasta confirmar], color: "ok")[
  En todo lo que toca a los estudiantes (suspender, avisar), el bot muestra antes el mensaje tal como lo van a recibir
  y espera el botón #boton[✅ Confirmar]. Si algo no está bien, #boton[❌ Cancelar] o `/cancelar`, y no se manda nada.
]

= Lo de todos los días

== Tareas: `/tareas` <tareas>

La agenda de tareas de la cátedra es una planilla de Google Sheets, con una hoja *General* y una por asignatura. El bot
no guarda tareas propias: cada vez que muestra algo lo lee de la planilla, y la planilla se puede editar a mano al mismo
tiempo.

#planilla(
  ([Rastrear], [Tarea], [Categoría], [Encargados], [Estado], [Fecha límite], [Revisa]),
  ([☑], [Armar el Parcial 1 (tema 2)], [Evaluaciones], [Pérez, Gómez], [En proceso], [26/03/2027], [Ruiz]),
  ([☑], [Subir el TP2 al aula virtual], [Aula virtual], [Pérez], [Pendiente], [30/03/2027], []),
  ([☐], [Ideas para el año que viene], [], [Gómez], [Pendiente], [], []),
  columnas: (auto, 1fr, auto, auto, auto, auto, auto),
)

- Solo existen para el bot las filas con *Rastrear* tildado y algo escrito en *Tarea*.
- Cada docente figura en *Encargados* con su alias. Una tarea puede tener varios encargados.
- Las demás columnas son *Enlace*, *Observaciones*, *Fecha de cierre* y, en algunas hojas, *Subcategoría*.
- Los estados son ⚪ Pendiente, 🟡 En proceso, 🔵 En revisión, ✅ Hecha y ➖ No corresponde. Hecha y No corresponde
  cierran la tarea.

=== Mis tareas

`/tareas` muestra las tareas propias sin terminar, de la más urgente a la menos (primero las vencidas), con un botón por
tarea:

#chat(titulo: [Bot de profes],
  vos[/tareas],
  bot([📋 *Tus tareas pendientes* (Pérez)

    *1. Armar el Parcial 1 (tema 2)* \
    Estado: 🟡 En proceso \
    Fecha límite: viernes 26/3/2027 · ⏰ hoy \
    Hoja: Estadística para Administradores \
    Encargados: Pérez, Gómez \
    Revisa: Ruiz

    *2. Subir el TP2 al aula virtual* \
    Estado: ⚪ Pendiente \
    Fecha límite: martes 30/3/2027 \
    …],
    botones: ([1\. Armar el Parcial 1 (tema 2)], [2\. Subir el TP2 al aula virtual], [🔎 Filtrar], ([📂 Por hoja], [🗂 Todas]),
      [➕ Nueva tarea])),
)

Los botones #boton[📂 Por hoja] y #boton[🗂 Todas] solo los ven quienes coordinan (@todas). Si la lista es larga, se
muestra por páginas, con #boton[◀ Anterior] y #boton[Siguiente ▶].

=== Cambiar una tarea

Tocando una tarea se abre su ficha, con un botón por cada cosa que se puede cambiar. Cada cambio se escribe enseguida en la
planilla.

#columnas(anchos: (1fr, 1fr), alinear: top,
  chat(
    toque[1\. Armar el Parcial 1 (tema 2)],
    bot([*Armar el Parcial 1 (tema 2)*

      Estado: 🟡 En proceso \
      Fecha límite: viernes 26/3/2027 · ⏰ hoy \
      …],
      botones: (([⚪ Pendiente], [🔵 En revisión]), ([✅ Hecha], [➖ No corresponde]),
        ([👥 Encargados], [🔍 Revisa]), ([📅 Fecha límite], [🔗 Enlace]), ([📝 Observación], [🙈 No rastrear]),
        ([🗑 Borrar], [◀ Mis tareas]))),
  ),
  tabla(([Botón], [Qué hace]), columnas: (2.6cm, 1fr), alinear: left + horizon, ancho: 100%, tam: 8.5pt,
    ([Un estado], [Lo cambia (los botones son los otros estados).]),
    ([Encargados], [Se toca a cada docente para sumarlo o sacarlo, y #boton[Listo ✔️].]),
    ([Revisa], [Quién revisa la tarea, o nadie.]),
    ([Fecha límite], [Se escribe día/mes/año, o sin fecha.]),
    ([Enlace], [Se pega un link (empieza con `https://`), o se quita.]),
    ([Observación], [Se agrega debajo de lo que ya hay, con el nombre y la fecha.]),
    ([No rastrear], [Deja de aparecer en el bot, pero sigue en la planilla.]),
    ([Borrar], [Borra la fila entera de la planilla (pregunta antes).]),
  ),
)

#tener(titulo: [Varios encargados: una fila o una por persona])[
  Al elegir los encargados aparece la opción *Una fila por encargado*. Sin tildarla, la tarea queda en una sola fila con
  todos en la celda, y alcanza con que uno la marque como Hecha. Tildándola, el bot la copia en una fila por encargado y
  cada uno marca la suya.
]

=== Una tarea nueva

#boton[➕ Nueva tarea] pide, en orden: la hoja, el texto de la tarea, la categoría (y la subcategoría, si la hoja la usa),
los encargados (quien la crea ya viene tildado) y la fecha límite. Al final muestra cómo queda y la agrega con
#boton[✅ Agregar].

#chat(titulo: [Bot de profes],
  bot([➕ *Tarea nueva*

    *Subir las resoluciones del TP2*

    📂 Estadística para Administradores · Aula virtual \
    👥 Pérez \
    📅 jueves 1/4/2027

    ¿La agrego a la planilla?], botones: (([✅ Agregar], [❌ Cancelar]),)),
)

El texto de la tarea tiene que ser corto (los detalles van en Observaciones) y no puede repetir el de otra tarea de la
misma hoja.

=== Filtrar

#boton[🔎 Filtrar] arma un filtro por *categoría*, *subcategoría*, *fecha límite* (hasta hoy, hasta dentro de 7 o 30 días,
u otra fecha) y *estado*. Al lado de cada opción dice cuántas tareas coinciden, y #boton[🔍 Ver las …] las muestra.
#boton[✖ Quitar filtro] vuelve a la lista completa.

=== Las tareas de todos <todas>

Quienes coordinan ven además:

- #boton[🗂 Todas]: una tabla con cuántas tareas tiene cada docente en cada estado y cuántas están *fuera de término*
  (sin terminar y con la fecha límite ya pasada), y debajo las tareas sin terminar de todos. El filtro suma la variable
  *encargado*.
- #boton[📂 Por hoja]: las tareas pendientes de cada hoja (General o una asignatura).

#tener(titulo: [Si el bot no muestra mis tareas], color: "acento")[
  El bot reconoce las tareas propias por el alias en la columna Encargados. Si el alias no está en la lista de docentes
  de la planilla, `/tareas` lo avisa: «No encuentro … en la lista de docentes de la planilla». Hay que pedir que lo
  agreguen a la lista (o que corrijan el alias).
]

== El recordatorio de tareas: `/mis_recordatorios` <recordatorios>

Todos los días, a cada docente le llega la lista de sus tareas vencidas y de las que están por vencer. Si no tiene
ninguna, no se le escribe.

#chat(titulo: [Bot de profes],
  bot([⏰ *Buen día, Pérez.* Tenés 1 tarea(s) vencida(s) y 1 tarea(s) que vence(n) el martes 30/3 (en 2 días):

    *1. Armar el Parcial 1 (tema 2)* \
    …

    _Si alguna ya está hecha, marcala como Hecha. Si cambió el plazo, actualizá la fecha límite._],
    botones: ([1\. Armar el Parcial 1 (tema 2)], [2\. Subir el TP2 al aula virtual], [📋 Mis tareas])),
)

Con `/mis_recordatorios` cada docente elige si quiere ese recordatorio, a qué hora (7, 8, 9, 12, 14, 18 o 20 h) y con
cuánta anticipación: 1, 2, 3 días o una semana antes (se pueden marcar varios). Se guarda al tocar cada botón. Quien
nunca lo cambió lo recibe con la configuración común de la cátedra.

== Tareas asignadas y para revisar <avisos-tareas>

Cada 5 minutos el bot mira la planilla de tareas y avisa lo que cambió:

- a cada docente, las tareas sin terminar en las que ahora figura como encargado o como revisor (las que solo revisa
  van con 🔍);
- a quien revisa una tarea, cuando esa tarea pasa a *En revisión*.

#chat(titulo: [Bot de profes],
  bot([🆕 *Pérez, te asignaron 1 tarea(s):*

    *1. 🔍 Corregir el Parcial 1* \
    …

    🔵 *1 tarea(s) para revisar* (pasaron a En revisión):

    *2. Armar el Parcial 1 (tema 2)* \
    …],
    botones: ([1\. Corregir el Parcial 1], [2\. Armar el Parcial 1 (tema 2)], [📋 Mis tareas])),
)

Da lo mismo si el cambio se hizo desde el bot o a mano en la planilla. Lo que un docente cambia desde el bot no se le
avisa a él (sí a los demás). Corregir el texto de una tarea o moverla de fila no cuenta como tarea nueva, y las tareas
ya terminadas no se avisan.

Los dos avisos vienen activados. Cada uno se apaga (o se vuelve a activar) por separado en `/mis_recordatorios`, con
los botones #boton[Asignadas] y #boton[Para revisar], que están debajo de los del recordatorio diario.

== Qué se cursa hoy: `/hoy` <hoy>

Para cada asignatura, las comisiones que cursan hoy con su horario, aula y docentes y lo que se ve; los feriados,
suspensiones y evaluaciones del día; y, al final, las tareas propias que vencen hoy o ya vencieron. Las comisiones de
quien pregunta aparecen con ⭐ (el bot reconoce su apellido entre los docentes de la comisión).

#chat(titulo: [Bot de profes],
  vos[/hoy],
  bot([📍 *Hoy, martes 6 de abril*

    *Estadística para Administradores* \
    👥 *Comisión 1* ⭐ · Martes y jueves de 14:45 a 16:45 · … \
    #h(1em) ❌ No hay clase — _Jornada institucional_ \
    👥 *Comisión 2* · Martes y jueves de 19:45 a 21:45 · … \
    #h(1em) 📘 Clase 6: Unidad 2. Regresión lineal simple y asociación

    📋 *Tus tareas*: 1 vencida

    _⭐ tus comisiones._]),
)

Si una clase tiene un horario distinto del habitual (por ejemplo, una recuperación un sábado), aparece junto al tema:
«📘 Clase 6: … · 🕘 10:00 a 12:00».

== Protocolos y guías: `/guias` <guias>

Los protocolos y guías de trabajo de la cátedra (instancias de evaluación, aula virtual, Typst…), cada uno con un resumen
por secciones y el enlace al documento completo. Se elige la guía con un botón y, si tiene secciones, la sección.

= Lo de los estudiantes

== Consultas anónimas: `/consultas` <consultas>

Las consultas que mandan los estudiantes con `/preguntar` se guardan en la planilla «Consultas de estudiantes», en la
pestaña de cada asignatura, con la fecha, la hora, la comisión, la unidad y el texto. No llevan nombre ni forma de
contestarle a quien la mandó.

#chat(titulo: [Bot de profes],
  vos[/consultas],
  bot([¿En qué materia querés leer las consultas?], botones: ([Estadística para Administradores], [Estadística 1])),
  toque[Estadística para Administradores],
  bot([✍️ *Consultas — Estadística para Administradores* \
    _7 pendiente(s) · página 1 de 2_

    📅 … · Comisión 2 · Unidad 2 \
    ¿En el ejercicio 4 del TP2 la recta se ajusta con todos los datos o sin el atípico?

    …], botones: ([Más viejas ▶],)),
)

`/consultas` las muestra de la más nueva a la más vieja, de a 5. Es solo lectura:

+ La consulta se responde en el aula virtual (por ejemplo, en el foro de consultas), para todos.
+ Después se *borra la fila* de la planilla: la fila entera, no solo el contenido.

Así, lo que queda en la planilla es lo que falta responder. Las consultas respondidas sirven después para armar las
preguntas frecuentes del bot. Si se activa, a cada docente le puede llegar además cada consulta nueva apenas entra
(@alertas).

== Suspender una clase: `/suspender` <suspender>

Se elige la asignatura, la comisión (o todas), el día, el motivo y, en las asignaturas con cronograma en la planilla,
*qué pasa con la clase*. El bot muestra el aviso tal como lo van a recibir los estudiantes y, al confirmar, escribe la
suspensión en la planilla y manda el aviso a los estudiantes de esa comisión que tienen activados los `/recordatorios`.

#columnas(anchos: (1fr, 1fr), alinear: top,
  chat(titulo: [Bot de profes],
    vos[/suspender],
    bot([¿En qué materia querés suspender una clase?],
      botones: ([Estadística para Administradores], [Estadística 1])),
    toque[Estadística para Administradores],
    bot([*Estadística para Administradores*: ¿qué comisión no tiene clase?],
      botones: ([Todas las comisiones], [Comisión 1], [Comisión 2], [⋯])),
    toque[Comisión 1],
    bot([¿Qué día no hay clase en *Estadística para Administradores — Comisión 1*?],
      botones: (([Hoy (jueves 1/4)], [Mañana (viernes 2/4)]), [Otro día (lo escribo)])),
    toque[Otro día (lo escribo)],
    vos[6/4],
    bot([Suspensión del *martes 6 de abril* en *Estadística para Administradores — Comisión 1*.

      Escribí el motivo en un mensaje (por ejemplo «Paro docente»), o tocá el botón.],
      botones: ([Sin motivo],)),
    vos[Jornada institucional],
  ),
  [
    #chat(
      bot([¿Qué pasa con esa clase?

        • *Se corre*: el tema pasa a la clase siguiente y todo el cronograma se corre. \
        • *Se pierde*: ese tema no se da y el cronograma sigue igual. \
        • *Se junta con la siguiente*: la clase siguiente da los dos temas y el cronograma sigue igual. \
        • *Se recupera*: se da otro día que elegís.],
        botones: (([➡️ Se corre], [✖️ Se pierde]), [🔗 Se junta con la siguiente], [🔁 Se recupera otro día])),
      toque[🔁 Se recupera otro día],
      bot[¿Qué día se recupera? Escribilo como día/mes, por ejemplo *27/3*.],
      vos[10/4],
      bot([El sábado 10 de abril no es un día de cursado: ¿en qué horario es la recuperación? Escribilo, por ejemplo
        *10 a 12* o *9:30 a 11:30*.], botones: ([Sin horario (lo aviso después)],)),
      vos[10 a 12],
    )
  ],
)

#chat(titulo: [Bot de profes],
  bot([Así queda en *Estadística para Administradores — Comisión 1*:

    *❌ Clase suspendida — Comisión 1*

    No hay clase el martes 6 de abril. \
    Motivo: Jornada institucional \
    Se recupera el sábado 10 de abril, de 10:00 a 12:00.

    _— Prof. Pérez_

    _Se avisa a 38 estudiante(s) y la clase aparece suspendida en /hoy, /semana y /fechas._],
    botones: (([✅ Confirmar], [❌ Cancelar]),)),
  toque[✅ Confirmar],
  bot[✅ Enviado a 38 estudiante(s). …],
)

=== Las cuatro opciones

#tabla(([Opción], [Qué pasa con el tema], [Qué pasa con el resto del cronograma]), columnas: (4cm, 1fr, 1fr),
  alinear: left + horizon, ancho: 100%,
  ([*Se corre*], [Pasa a la clase siguiente.], [Todo se corre una clase: el plan termina una clase más tarde.]),
  ([*Se pierde*], [No se da.], [Sigue igual.]),
  ([*Se junta con la siguiente*], [La clase siguiente da los dos temas («Clases 6 y 7»).], [Sigue igual.]),
  ([*Se recupera*], [Se da otro día, que se elige (y, si no es un día de cursado, su horario).], [Sigue igual.]),
)

=== Lo que controla el bot

- No deja elegir un día que ya pasó ni un día en que esa comisión no tiene clase.
- Para recuperar, no deja elegir un feriado, el mismo día que se suspende ni un día que ya tiene algo en el cronograma.
- Si ese día la comisión tiene dos clases, suspende las dos y avisa una sola vez.
- Con «Todas las comisiones», solo suspende y avisa a las comisiones que cursan ese día.
- Si la recuperación cae en un día que la comisión no cursa, pregunta el horario («10 a 12», «9:30 a 11:30»,
  «de 18 a 20 hs»). Se puede dejar sin horario y completarlo después en la planilla (ver @horario).
- Justo antes de escribir, vuelve a leer la planilla: si alguien la cambió mientras tanto y ese día ya no tiene clase,
  no escribe nada ni avisa.

#tener(titulo: [El aviso y el grupo de la comisión], color: "acento")[
  El aviso del bot les llega solo a quienes activaron `/recordatorios`. Las suspensiones se siguen comunicando también
  en el grupo de Telegram de la comisión, como dicen los acuerdos de cátedra.
]

== Quitar una suspensión: `/suspensiones`

Lista las próximas suspensiones de todas las asignaturas, con un botón para quitar cada una. Al quitarla, ese día vuelve
a ser *Clase* en la planilla y se borra también su recuperación, si tenía. El bot no avisa a los estudiantes que sí hay
clase: hay que avisarlo en el grupo de la comisión.

#chat(titulo: [Bot de profes],
  vos[/suspensiones],
  bot([*❌ Clases suspendidas*

    *1.* martes 6/4 · Estadística para Administradores — Comisión 1 · Jornada institucional _(se recupera)_],
    botones: ([Quitar la 1],)),
  toque[Quitar la 1],
  bot[🗑 Suspensión quitada: el martes 6 de abril la Comisión 1 vuelve a tener clase (y se borró su recuperación, si tenía).],
)

== Publicar y ocultar materiales: `/publicar`, `/ocultar` <publicar>

Algunos materiales (por ejemplo, las resoluciones de los TP) están cargados en el bot de la asignatura pero ocultos: los
estudiantes no los ven en `/material` hasta que un docente los publica o hasta su fecha de publicación, si tienen una.

#chat(titulo: [Bot de profes],
  vos[/publicar],
  bot([¿En qué materia querés publicar?], botones: ([Estadística para Administradores], [Estadística 1])),
  toque[Estadística para Administradores],
  bot([*Estadística para Administradores*: ¿qué material querés publicar?],
    botones: ([Resolución del TP2 (⏰ sale solo el 3/5)], [Resolución del TP3])),
  toque[Resolución del TP2 (⏰ sale solo el 3/5)],
  bot([🟢 Publicado en Estadística para Administradores: *Resolución del TP2*],
    botones: ([📣 Avisar a los estudiantes], [No avisar])),
)

- Publicar es inmediato: no pide confirmación. Después ofrece avisarles a los estudiantes («🟢 Material nuevo. Ya está
  disponible: Resolución del TP2. Buscalo en /material.»), firmado con el nombre del docente.
- Un material con fecha de publicación se publica solo ese día y, a las 9, se les avisa a los estudiantes con
  recordatorios activados. Publicarlo antes con `/publicar` lo adelanta.
- `/ocultar` hace lo contrario. Un material ocultado a mano ya no se publica solo en su fecha.
- `/estado` muestra qué se ve (🟢), qué se publica solo más adelante (⏰) y qué está oculto (⚪).

= El cronograma en Google Sheets <cronograma>

== Los libros

#tabla(([Libro], [Hojas], [Quién lo edita]), columnas: (4.4cm, 1fr, 3.4cm), alinear: left + horizon, ancho: 100%,
  ([Calendario académico FCE-UNL], [*Feriados y asuetos* y *Calendario académico* (cuatrimestres, turnos de examen,
    recesos). Es uno solo, común a todas las asignaturas.], [Quien coordina el calendario.]),
  ([Cronograma de cada asignatura], [*Léeme* (estas reglas, resumidas), *Horarios* (una fila por comisión),
    *Plan de clases* (la secuencia de clases, común a todas las comisiones), *Evaluaciones y entregas* y una hoja por
    comisión.], [Cada docente, en la hoja de su comisión.]),
)

El bot lee los dos libros al arrancar y cada 5 minutos. Si un día no puede leerlos, sigue mostrando la última versión
que leyó bien y avisa a los docentes que reciben las fallas.

== La hoja de cada comisión

Una fila por clase. Se completan la *Fecha* y el *Estado*, y lo demás solo cuando hace falta. Las columnas grises se
calculan solas.

#planilla(
  ([Fecha], [Semana], [Día], [Estado], [N° de clase], [Unidad], [Tema]),
  ([16/03/2027], [1], [Martes], [Clase], [1], [Unidad 1], [Estadística Descriptiva]),
  ([18/03/2027], [1], [Jueves], [Clase], [2], [Unidad 1], [Estadística Descriptiva]),
  ([23/03/2027], [2], [Martes], [Clase], [3], [Unidad 1], [Estadística Descriptiva]),
  ([25/03/2027], [2], [Jueves], [No hay clase], [], [], []),
  ([30/03/2027], [3], [Martes], [Clase], [4], [Unidad 1], [Estadística Descriptiva]),
  ([01/04/2027], [3], [Jueves], [Clase], [5], [Unidad 2], [Regresión lineal simple]),
  grises: (1, 2, 4, 5, 6),
  columnas: (auto, auto, auto, auto, auto, auto, 1fr),
)

#tabla(([Columna], [Qué va]), columnas: (4.4cm, 1fr), alinear: left + horizon, ancho: 100%,
  ([Fecha], [La fecha completa, *con el año* (16/03/2027). La columna rechaza fechas de otro año.]),
  ([Estado], [Uno de la lista desplegable (ver la tabla siguiente).]),
  ([Semana, Día, N° de clase, Unidad, Tema], [Grises: se calculan solas. *No se escriben.*]),
  ([Motivo], [Por qué no hay clase o se suspende (lo ven los estudiantes).]),
  ([Recupera la clase del], [Solo en una fila *Recuperación*: la fecha de la clase suspendida.]),
  ([Tema propio], [Si esa comisión da otra cosa ese día: reemplaza al tema del plan.]),
  ([Nota para estudiantes], [Una aclaración que el bot muestra junto a la clase.]),
  ([Observaciones internas], [Para el equipo docente. El bot no la muestra nunca.]),
  ([Horario], [Solo para una clase fuera del horario habitual: «10 a 12» (ver @horario).]),
)

== Los estados

#tabla(([Estado], [¿Gasta una clase del plan?], [Qué pasa]), columnas: (5.2cm, 2.4cm, 1fr), alinear: (left + horizon, center + horizon, left + horizon), ancho: 100%,
  ([#opcion[Clase]], [sí], [Se da la clase que sigue en el plan.]),
  ([#opcion[No hay clase]], [no], [Feriado, asueto o receso.]),
  ([#opcion[Suspendida, se corre]], [no], [El tema pasa a la clase siguiente y todo el cronograma se corre.]),
  ([#opcion[Suspendida, se pierde]], [sí], [Ese tema no se da; el cronograma sigue igual.]),
  ([#opcion[Suspendida, se junta con la siguiente]], [sí], [La próxima *Clase* da los dos temas («Clases 6 y 7»); el
    cronograma sigue igual.]),
  ([#opcion[Suspendida, se recupera]], [sí], [Se da en otra fecha: una fila *Recuperación* con esa fecha.]),
  ([#opcion[Recuperación]], [no], [Muestra el tema de la clase que recupera.]),
)

== Cómo se numeran las clases

En orden de fecha, cada fila cuyo estado *gasta una clase del plan* se lleva el número siguiente; si hay dos filas el
mismo día, en el orden de las filas. El tema sale del *Plan de clases* según ese número, salvo que la fila tenga *Tema
propio*.

Por eso las filas no tienen que estar en orden: una fila insertada en el medio o agregada abajo de todo se numera por su
fecha. Esta cuenta la hace el propio bot; las columnas grises hacen la misma cuenta para que la vean los docentes, pero
el bot no depende de ellas.

=== Ejemplo: la misma suspensión, de tres maneras

La Comisión 1 cursa martes y jueves. El martes 6 de abril se suspende la clase 6. Las tres versiones de la columna N° de
clase muestran qué pasa con las clases siguientes:

#planilla(
  ([Fecha], [Día], [Estado], [N° de clase]),
  ([01/04/2027], [Jueves], [Clase], [5]),
  ([06/04/2027], [Martes], [Suspendida, se corre], []),
  ([08/04/2027], [Jueves], [Clase], [6]),
  ([13/04/2027], [Martes], [Clase], [7]),
  letras: ("A", "C", "D", "E"), desde: 7, grises: (1, 3), marcar: (1,),
  columnas: (auto, auto, 1fr, auto),
)

#columnas(anchos: (1fr, 1fr), alinear: top,
  planilla(
    ([Fecha], [Estado], [N° de clase]),
    ([06/04/2027], [Suspendida, se pierde], [6]),
    ([08/04/2027], [Clase], [7]),
    ([13/04/2027], [Clase], [8]),
    letras: ("A", "D", "E"), desde: 8, grises: (2,), marcar: (0,),
  ),
  planilla(
    ([Fecha], [Estado], [N° de clase]),
    ([06/04/2027], [Suspendida, se junta con la siguiente], [6]),
    ([08/04/2027], [Clase], [6 y 7]),
    ([13/04/2027], [Clase], [8]),
    letras: ("A", "D", "E"), desde: 8, grises: (2,), marcar: (0,),
  ),
)

- *Se corre*: la clase 6 pasa al jueves y todas las siguientes se atrasan una. Al final del cuatrimestre puede faltar
  fecha para las últimas clases del plan: `/estado` lo avisa.
- *Se pierde*: el jueves se da la 7, como estaba previsto. El tema de la 6 no se da.
- *Se junta con la siguiente*: el jueves se dan la 6 y la 7. Si se juntan dos suspensiones seguidas, la clase siguiente
  da las tres («Clases 6, 7 y 8»).

== Lo que se puede hacer a mano

Todo esto se hace directamente en la hoja de la comisión. Ninguna de estas ediciones necesita el bot.

=== Recuperar una clase otro día

En la fila de la clase: *Suspendida, se recupera*. Después, una fila nueva (en cualquier lugar de la hoja) con la fecha de
la recuperación, Estado *Recuperación* y, en «Recupera la clase del», la fecha suspendida. Si la recuperación no es en un
día de cursado de la comisión, también su *Horario*. Es lo mismo que escribe `/suspender` con «Se recupera otro día».

#planilla(
  ([Fecha], [Estado], [N° de clase], [Motivo], [Recupera la clase del], [Horario]),
  ([06/04/2027], [Suspendida, se recupera], [6], [Jornada institucional], [], []),
  ([08/04/2027], [Clase], [7], [], [], []),
  ([10/04/2027], [Recuperación], [6], [], [06/04/2027], [10:00 a 12:00]),
  letras: ("A", "D", "E", "H", "I", "M"), desde: 8, grises: (2,), marcar: ((0, "acento"), (2, "ok")),
)

=== Una clase extra

Para ponerse al día: una fila con esa fecha y Estado *Clase*. Da la clase que sigue en el plan y las siguientes se
adelantan una. Si es un día que la comisión no cursa, completar el *Horario*.

=== Dos clases el mismo día

Dos filas con la misma fecha, las dos con Estado *Clase*. Se numeran en el orden de las filas.

=== Faltar y dar dos clases juntas la próxima vez

Ese día, *Suspendida, se junta con la siguiente* (también se puede hacer con `/suspender`).

=== Dar otro tema

*Tema propio*: lo que se escribe ahí reemplaza al tema del plan solo en esa fila. El número de clase no cambia.

=== El horario de una clase fuera de lo habitual <horario>

La columna *Horario* se completa solo para una clase fuera del horario habitual de la comisión: un sábado de
recuperación, una clase extra en otro día. Se escribe como «10 a 12» o «9:30 a 11:30». El bot lo muestra en `/hoy`,
`/semana`, `/fechas` y los recordatorios de los estudiantes, y en el `/hoy` de profes.

Si una clase cae en un día que la comisión no cursa y no tiene horario, `/hoy` les dice a los estudiantes que el horario
todavía no está cargado (en lugar de mostrarles el horario de siempre), y `/estado` lo avisa en el bot de profes.

#chat(titulo: [Bot de la asignatura (lo que ve un estudiante)],
  vos[/hoy],
  bot([📍 *Hoy, sábado 10 de abril*

    🕘 Hoy la clase es de *10:00 a 12:00*

    📘 Hoy: Recuperación — Clase 6: Unidad 2. Regresión lineal simple y asociación

    _Fechas de la Comisión 1. Todos los feriados y asuetos, en /feriados._]),
  aclaracion[Sin la columna Horario completa, la segunda línea dice: «🕘 Hoy no es uno de tus días de cursado (Martes y
    jueves de 14:45 a 16:45): el horario de esta clase todavía no está cargado.»],
)

== Lo que no hay que hacer

#columnas(anchos: (1fr, 1fr), alinear: top,
  tener(titulo: [Escribir en las columnas grises], color: "acento")[
    Semana, Día, N° de clase, Unidad y Tema son una fórmula. Si se escribe encima, toda la columna muestra un error
    (#raw("#REF!")) hasta que se borra lo escrito. El bot no depende de esas columnas, así que los estudiantes siguen
    viendo bien su cronograma, pero la planilla queda ilegible. Las columnas tienen una protección que avisa antes de
    escribir.
  ],
  tener(titulo: [Escribir la fecha sin el año], color: "acento")[
    Si se escribe «14/4», Google Sheets le pone el año en curso, que puede no ser el del ciclo lectivo. La columna
    Fecha rechaza fechas de otro año; igual, conviene escribirla completa: *14/04/2027*.
  ],
)

Insertar filas en cualquier lugar, agregarlas abajo de todo, ordenar, copiar y pegar o borrar filas *sí* se puede: el
número de clase sale de la fecha, no del lugar de la fila.

= Revisar con `/estado` <estado>

`/estado` muestra, para cada asignatura, qué materiales se ven (🟢), cuáles se publican solos más adelante (⏰) y cuáles
están ocultos (⚪); cuántos estudiantes tienen los recordatorios activados; cuántas consultas anónimas hay; y, en las
asignaturas con cronograma en la planilla, cuándo se leyó por última vez y sus advertencias. Conviene mirarlo después de
editar la planilla. Ninguna advertencia frena al bot: son cosas para revisar.

#chat(titulo: [Bot de profes],
  vos[/estado],
  bot([*Estadística para Administradores* \
    🟢 Resolución del TP1 \
    ⏰ Resolución del TP2 _(se publica solo el lunes 3/5)_ \
    🔔 152 con recordatorios activados \
    ✍️ Consultas anónimas: 7 \
    📅 Cronograma de la planilla: leído hace 2 min \
    ⚠️ Comisión 1: la clase del sábado 10/04 no es en un día habitual: falta su horario (columna «Horario») \
    ⚠️ Comisión 3: queda sin fecha la clase 28 del plan]),
)

#tabla(([Advertencia], [Qué revisar]), columnas: (6.4cm, 1fr), alinear: left + horizon, ancho: 100%, partir: true,
  ([El día figura como Clase, pero es feriado (o turno de examen)], [Cambiar el Estado a *No hay clase*, o la fecha.]),
  ([Quedan sin fecha las clases … del plan], [Faltan fechas para esas clases (por ejemplo, después de varias
    suspensiones que *se corren*). Agregar una clase extra, o juntar o perder alguna.]),
  ([La clase … queda fuera del plan], [Hay más clases que las del plan. Si es a propósito, ponerle *Tema propio*.]),
  ([La fecha … es de otro año (¿se escribió sin el año?)], [Corregir la fecha.]),
  ([Recuperación sin «Recupera la clase del», o que apunta a una fecha que no está suspendida], [Completar o
    corregir la fecha de la clase que recupera.]),
  ([Suspendida, se recupera sin su recuperación], [Falta la fila *Recuperación*.]),
  ([Se junta sin una Clase después], [Después de esa suspensión no hay ninguna *Clase* que dé los dos temas.]),
  ([El estado «…» no es uno de la lista], [Elegirlo del desplegable.]),
  ([La clase del … no es en un día habitual: falta su horario], [Completar la columna *Horario*.]),
  ([Una columna gris muestra un error], [Alguien escribió en una celda gris: borrar lo escrito.]),
)

= Avisos que les llegan a los docentes <alertas>

Además del recordatorio de tareas (@recordatorios) y de los avisos de tareas asignadas y para revisar
(@avisos-tareas), que les llegan a todos, por el bot de profes les pueden llegar estos avisos. Cada uno se activa por docente: para recibirlos (o dejar de
recibirlos), pedírselo a quien administra los bots.

#tabla(([Aviso], [Cuándo llega], [Qué trae]), columnas: (3.2cm, 1fr, 1fr), alinear: left + horizon, ancho: 100%,
  ([✍️ Consulta nueva], [Cada vez que un estudiante manda una consulta con `/preguntar`.], [La asignatura, la comisión,
    la unidad y el texto. Sigue siendo anónima.]),
  ([🐞 Reporte de error], [Cada vez que un estudiante usa `/reportar_error`.], [La asignatura, la comisión y el texto.
    Queda también en la pestaña «Reporte de errores» de la planilla de consultas.]),
  ([⚠️ Falla], [Cuando un bot no arranca, tiene un error o no puede leer o escribir una planilla.], [Qué falló. La misma
    falla se avisa como mucho una vez por hora; los cortes de red no se avisan.]),
)

Si el bot no puede leer el cronograma de una asignatura, los estudiantes siguen viendo la última versión que se leyó
bien, y se actualiza solo cuando se arregla.

= Si algo no anda

#tabla(([El bot dice…], [Qué pasa y qué hacer]), columnas: (6cm, 1fr), alinear: left + horizon, ancho: 100%, partir: true,
  ([«Eso ya no está pendiente. Empezá de nuevo con …»], [Se tocó un botón de un mensaje viejo, o se había cancelado.
    Volver a empezar con el comando.]),
  ([«Tocá uno de los botones de arriba, o /cancelar.»], [El bot espera un botón, no un texto.]),
  ([«No entendí ese mensaje»], [Se escribió algo sin estar en ningún paso. Muestra la ayuda.]),
  ([«⚠️ …  Probá de nuevo, o /cancelar.»], [Una fecha o un horario que no entendió, o un día que no se puede elegir
    (ya pasó, es feriado…). Escribirlo de nuevo.]),
  ([«Esa tarea ya no está en la planilla»], [Alguien la borró o le cambió el texto a mano. Abrirla de nuevo desde
    `/tareas`.]),
  ([«No encuentro … en la lista de docentes»], [El alias no está en la lista de la planilla de tareas (@tareas).]),
  ([«No pude acceder a la planilla…»], [Google falló. Probar de nuevo en un rato; si sigue, avisar a quien administra
    los bots.]),
  ([«Uy, algo falló. Probá de nuevo»], [Un error del bot. Ya les llegó el aviso a quienes reciben las fallas.]),
)

Los estudiantes, por su parte, pueden contar cualquier problema con `/reportar_error`, y cuando el bot tiene un error
les ofrece el botón *Contar qué pasó*.

= Para recordar

#flujo(
  ([Suspender], [con `/suspender`: escribe la planilla y avisa]),
  ([Editar a mano], [clases extra, temas, notas, horarios]),
  ([Revisar], [`/estado` después de editar]),
  ([Avisar], [también en el grupo de la comisión]),
)

- Las tareas viven en la planilla: el bot y la planilla siempre dicen lo mismo. Solo cuentan las filas con *Rastrear*.
- Las consultas se responden en el aula y después se borra la fila.
- En el cronograma, la fecha siempre con el año y las columnas grises no se escriben. Una clase fuera del horario
  habitual lleva *Horario*.
- Al quitar una suspensión, avisar en el grupo que sí hay clase.
