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
export cmd_firmas_locas='
sudo dkms status; mokutil --list-enrolled
echo "=== KERNEL SIGNATURE ==="

sudo sbverify --list "/boot/vmlinuz-$(uname -r)" 2>&1

echo "=== DKMS ==="

sudo dkms status 2>&1

echo "=== LOADED EXTERNAL MODULES ==="

lsmod
cat /proc/sys/kernel/tainted

echo "=== MODULE SIGNERS ==="

for module in $(lsmod | awk '\''NR>1 {print $1}'\''); do
    signer=$(modinfo -F signer "$module" 2>/dev/null)
    if [ -n "$signer" ]; then
        printf  '\''%-35s %s\n'\'' "$module" "$signer"
    fi
done
'
export cmd_kernels="ls -1 /boot/vmlinuz*"
export cmd_fastfetch="$FASTFETCH_NON_PERMISSIVE_COMMAND"
export cmd_uefi_secure_boot='
[ -d /sys/firmware/efi ] && echo "UEFI: YES" || echo "UEFI: NO"

mokutil --sb-state 2>&1
sudo efibootmgr -v 2>&1
'
export cmd_tpm_measured_boot='
echo "=== TPM ==="

ls -l /dev/tpm* 2>&1
sudo tpm2_getcap properties-fixed 2>&1

echo "=== TPM EVENT LOG ==="

if [ -r /sys/kernel/security/tpm0/binary_bios_measurements ]; then
    sudo tpm2_eventlog /sys/kernel/security/tpm0/binary_bios_measurements 2>&1
else
    echo "TPM EVENT LOG NOT AVAILABLE"
fi

echo "=== TPM PCR ==="

sudo tpm2_pcrread sha256:0,2,4,7,14 2>&1
'
export cmd_kernel_requirements='
echo "=== KERNEL REQUIREMENTS ==="

cat /proc/cmdline

cat /sys/kernel/security/lockdown 2>&1

cat /proc/sys/kernel/kexec_load_disabled 2>&1

cat /sys/kernel/security/lsm 2>&1

echo "=== IOMMU ==="

find /sys/kernel/iommu_groups/ -maxdepth 1 -type d 2>/dev/null | wc -l
'
export cmd_mok_keys="sudo mokutil --list-enrolled 2>&1"

export cmd_cat_grub="sudo cat /boot/grub/grub.cfg"

export cmd_current_boot_image="cat /proc/cmdline"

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

# Variables outputs
echo "Recolectando kernels..."
export kernels="$(eval "$cmd_kernels")"
echo "Recolectando fastfetch..."
export fastfetch="$(run_fastfetch_non_permissive)"
echo "Recolectando firmas/modulos..."
export firmas_locas="$(eval "$cmd_firmas_locas")"
echo "Recolectando motherboard/BIOS..."
export motherboard_bios="$(eval "$cmd_motherboard_bios")"
echo "Recolectando CPU..."
export cpuinfo="$(eval "$cmd_cpuinfo")"
echo "Recolectando modo de arranque..."
export startup_mode="$(eval "$cmd_startup_mode")"
echo "Recolectando parametros de arranque..."
export startup_parameters="$(eval "$cmd_startup_parameters")"
echo "Recolectando IOMMU..."
export iommu_info="$(eval "$cmd_iommu_info")"
echo "Recolectando modulos cargados (tainted)..."
export loaded_modules="$(eval "$cmd_loaded_modules")"
echo "Recolectando UEFI/Secure Boot..."
export uefi_secure_boot="$(eval "$cmd_uefi_secure_boot")"
echo "Recolectando TPM/Measured Boot..."
export tpm_measured_boot="$(eval "$cmd_tpm_measured_boot")"
echo "Recolectando requisitos kernel..."
export kernel_requirements="$(eval "$cmd_kernel_requirements")"
echo "Recolectando llaves MOK..."
export mok_keys="$(eval "$cmd_mok_keys")"
echo "Recolectando estado actual de grub cfg"
export cat_grub="$(eval "$cmd_cat_grub")"
echo "Recolectando boot image actual"
export current_boot_image="$(eval "$cmd_current_boot_image")"

# Emit prompt
emit_prompt "$template" "$output"