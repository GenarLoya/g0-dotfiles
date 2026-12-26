#!/usr/bin/env bash
# Fondos de pantalla para el selector de gpui-shell (~/.config/gpui-shell/src/walls.rs).
#   wallpaper.sh list             -> "<ruta>\t<miniatura>\t<1 si es el actual>\t<copia a tamaño de pantalla>"
#                                    por cada fondo
#   wallpaper.sh set <ruta> [x,y] -> pone ese fondo (awww); x,y: centro del círculo de la
#                                    transición, en píxeles desde abajo a la izquierda
#   wallpaper.sh random           -> pone uno al azar distinto del actual

WALLS_DIR="$HOME/.config/hypr/walls"
THUMBS_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/wallpaper-thumbs"
SHELL_BIN="$HOME/.local/bin/gpui-shell" # `gpui-shell theme apply`: en modo auto recalcula los colores con el fondo nuevo

current() {
  awww query 2>/dev/null | sed -n 's/.*currently displaying: image: //p' | head -1
}

walls() {
  find "$WALLS_DIR" -maxdepth 1 -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.gif' \) | sort
}

# Copias reducidas (los originales son de 5K+ y tardan en cargarse):
#   thumb <ruta> icon    -> 320x180 recortada a 16:9, para el carrete
#   thumb <ruta> screen  -> tamaño de pantalla (1920x1080, cubriendo), para la vista previa
thumb() {
  local src=$1 kind=$2 name dst
  name=$(printf '%s' "$src" | md5sum | cut -c1-16)
  dst="$THUMBS_DIR/$name-$kind.jpg"
  if [[ ! -f $dst || $src -nt $dst ]]; then
    mkdir -p "$THUMBS_DIR"
    if [[ $kind == icon ]]; then
      magick "$src[0]" -thumbnail '320x180^' -gravity center -extent 320x180 -quality 85 "$dst" 2>/dev/null || return 1
    else
      magick "$src[0]" -resize '1920x1080^' -quality 90 "$dst" 2>/dev/null || return 1
    fi
  fi
  printf '%s' "$dst"
}

set_wall() {
  [[ -f $1 ]] || { notify-send -a Wallpaper -u critical "Not found" "$1"; exit 1; }
  awww img --transition-type grow --transition-pos "${2:-0.5,0.5}" --transition-duration 1 "$1"
  setsid -f "$SHELL_BIN" theme apply "$1" </dev/null >/dev/null 2>&1
}

case "${1:-}" in
  list)
    cur=$(current)
    walls | while IFS= read -r w; do
      i=$(thumb "$w" icon) || i=""
      s=$(thumb "$w" screen) || s=""
      printf '%s\t%s\t%s\t%s\n' "$w" "$i" "$([[ $w == "$cur" ]] && echo 1 || echo 0)" "$s"
    done
    ;;
  set)
    set_wall "${2:-}" "${3:-}"
    ;;
  random)
    cur=$(current)
    mapfile -t all < <(walls | grep -vxF -- "$cur")
    (( ${#all[@]} )) || mapfile -t all < <(walls)
    (( ${#all[@]} )) || { notify-send -a Wallpaper "No wallpapers in $WALLS_DIR"; exit 1; }
    wall=${all[RANDOM % ${#all[@]}]}
    awww img --transition-type random "$wall"
    setsid -f "$SHELL_BIN" theme apply "$wall" </dev/null >/dev/null 2>&1
    ;;
  *)
    echo "usage: $0 <list|set <path> [x,y]|random>" >&2
    exit 1
    ;;
esac
