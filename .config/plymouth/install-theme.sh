#!/usr/bin/env bash
# Instala el tema de Plymouth "g0": el logo de Arch que ya muestra el arranque (el mismo
# splash-arch.bmp de la imagen del kernel, centrado sobre negro) con el indicador de carga
# del tema "spinner" debajo. Se basa en spinner (viene con plymouth).
#
#   sudo ~/.config/plymouth/install-theme.sh
#
# Después: añadir `plymouth` a HOOKS en /etc/mkinitcpio.conf y `splash` al cmdline de
# limine.conf; este script elige el tema y regenera la imagen del kernel (-R).
set -euo pipefail

src=/usr/share/plymouth/themes/spinner
dst=/usr/share/plymouth/themes/g0
here="$(cd "$(dirname "$0")" && pwd)"

[[ $EUID -eq 0 ]] || { echo "Ejecútalo con sudo." >&2; exit 1; }
[[ -d $src ]] || { echo "Falta $src: instala plymouth primero (pacman -S plymouth)." >&2; exit 1; }

rm -rf "$dst"
cp -r "$src" "$dst"
mv "$dst/spinner.plymouth" "$dst/g0.plymouth"
install -m644 "$here/g0/watermark.png" "$dst/watermark.png"

conf="$dst/g0.plymouth"
# Cambia una clave si existe; si no, la añade a la sección [two-step].
set_key() {
    if grep -q "^$1=" "$conf"; then
        sed -i "s|^$1=.*|$1=$2|" "$conf"
    else
        sed -i "/^\[two-step\]/a $1=$2" "$conf"
    fi
}
sed -i 's|^Name=.*|Name=g0|' "$conf"
set_key ImageDir "$dst"
# El logo, centrado como lo deja la imagen del kernel; el indicador, más abajo.
set_key WatermarkHorizontalAlignment .5
set_key WatermarkVerticalAlignment .5
set_key HorizontalAlignment .5
set_key VerticalAlignment .68
# Fondo negro (no el logo del fabricante) y sin transiciones raras.
set_key UseFirmwareBackground false
set_key BackgroundStartColor 0x000000
set_key BackgroundEndColor 0x000000
set_key Transition none

echo "Tema instalado en $dst:"
cat "$conf"
plymouth-set-default-theme -R g0
