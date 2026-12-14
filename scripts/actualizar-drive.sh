#!/usr/bin/env bash
# Sincroniza los PDF de los documentos con el Drive de la cátedra y regenera ENLACES.md.
#
#   bash scripts/actualizar-drive.sh             compila todo, sobrescribe los PDF del Drive, verifica y regenera ENLACES.md
#   bash scripts/actualizar-drive.sh --prueba    solo compila (no toca el Drive ni ENLACES.md)
#   bash scripts/actualizar-drive.sh --nuevos    como el primero, pero además crea en el Drive los PDF de la lista que
#                                                todavía no existen (cada uno queda con un enlace nuevo)
#   bash scripts/actualizar-drive.sh --enlaces   solo regenera ENLACES.md (no compila ni copia)
#
# El Drive se escribe por la carpeta sincronizada de Google Drive para escritorio: sobrescribir un archivo conserva su
# ID, y por lo tanto su enlace. Por eso nunca se sube un PDF con la web ni con el conector de Drive: crearía otro
# archivo con otro enlace. Instrucciones completas en CLAUDE.md («Sincronizar con el Drive»).
#
# La carpeta del Drive se busca sola. Si no la encuentra: DRIVE="ruta/a/Drive Cátedra de Estadística2027" bash scripts/actualizar-drive.sh
set -u

REPO="$(cd "$(dirname "$0")/.." && pwd)"
RAIZ="$REPO/typst"
ENLACES="$REPO/ENLACES.md"
ID_CARPETA="1ORXiiRBLAl-cwv24EbELu6588SJ-_6SH"     # carpeta compartida «Drive Cátedra de Estadística2027»
NOMBRE_CARPETA="Drive Cátedra de Estadística2027"
MODO="${1:-}"
case "$MODO" in ""|--prueba|--nuevos|--enlaces) ;; *) echo "Opción desconocida: $MODO"; exit 2 ;; esac

GEN="1-General/Materiales enlazados al aula virtual_Generales_"
LA="Lic. Administración/Materiales linkeados al aula virtual"
LE="Lic. Economía/Estadística I/Materiales linkeados al aula virtual"
CAT="Cátedra de Estadística"
EA="Estadística para Administradores"
EI="Estadística I"

# Documentos que van al Drive. Una línea por PDF:
#   carpeta del documento en typst/ | ruta del PDF dentro de la carpeta del Drive | resolucion (vacío, false o true)
# Un documento con resoluciones genera dos PDF (resolucion=false y resolucion=true).
LISTA="
$CAT/Protocolo Aulas Virtuales|$GEN/Protocolo Aulas Virtuales.pdf|
$CAT/Protocolo Instancias de Evaluación|$GEN/Protocolo Instancias de Evaluación.pdf|
$CAT/Protocolo Instancias de Evaluación Estudiantes|$GEN/Protocolo Instancias de Evaluación Estudiantes.pdf|
$CAT/Acuerdos generales de cátedra|$GEN/Acuerdos generales de cátedra.pdf|
$CAT/Uso de Typst|$GEN/Uso de Typst.pdf|
$CAT/Actualización de HTML de aula virtual|$GEN/Actualización de HTML de aula virtual.pdf|
$CAT/Manual del BOT para docentes|$GEN/Manual del BOT para docentes.pdf|
$CAT/Cronograma de clases de consulta para exámenes_Estadística (LA-LE-CP)|$GEN/Cronograma de clases de consulta para exámenes_Estadística (LA-LE-CP).pdf|
$CAT/Cronograma de clases de consulta para exámenes_Inferencia Estadística|$GEN/Cronograma de clases de consulta para exámenes_Inferencia Estadística.pdf|
$EA/Consigna AATD1|$LA/Consigna AATD1.pdf|
$EA/Modalidad de Cursado|$LA/Modalidad de cursado.pdf|
$EA/Programa modificado|$LA/Programa modificado.pdf|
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
$EI/Cronograma de Consulta Permanentes|$LE/Cronograma de Consulta Permanentes.pdf|
$EI/Resumen de Fórmulas|$LE/Resumen de Fórmulas.pdf|
$EI/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U1|$LE/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U1.pdf|
$EI/Cuadernos Interactivos de Estudio/Cuaderno Interactivo de Estudio U2|$LE/Cuadernos interactivos de estudio/Cuaderno Interactivo de Estudio_U2.pdf|
$EI/TP y Resoluciones/TP1|$LE/TP y resoluciones/TP1.pdf|false
$EI/TP y Resoluciones/TP1|$LE/TP y resoluciones/Resoluciones TP1.pdf|true
$EI/TP y Resoluciones/TP2|$LE/TP y resoluciones/TP2.pdf|false
$EI/TP y Resoluciones/TP2|$LE/TP y resoluciones/Resoluciones TP2.pdf|true
"

