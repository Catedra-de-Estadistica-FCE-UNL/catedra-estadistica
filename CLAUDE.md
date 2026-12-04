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

`typst compile "typst/<ruta>/main.typ"` — el paquete se resuelve por el enlace
`%APPDATA%\typst\packages\local\plantilla-typst-catedra-estadistica\0.1.0` → `../plantilla-typst-catedra-estadistica`. Fuente requerida: Source Sans Pro (incluida en typst.app; en local hay que instalarla).

## Actualizar los PDF del Drive

`bash scripts/actualizar-drive.sh` compila todos los documentos y sobrescribe sus PDF en la carpeta sincronizada del Drive
(conserva los enlaces); `--prueba` solo compila. Si se suma un documento al Drive, agregarlo a la lista del script.
