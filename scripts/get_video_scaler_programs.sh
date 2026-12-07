#!/bin/bash
# Dependencias: fastfetch, curl.
set -euo pipefail

# Constantes
source "$(dirname -- "${BASH_SOURCE[0]}")/../helpers/paths.sh"
template="$TEMPLATES_DIR/template_video_scaler_programs.md"

# Módulos
source "$HELPERS_DIR/network.sh" # Internet
source "$HELPERS_DIR/prompt.sh"  # Renderizar plantilla
source "$HELPERS_DIR/pc_info.sh" # Obtener información de hw o sw

# Variables necesarias
export hardware=""
export resolution_input_list="480p, 720p, 1080p"
export fps_input_list="10, 15, 30, 60"
export resolution_output_list="1080p, 1440p, 2k, 4k"
export fps_output_list="30, 60, 100"
output=""

# Funciones
usage() {
    cat <<'USAGE'
Uso: get_video_scaler_programs.sh [opciones]
    -ir TEXTO   Lista de resoluciones de input
    -if TEXTO   Lista de FPS de input
    -or TEXTO   Lista de resoluciones de output
    -of TEXTO   Lista de FPS de output
    -o ARCHIVO  Escribe el archivo (default: stdout")
    -h          Esta ayuda

Ejemplos:
    ./get_video_scaler_programs.sh

USAGE
}

# ------------ args
while getopts i:f:r:p:o:h flag
do
    case "$flag" in
        i) resolution_input_list=${OPTARG};;
        f) fps_input_list=${OPTARG};;
        r) resolution_output_list=${OPTARG};;
        p) fps_output_list=${OPTARG};;
        o) output=${OPTARG};;
        h) usage; exit 0;;
        ?) usage >&2; exit 1;;
    esac
done

# Obtener o no default
hardware=$(run_fastfetch_non_permissive)

if [ -z "$output" ]; then
    echo "Sin output, no se generara nada..."
fi

# Remplazar texto de template y guardar texto (si es que esta especificado el output).
emit_prompt "$template" "$output"