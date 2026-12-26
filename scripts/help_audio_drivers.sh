#!/bin/bash
# Script para generar un prompt para obtener configuraciones para fortnite.
# Dependencias: bash, coreutils, util-linux(lscpu), grep, gawk, kmod(lsmod/modinfo), gettext(envsubst), fastfetch, sudo, dmidecode, mokutil, dkms, sbsigntools(sbverify), efibootmgr, tpm2-tools

set -euo pipefail

# Constantes
source "$(dirname -- "${BASH_SOURCE[0]}")/../helpers/paths.sh"


# Módulos
source "$HELPERS_DIR/prompt.sh"  # Renderizar plantilla
source "$HELPERS_DIR/pc_info.sh" # Obtener información de hw o sw

# Variables necesarias
output=""
template="$TEMPLATES_DIR/template_audio_drivers.md"

# Variables comandos
export cmd_os_info="$FASTFETCH_NON_PERMISSIVE_COMMAND"
export cmd_lspci_audio="sudo lspci | grep -i audio"
export cmd_energy_audio="cat /sys/module/snd_hda_intel/parameters/power_save"
export cmd_card_codec="grep -i 'Codec:' /proc/asound/card*/codec*"

# -------- Usage
usage() {
    cat <<'USAGE'
Uso: help_audio_drivers.sh [opciones]
    -o ARCHIVO  Escribe el archivo
    -h          Esta ayuda

Ejemplos:
    ./help_audio_drivers.sh -o ./salida.md

USAGE
}


# ------------ args
while getopts o:h flag
do
    case "$flag" in
        o) output=${OPTARG};;
        h) usage; exit 0;;
        ?) usage >&2; exit 1;;
    esac
done

# Variables outputs
echo "OS Info..."
export os_info="$(eval "$cmd_os_info")"
echo "lspci audio..."
export lspci_audio="$(eval "$cmd_lspci_audio")"
echo "Card codec..."
export card_codec="$(eval "$cmd_card_codec")"
echo "Energy of audio..."
export energy_audio="$(eval "$cmd_energy_audio")"

# Emit prompt
emit_prompt "$template" "$output"