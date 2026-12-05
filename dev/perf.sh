#!/usr/bin/env bash
# dev/perf.sh — consumo del shell en reposo, medido en un Hyprland anidado (dev/try.sh) con un HOME falso.
#
#   dev/perf.sh               reposo: 20 s tras asentarse
#   dev/perf.sh -t 40         ventana de medida en segundos
#   dev/perf.sh -v ajustes    además mide con esa vista abierta (spotlight, ajustes, vista…)
#   dev/perf.sh -s '.barModules -= ["voz"]'   con los ajustes cambiados por esa expresión de jq (para buscar qué gasta)
#   dev/perf.sh -c 3          fugas: abre y cierra todas las vistas y secciones de Ajustes 3 veces y da la memoria
#                             (anónima) tras cada vuelta; si sigue subiendo después de la primera, algo no se libera
#
# Imprime CPU del hilo principal de Quickshell (JS/QML), de los hilos de render, de los procesos que lanza, y la
# memoria (RSS y PSS, que reparte lo compartido; debajo, el PSS de cada programa de la sesión de más de 3 MB).
# Sirve para comparar antes y después de un cambio: la sesión anidada no recibe tu teclado ni tu ratón.
set -uo pipefail
ROOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"
T=20; VIEW=""; CYC=0
while getopts "t:v:c:s:" o; do case $o in t) T=$OPTARG;; v) VIEW=$OPTARG;; c) CYC=$OPTARG;; s) SET=$OPTARG;; *) exit 1;; esac; done
VIEWS="spotlight ajustes energia fondos actualizaciones vista widgets w-clima w-sistema bienvenida atajos musica captura color tareas remoto maquinas impresion restauracion"
SECTIONS="$(grep -oE '\{ (grp: "[^"]*", )?key: "[a-z]+"' "$ROOT/config/quickshell/modules/settings/SettingsApp.qml" | sed -E 's/.*"([a-z]+)"/\1/' | tr '\n' ' ')"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/hq-perf.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
FH="$TMP/home"
mkdir -p "$FH/.config" "$FH/.local/state" "$FH/.cache"
cp -rL "$HOME/.config/hyprq" "$FH/.config/" 2>/dev/null || mkdir -p "$FH/.config/hyprq"
cp -rL "$HOME/.local/state/hyprq" "$FH/.local/state/" 2>/dev/null || true
[ -d "$HOME/.config/hypr" ] && cp -rL "$HOME/.config/hypr" "$FH/.config/" 2>/dev/null
if [ -n "${SET:-}" ]; then
  f="$FH/.config/hyprq/settings.json"; [ -f "$f" ] || echo '{}' > "$f"
  jq "$SET" "$f" > "$f.n" && mv "$f.n" "$f" || { echo "-s: expresión de jq no válida" >&2; exit 1; }
fi

cat > "$TMP/probe.sh" <<EOF
#!/bin/bash
q=""; for p in \$(pgrep -x qs); do tr '\0' '\n' < /proc/\$p/environ 2>/dev/null | grep -qx "HYPRLAND_INSTANCE_SIGNATURE=\$HYPRLAND_INSTANCE_SIGNATURE" && q=\$p; done
[ -n "\$q" ] || { echo "sin Quickshell en la prueba"; exit 1; }
hz=\$(getconf CLK_TCK)
snap() {   # principal render resto hijos
  local m=0 r=0 o=0 t c n
  for t in /proc/\$q/task/*; do
    c=\$(awk '{print \$14+\$15}' \$t/stat 2>/dev/null) || continue; n=\$(cat \$t/comm 2>/dev/null)
    if [ "\$(basename \$t)" = "\$q" ]; then m=\$c; elif [ "\$n" = QSGRenderThread ]; then r=\$((r+c)); else o=\$((o+c)); fi
  done
  echo "\$m \$r \$o \$(awk '{print \$16+\$17}' /proc/\$q/stat)"
}
measure() {
  read -r m0 r0 o0 h0 < <(snap); sleep $T; read -r m1 r1 o1 h1 < <(snap)
  pc() { echo "scale=2; 100 * (\$1) / (\$hz * $T)" | bc; }
  printf '  %-10s principal %5s %%  render %5s %%  otros hilos %5s %%  procesos lanzados %5s %%   RSS %s MB\n' "\$1" \
    "\$(pc \$((m1-m0)))" "\$(pc \$((r1-r0)))" "\$(pc \$((o1-o0)))" "\$(pc \$((h1-h0)))" "\$((\$(awk '/VmRSS/{print \$2}' /proc/\$q/status) / 1024))"
}
pss() { awk '/^Pss:/{p=\$2} /^Pss_Anon:/{a=\$2} END{printf "%d %d", p/1024, a/1024}' /proc/\$1/smaps_rollup 2>/dev/null; }
others() {   # todo lo que corre en la sesión de prueba, sin Hyprland: PSS en MB por programa
  local p k
  for p in \$(pgrep -u "\$(id -u)"); do
    { tr '\0' '\n' < /proc/\$p/environ; } 2>/dev/null | grep -qx "HYPRLAND_INSTANCE_SIGNATURE=\$HYPRLAND_INSTANCE_SIGNATURE" || continue
    k=\$(awk '/^Pss:/{print \$2}' /proc/\$p/smaps_rollup 2>/dev/null); [ -n "\$k" ] || continue
    [ "\$k" -gt 3000 ] && echo "      \$((k/1024)) MB  \$(tr '\0' ' ' < /proc/\$p/cmdline | cut -c1-90)"
  done | sort -rn
}
anon() { echo \$((\$(awk '/RssAnon/{print \$2}' /proc/\$q/status) / 1024)); }
if [ "$CYC" -gt 0 ]; then
  Q="\${QS:-qs -p $ROOT/config/quickshell}"
  echo "  arranque   memoria anónima \$(anon) MB"
  for i in \$(seq $CYC); do
    for v in $VIEWS; do \$Q ipc call shell open "\$v"; sleep 0.8; \$Q ipc call shell close 2>/dev/null; sleep 0.3; done
    for s in $SECTIONS; do \$Q ipc call settings open "\$s"; sleep 0.6; done; \$Q ipc call settings close; sleep 4
    echo "  vuelta \$i   memoria anónima \$(anon) MB"
  done
  sleep 60; echo "  60 s después (vistas ya descargadas) \$(anon) MB"
  exit 0
fi
measure reposo
read -r P A < <(pss \$q); echo "  qs PSS \$P MB · PSS anónima \$A MB · hilos \$(ls /proc/\$q/task | wc -l)"
others
if [ -n "$VIEW" ]; then \$QS ipc call shell open "$VIEW"; sleep 3; measure "$VIEW"; fi
EOF
chmod +x "$TMP/probe.sh"

echo "▸ Sesión anidada con HOME falso; medida de ${T} s tras asentarse (~$((T + 30)) s)…"
( export HQ_ROOT="$ROOT" HOME="$FH"; "$ROOT/dev/try.sh" -w 20 -x "$TMP/probe.sh" -o "$TMP/perf.png" 2>&1 ) \
  | sed -n '/--- sonda ---/,/^captura:/p' | grep -vE '^(--- sonda ---|captura:)'
