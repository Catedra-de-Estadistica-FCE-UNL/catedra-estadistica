#!/usr/bin/env bash
# Regenera los PDF de los documentos y sobrescribe los del Drive de la cátedra, conservando los enlaces.
#
#   bash scripts/actualizar-drive.sh            compila, copia al Drive y verifica
#   bash scripts/actualizar-drive.sh --prueba   solo compila (no toca el Drive)
#
# El Drive se escribe por la carpeta sincronizada de Google Drive para escritorio: sobrescribir un archivo
# conserva su ID (y por lo tanto el enlace). Nunca subir un PDF nuevo ni duplicarlo.
# Si se agrega un documento al Drive, sumarlo a la lista de abajo (el PDF tiene que existir ya en el Drive).
# Otra ubicación del Drive: DRIVE="G:/..." bash scripts/actualizar-drive.sh
set -u

RAIZ="$(cd "$(dirname "$0")/.." && pwd)/typst"
DRIVE="${DRIVE:-G:/.shortcut-targets-by-id/1ORXiiRBLAl-cwv24EbELu6588SJ-_6SH/Drive Cátedra de Estadística2027}"
TMP="$(mktemp -d)"
PRUEBA=0; [ "${1:-}" = "--prueba" ] && PRUEBA=1

GEN="1-General/Materiales enlazados al aula virtual_Generales_"
LA="Lic. Administración/Materiales linkeados al aula virtual"
LE="Lic. Economía/Estadística I/Materiales linkeados al aula virtual"
CAT="Cátedra de Estadística"
EA="Estadística para Administradores"
EI="Estadística I"

# documento (carpeta en typst/) | destino (ruta en el Drive) | resoluciones (vacío, false o true)
LISTA="
$CAT/Protocolo Aulas Virtuales|$GEN/Protocolo Aulas Virtuales.pdf|
$CAT/Protocolo Instancias de Evaluación|$GEN/Protocolo Instancias de Evaluación.pdf|
$CAT/Protocolo Instancias de Evaluación Estudiantes|$GEN/Protocolo Instancias de Evaluación Estudiantes.pdf|
$CAT/Uso de Typst|$GEN/Uso de Typst.pdf|
$CAT/Actualización de HTML de aula virtual|$GEN/Actualización de HTML de aula virtual.pdf|
$CAT/Acuerdos generales de cátedra|$GEN/Acuerdos generales de cátedra.pdf|
$EA/Consigna AATD1|$LA/Consigna AATD1.pdf|
$EA/Modalidad de Cursado|$LA/Modalidad de cursado.pdf|
$EA/Programa modificado|$LA/Programa modificado.pdf|
$EA/Cronograma de Clases de Consulta Exámenes|$LA/Cronograma de Clases de Consulta Exámenes.pdf|
$EA/Cronograma de Consulta Permanentes|$LA/Cronograma de Consulta Permanentes.pdf|
$EA/Resumen de Fórmulas|$LA/Resumen de Fórmulas.pdf|
$EA/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U1|$LA/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U1.pdf|
$EA/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U2|$LA/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U2.pdf|
$EA/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U3|$LA/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U3.pdf|
$EA/TP y Resoluciones/TP1|$LA/TP y resoluciones/TP1.pdf|false
$EA/TP y Resoluciones/TP1|$LA/TP y resoluciones/Resoluciones TP1.pdf|true
$EA/TP y Resoluciones/TP2|$LA/TP y resoluciones/TP2.pdf|false
$EA/TP y Resoluciones/TP2|$LA/TP y resoluciones/Resoluciones TP2.pdf|true
$EA/TP y Resoluciones/TP3|$LA/TP y resoluciones/TP3.pdf|false
$EA/TP y Resoluciones/TP3|$LA/TP y resoluciones/Resoluciones TP3.pdf|true
$EI/Consigna AATD1|$LE/Consigna AATD1.pdf|
$EI/Modalidad de Cursado|$LE/Modalidad de cursado.pdf|
$EI/Programa Modificado|$LE/Programa modificado.pdf|
$EI/Cronograma de Clases de Consulta Exámenes|$LE/Cronograma de Clases de Consulta Exámenes.pdf|
$EI/Cronograma de Consulta Permanentes|$LE/Cronograma de Consulta Permanentes.pdf|
$EI/Resumen de Fórmulas|$LE/Resumen de Fórmulas.pdf|
$EI/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U1|$LE/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U1.pdf|
$EI/TP y Resoluciones/TP1|$LE/TP y resoluciones/TP1.pdf|false
$EI/TP y Resoluciones/TP1|$LE/TP y resoluciones/Resoluciones TP1.pdf|true
$EI/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U2|$LE/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U2.pdf|
$EI/TP y Resoluciones/TP2|$LE/TP y resoluciones/TP2.pdf|false
$EI/TP y Resoluciones/TP2|$LE/TP y resoluciones/Resoluciones TP2.pdf|true
$CAT/Manual del BOT para docentes|$GEN/Manual del BOT para docentes.pdf|
"

# 1) Compilar todo en una carpeta temporal. Si algo falla o falta un destino, no se toca el Drive.
fallas=0; n=0
while IFS='|' read -r doc dst res; do
  [ -z "$doc" ] && continue
  n=$((n + 1))
  args=(); [ -n "$res" ] && args=(--input "resolucion=$res")
  if ! typst compile "${args[@]}" "$RAIZ/$doc/main.typ" "$TMP/$n.pdf" 2>"$TMP/$n.err"; then
    echo "NO COMPILA: $doc ${res:+(resolucion=$res)}"; sed 's/^/    /' "$TMP/$n.err"; fallas=$((fallas + 1))
  fi
  [ -f "$DRIVE/$dst" ] || { echo "NO EXISTE EN EL DRIVE: $dst"; fallas=$((fallas + 1)); }
done <<< "$LISTA"
echo "$n PDF compilados, $fallas problemas."
if [ "$fallas" -gt 0 ]; then echo "No se copió nada al Drive."; rm -rf "$TMP"; exit 1; fi
if [ "$PRUEBA" = 1 ]; then echo "Modo prueba: no se copió nada al Drive."; rm -rf "$TMP"; exit 0; fi

# 2) Sobrescribir en el Drive y verificar que cada copia quedó igual.
n=0; ok=0
while IFS='|' read -r doc dst res; do
  [ -z "$doc" ] && continue
  n=$((n + 1))
  cp -f "$TMP/$n.pdf" "$DRIVE/$dst" && cmp -s "$TMP/$n.pdf" "$DRIVE/$dst" && ok=$((ok + 1)) || echo "NO SE ACTUALIZÓ: $dst"
done <<< "$LISTA"
echo "$ok de $n PDF actualizados en el Drive."
rm -rf "$TMP"
[ "$ok" = "$n" ]
