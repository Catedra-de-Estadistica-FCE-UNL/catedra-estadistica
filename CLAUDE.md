# catedra-estadistica

Materiales de la Cátedra de Estadística (FCE-UNL) escritos en Typst.

## Estructura

```
typst/
├─ Cátedra de Estadística/          documentos de toda la cátedra (protocolos, acuerdos)
└─ <Materia>/          (estructura de "Materiales linkeados al aula virtual" del Drive, solo lo que es Typst)
   ├─ Consigna AATD1/ · Modalidad de Cursado/ · Programa Modificado/ ...
   ├─ Actividades introductorias/
   ├─ Cuadernos Interactivos de Estudio/
   └─ TP y Resoluciones/
```

- Cada documento es una carpeta con un `main.typ` (un proyecto de typst.app). Los nombres de carpetas son los mismos
  que en typst.app (respetar mayúsculas); si se renombra algo, hacerlo igual en los dos lados.
- Las materias sin material todavía tienen las carpetas vacías (con `.gitkeep`).
- `.drive/` (ignorada) tiene los lineamientos de la cátedra copiados del Drive; consultarla solo si hace falta.

## Cómo se escriben los documentos

Todos usan el paquete `plantilla-typst-catedra-estadistica` (repo `Catedra-de-Estadistica-FCE-UNL/plantilla-typst-catedra-estadistica`, local en `../plantilla-typst-catedra-estadistica`):

```typ
#import "@local/plantilla-typst-catedra-estadistica:0.1.0": *
#show: cuaderno.with(asignatura: "ea", unidad: 1, titulo: [...])
```

**Antes de crear o editar un documento, leer `../plantilla-typst-catedra-estadistica/GUIA.md` y seguir sus "Reglas para Claude".**
Resumen: usar solo la semántica del paquete, sin formato directo. Si algo no se puede expresar con el paquete, el documento
se hace igual, con la alternativa más simple, y cada parte provisoria se marca con `#pendiente([qué falta], propuesta: [...])`:
la plantilla pone al principio del PDF un aviso para que Jonatan Perren (mantenedor) lo agregue al paquete y vuelva a
parametrizar el documento. Nunca modificar el paquete salvo que Jonatan lo pida explícitamente.

## Compilar en local

`typst compile "typst/<ruta>/main.typ"`. Para que funcione en una computadora nueva (comprobar cada punto antes de compilar):

1. Typst instalado (`typst --version`).
2. El paquete clonado al lado de este repo: `../plantilla-typst-catedra-estadistica`
   (`git clone https://github.com/Catedra-de-Estadistica-FCE-UNL/plantilla-typst-catedra-estadistica`).
3. Un enlace desde la carpeta de paquetes locales de Typst a ese clon, para que `@local/...:0.1.0` lo encuentre:
   - Windows: `%APPDATA%\typst\packages\local\plantilla-typst-catedra-estadistica\0.1.0`
     (`cmd /c mklink /J "<esa ruta>" "<ruta al clon>"`; no necesita permisos de administrador).
   - Mac: `~/Library/Application Support/typst/packages/local/plantilla-typst-catedra-estadistica/0.1.0` (`ln -s`).
   - Linux: `~/.local/share/typst/packages/local/plantilla-typst-catedra-estadistica/0.1.0` (`ln -s`).
4. La fuente Source Sans Pro instalada (typst.app la trae; en local hay que instalarla). `typst fonts | grep -i "source sans"`.

`bash scripts/actualizar-drive.sh --prueba` compila todo y confirma que la instalación está bien.

## Sincronizar con el Drive

Los PDF que enlazan el aula virtual, el bot y los banners viven en la carpeta compartida
**«Drive Cátedra de Estadística2027»** (ID `1ORXiiRBLAl-cwv24EbELu6588SJ-_6SH`). Todo pasa por
`scripts/actualizar-drive.sh`, que tiene la lista de qué documento va a qué PDF del Drive.