# --- Carpeta del Drive -----------------------------------------------------------------------------------------------
buscar_drive() {
  local raiz c
  # Windows (Git Bash): Drive para escritorio monta una unidad (G:, H:, ...).
  # Mac: ~/Library/CloudStorage/GoogleDrive-<cuenta>.
  for raiz in /{d..z} "$HOME"/Library/CloudStorage/GoogleDrive-*; do
    for c in "$raiz/.shortcut-targets-by-id/$ID_CARPETA/$NOMBRE_CARPETA" \
             "$raiz/Mi unidad/$NOMBRE_CARPETA" "$raiz/My Drive/$NOMBRE_CARPETA"; do
      [ -d "$c" ] && { echo "$c"; return 0; }
    done
  done
  return 1
}
if [ "$MODO" != "--prueba" ]; then
  DRIVE="${DRIVE:-$(buscar_drive)}"
  if [ -z "$DRIVE" ] || [ ! -d "$DRIVE" ]; then
    echo "No encuentro la carpeta «$NOMBRE_CARPETA» de Google Drive para escritorio."
    echo "Ver CLAUDE.md («Sincronizar con el Drive»): hay que instalar Drive para escritorio y agregar la carpeta"
    echo "compartida a «Mi unidad» como acceso directo. O indicar la ruta: DRIVE=\"...\" bash scripts/actualizar-drive.sh"
    exit 1
  fi
  echo "Drive: $DRIVE"
fi

# --- ID de Drive de archivos locales (una línea por ruta; vacío si todavía no tiene) -----------------------------
ids_drive() {  # lee rutas por stdin
  if command -v xattr >/dev/null 2>&1 && [ "$(uname)" = "Darwin" ]; then
    while IFS= read -r f; do xattr -p 'com.google.drivefs.item-id#S' "$f" 2>/dev/null || echo; done
  else
    local ps; ps="$(command -v pwsh || command -v powershell.exe || command -v powershell)"
    local lista; lista="$(mktemp)"
    while IFS= read -r f; do cygpath -w "$f"; done > "$lista"
    "$ps" -NoProfile -Command "\$OutputEncoding=[Console]::OutputEncoding=[Text.Encoding]::UTF8
      foreach (\$f in (Get-Content -LiteralPath '$(cygpath -w "$lista" 2>/dev/null || echo "$lista")' -Encoding utf8)) {
        try { (Get-Content -LiteralPath \$f -Stream 'user.drive.id' -ErrorAction Stop | Select-Object -First 1) } catch { '' } }" | tr -d '\r'
    rm -f "$lista"
  fi
}
enlace() { case "$1" in ""|local*) echo "_(sin enlace todavía: volver a correr con --enlaces)_" ;; *) echo "https://drive.google.com/file/d/$1/view" ;; esac; }

# --- ENLACES.md -------------------------------------------------------------------------------------------------------
generar_enlaces() {
  local tmp; tmp="$(mktemp -d)"
  grep -v '^$' <<< "$LISTA" > "$tmp/lista"
  cut -d'|' -f2 "$tmp/lista" | while IFS= read -r dst; do echo "$DRIVE/$dst"; done | ids_drive > "$tmp/ids"
  # PDF de las carpetas de destino que no salen de este repositorio
  cut -d'|' -f2 "$tmp/lista" | while IFS= read -r d; do dirname "$d"; done | sort -u | while IFS= read -r dir; do
    for f in "$DRIVE/$dir"/*.pdf; do [ -f "$f" ] || continue
      grep -qxF "$dir/$(basename "$f")" <(cut -d'|' -f2 "$tmp/lista") || echo "$dir/$(basename "$f")"; done
  done > "$tmp/ajenos"
  while IFS= read -r d; do echo "$DRIVE/$d"; done < "$tmp/ajenos" | ids_drive > "$tmp/ids-ajenos"

  {
    echo "# Enlaces de los documentos en el Drive"
    echo
    echo "<!-- Generado por scripts/actualizar-drive.sh: no editar a mano. -->"
    echo
    echo "Enlaces de los PDF que genera este repositorio, para usar desde otros repositorios (banners del aula, bot, etc.)."
    echo "Los enlaces no cambian cuando se actualiza un PDF. Las rutas son relativas a la carpeta compartida"
    echo "«$NOMBRE_CARPETA». Actualizado: $(date +%Y-%m-%d)."
    local seccion="" i=0 doc dst res nombre
    while IFS='|' read -r doc dst res; do
      i=$((i + 1))
      if [ "${doc%%/*}" != "$seccion" ]; then
        seccion="${doc%%/*}"
        printf '\n## %s\n\n| Documento (carpeta en `typst/`) | PDF en el Drive | Enlace |\n|---|---|---|\n' "$seccion"
      fi
      nombre="${doc#*/}"; [ "$res" = true ] && nombre="$nombre (resoluciones)"
      printf '| %s | %s | %s |\n' "$nombre" "$dst" "$(enlace "$(sed -n "${i}p" "$tmp/ids")")"
    done < "$tmp/lista"

    echo; echo "## Documentos del repositorio que no están en el Drive"; echo
    local hay=0 m
    while IFS= read -r m; do
      d="${m#$RAIZ/}"; d="${d%/main.typ}"
      cut -d'|' -f1 "$tmp/lista" | grep -qxF "$d" || { echo "- \`$d\`"; hay=1; }
    done < <(find "$RAIZ" -name main.typ | sort)
    [ "$hay" = 0 ] && echo "Ninguno."

    echo; echo "## Carpetas del repositorio todavía sin documentos"; echo
    hay=0
    while IFS= read -r g; do d="$(dirname "$g")"; echo "- \`${d#$RAIZ/}\`"; hay=1; done < <(find "$RAIZ" -name .gitkeep | sort)
    [ "$hay" = 0 ] && echo "Ninguna."

    echo; echo "## Otros PDF en las mismas carpetas del Drive (no salen de este repositorio)"; echo
    if [ -s "$tmp/ajenos" ]; then
      echo "| PDF en el Drive | Enlace |"; echo "|---|---|"
      i=0; while IFS= read -r d; do i=$((i + 1)); printf '| %s | %s |\n' "$d" "$(enlace "$(sed -n "${i}p" "$tmp/ids-ajenos")")"; done < "$tmp/ajenos"
    else echo "Ninguno."; fi
  } > "$ENLACES"
  rm -rf "$tmp"
  echo "ENLACES.md regenerado."
  grep -q "sin enlace todavía" "$ENLACES" && echo "Hay PDF que Drive todavía no subió: esperar un minuto y correr con --enlaces."
  return 0
}

