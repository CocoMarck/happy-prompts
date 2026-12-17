#!/bin/bash
# Script para generar un prompt para obtener configuraciones para fortnite.

set -euo pipefail

# Constantes
source "$(dirname -- "${BASH_SOURCE[0]}")/../helpers/paths.sh"

# Módulos
source "$HELPERS_DIR/prompt.sh"  # Renderizar plantilla
source "$HELPERS_DIR/pc_info.sh" # Obtener información de hw o sw

# Variables necesarias
output=""
template="$TEMPLATES_DIR/template_eac_fortnite_gnu_linux.md"

# Variables comandos
export cmd_loaded_modules="cat /proc/sys/kernel/tainted"
export cmd_startup_mode='
[ -d /sys/firmware/efi ] && echo "Modo: UEFI" || echo "Modo: Legacy/BIOS"\n
mokutil --sb-state 2>/dev/null || dmesg | grep -i -E "secure boot|efi" | head -n 10
ls -la /dev/tpm* 2>/dev/null || echo "Sin dispositivo /dev/tpm*"
'
export cmd_startup_parameters='
cat /proc/cmdline
cat /sys/kernel/security/lockdown 2>/dev/null || echo "lockdown no expuesto"
cat /proc/sys/kernel/kexec_load_disabled 2>/dev/null || echo "kexec_load_disabled no expuesto"
cat /sys/kernel/security/lsm 2>/dev/null || echo "lsm no expuesto"
'
export cmd_iommu_info='
sudo dmesg | head -n 20
find /sys/kernel/iommu_groups/ -maxdepth 1 2>/dev/null | wc -l
'
export cmd_cpuinfo="lscpu"
export cmd_motherboard_bios="sudo dmidecode -t baseboard -t bios"
export cmd_firmas_locas="sudo dkms status; mokutil --list-enrolled"
export cmd_kernels="ls -1 /boot/vmlinuz*"
export cmd_fastfetch="$FASTFETCH_NON_PERMISSIVE_COMMAND"

# Varables outputs
export loaded_modules="$(eval "$cmd_loaded_modules")"
export startup_mode="$(eval "$cmd_startup_mode")"
export startup_parameters="$(eval "$cmd_startup_parameters")"
export iommu_info="$(eval "$cmd_iommu_info")"
export cpuinfo="$(eval "$cmd_cpuinfo")"
export motherboard_bios="$(eval "$cmd_motherboard_bios")"
export firmas_locas="$(eval "$cmd_firmas_locas")"
export kernels="$(eval "$cmd_kernels")"
export fastfetch="$(run_fastfetch_non_permissive)"

# -------- Usage
usage() {
    cat <<'USAGE'
Uso: eac_fortnite_gnu_linux.sh [opciones]
    -o ARCHIVO  Escribe el archivo
    -h          Esta ayuda

Ejemplos:
    ./eac_fortnite_gnu_linu.sh -o ./salida.md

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

# Emit prompt
emit_prompt "$template" "$output"