**Regla principal: un PDF que ya está en el Drive se sobrescribe, nunca se vuelve a subir.** Sobrescribir el archivo
en la carpeta sincronizada de Google Drive para escritorio crea una versión nueva del mismo archivo, y el enlace no
cambia. Subirlo con la web, con el conector de Google Drive o arrastrándolo crea *otro* archivo con *otro* enlace, y
rompe los enlaces del aula. No usar el conector de Drive para subir PDF.

### Requisitos (una sola vez por computadora)

1. Lo de «Compilar en local».
2. [Google Drive para escritorio](https://www.google.com/drive/download/) instalado, con la cuenta que tiene permiso
   de **edición** en la carpeta compartida.
3. La carpeta compartida agregada a «Mi unidad» como acceso directo (en drive.google.com: «Compartidos conmigo» →
   clic derecho en la carpeta → «Organizar» → «Agregar acceso directo» → «Mi unidad»). Sin eso, Drive para escritorio
   no la sincroniza.
4. En Windows, correr el script con Git Bash (`bash`). En Mac, con la terminal.

El script encuentra la carpeta solo (Windows: `<unidad>:/.shortcut-targets-by-id/<ID>/...`; Mac:
`~/Library/CloudStorage/GoogleDrive-*/...`). Si no la encuentra, dice qué falta; también se le puede dar la ruta:
`DRIVE="<ruta a Drive Cátedra de Estadística2027>" bash scripts/actualizar-drive.sh`.

### Actualizar los PDF

`bash scripts/actualizar-drive.sh`: compila todo; si algo no compila o falta un PDF en el Drive, no toca nada. Si está
todo bien, sobrescribe cada PDF, comprueba que la copia quedó igual y regenera `ENLACES.md`. Después, commitear
`ENLACES.md` si cambió. Opciones: `--prueba` (solo compila) y `--enlaces` (solo regenera `ENLACES.md`).

### Agregar un documento nuevo al Drive

1. Sumar una línea a `LISTA` en el script: carpeta del documento en `typst/` | ruta del PDF dentro de la carpeta del
   Drive | `false`/`true` si tiene resoluciones (dos líneas: el TP y sus resoluciones). Usar la carpeta del Drive que
   corresponde a la materia y respetar cómo se llaman los otros PDF de esa carpeta.
2. `bash scripts/actualizar-drive.sh --nuevos`: crea en el Drive solo los PDF de la lista que todavía no existen y
   muestra sus enlaces nuevos. Antes de correrlo, confirmar con quien lo pidió el nombre y la carpeta: un nombre mal
   escrito crea un PDF duplicado.
3. Pasarle a quien lo pidió los enlaces nuevos (para el aula, los banners o el bot) y commitear el script y `ENLACES.md`.

Si un PDF nuevo sale «sin enlace todavía», Drive todavía no lo subió: esperar un minuto y correr `--enlaces`.

### `ENLACES.md`

Lo genera el script (no editar a mano) leyendo el ID que Drive para escritorio guarda en cada archivo. Tiene el
enlace de cada PDF que sale de este repo, qué documentos del repo no están en el Drive, qué carpetas están vacías y qué
otros PDF hay en las mismas carpetas del Drive. Es la referencia para los otros repositorios: si piden un enlace, sale
de ahí.

## Traer cambios hechos en typst.app

Los documentos también se editan en typst.app. Para pasar esos cambios al repo: exportar los datos de la cuenta de typst.app
(«Typst Data Takeout», un `.zip` que queda en Descargas). Descomprimirlo en una carpeta temporal y comparar
`Personal Projects/Projects/<proyecto>/` con `typst/` (y la carpeta del paquete con `../plantilla-typst-catedra-estadistica`),
sin tener en cuenta los finales de línea (`diff -rq --strip-trailing-cr`). Copiar al repo lo que cambió, revisar el
diff con quien lo pidió, commitear y después sincronizar con el Drive.