if [ "$MODO" = "--enlaces" ]; then generar_enlaces; exit 0; fi

# --- 1) Compilar todo en una carpeta temporal. Si algo falla, no se toca el Drive. ------------------------------------
TMP="$(mktemp -d)"
fallas=0; n=0; nuevos=()
while IFS='|' read -r doc dst res; do
  [ -z "$doc" ] && continue
  n=$((n + 1))
  args=(); [ -n "$res" ] && args=(--input "resolucion=$res")
  if ! typst compile "${args[@]}" "$RAIZ/$doc/main.typ" "$TMP/$n.pdf" 2>"$TMP/$n.err"; then
    echo "NO COMPILA: $doc ${res:+(resolucion=$res)}"; sed 's/^/    /' "$TMP/$n.err"; fallas=$((fallas + 1))
  fi
  if [ "$MODO" != "--prueba" ] && [ ! -f "$DRIVE/$dst" ]; then
    if [ "$MODO" = "--nuevos" ]; then
      [ -d "$DRIVE/$(dirname "$dst")" ] || { echo "NO EXISTE LA CARPETA EN EL DRIVE: $(dirname "$dst")"; fallas=$((fallas + 1)); }
      nuevos+=("$dst")
    else
      echo "NO EXISTE EN EL DRIVE: $dst  (si es un documento nuevo, correr con --nuevos)"; fallas=$((fallas + 1))
    fi
  fi
done <<< "$LISTA"
echo "$n PDF compilados, $fallas problemas."
if [ "$fallas" -gt 0 ]; then echo "No se copió nada al Drive."; rm -rf "$TMP"; exit 1; fi
if [ "$MODO" = "--prueba" ]; then echo "Modo prueba: no se copió nada al Drive."; rm -rf "$TMP"; exit 0; fi

# --- 2) Sobrescribir en el Drive y verificar que cada copia quedó igual. ---------------------------------------------
n=0; ok=0
while IFS='|' read -r doc dst res; do
  [ -z "$doc" ] && continue
  n=$((n + 1))
  cp -f "$TMP/$n.pdf" "$DRIVE/$dst" && cmp -s "$TMP/$n.pdf" "$DRIVE/$dst" && ok=$((ok + 1)) || echo "NO SE ACTUALIZÓ: $dst"
done <<< "$LISTA"
echo "$ok de $n PDF actualizados en el Drive."
rm -rf "$TMP"

# --- 3) PDF nuevos: esperar a que Drive les asigne enlace. -----------------------------------------------------------
if [ "${#nuevos[@]}" -gt 0 ]; then
  echo "PDF nuevos (enlaces nuevos):"
  for dst in "${nuevos[@]}"; do
    id=""; for _ in $(seq 1 12); do id="$(echo "$DRIVE/$dst" | ids_drive)"; case "$id" in ""|local*) sleep 5 ;; *) break ;; esac; done
    echo "  $dst → $(enlace "$id")"
  done
fi

generar_enlaces
[ "$ok" = "$n" ]
