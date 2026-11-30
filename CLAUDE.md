# catedra-estadistica

Materiales de la Cátedra de Estadística (FCE-UNL) escritos en Typst.

## Estructura

```
typst/
├─ Cátedra de Estadística/          documentos de toda la cátedra (protocolos, acuerdos)
└─ <Materia>/
   └─ Materiales linkeados al aula virtual/      (replica la carpeta del Drive)
      ├─ Banner AATD1/ · Consigna AATD1/ · Modalidad de cursado/ · Programa modificado/ ...
      ├─ Actividades introductorias/
      ├─ Base de datos AATD1/
      ├─ Cuadernos interactivos de estudio/
      ├─ Guiones de clase/
      └─ TP y resoluciones/
```

- Cada documento es una carpeta con un `main.typ` (un proyecto de typst.app).
- Las materias sin material todavía tienen las carpetas vacías (con `.gitkeep`).
- `.drive/` (ignorada) tiene los lineamientos de la cátedra copiados del Drive; consultarla solo si hace falta.

## Cómo se escriben los documentos

Todos usan el paquete `catedra` (repo `Catedra-de-Estadistica-FCE-UNL/typst-catedra`, local en `../typst-catedra`):

```typ
#import "@local/catedra:0.1.0": *
#show: cuaderno.with(asignatura: "ea", unidad: 1, titulo: [...])
```

**Antes de crear o editar un documento, leer `../typst-catedra/GUIA.md`.** Regla central: nada de formato directo
en los documentos; si falta un componente, se agrega al paquete.

## Compilar en local

`typst compile "typst/<ruta>/main.typ"` — el paquete se resuelve por el enlace
`%APPDATA%\typst\packages\local\catedra\0.1.0` → `../typst-catedra`. Fuente requerida: Source Sans 3.
