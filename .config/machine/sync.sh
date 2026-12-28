#!/usr/bin/env bash
# Genera los archivos derivados de machine.env para apps que no pueden leerlo
# directamente (Ghostty y kitty). Se ejecuta solo al cargar Hyprland,
# pero puedes correrlo a mano tras editar machine.env.
set -euo pipefail

dir="$(cd "$(dirname "$0")" && pwd)"
env_file="$dir/machine.env"
[[ -f "$env_file" ]] || env_file="$dir/machine.env.example"

TERMINAL_FONT_SIZE=13
# shellcheck disable=SC1090
source "$env_file"

out="$HOME/.config/ghostty/.gen/machine.ghostty"
mkdir -p "${out%/*}"
{
    echo "# Generado por ~/.config/machine/sync.sh — no editar a mano."
    echo "font-size = $TERMINAL_FONT_SIZE"
} > "$out"

out="$HOME/.config/kitty/.gen/machine.conf"
mkdir -p "${out%/*}"
{
    echo "# Generado por ~/.config/machine/sync.sh — no editar a mano."
    echo "font_size $TERMINAL_FONT_SIZE"
} > "$out"
