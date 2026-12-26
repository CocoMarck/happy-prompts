#!/bin/bash
# Generación de prompt para saber si el PC esta listo para jugar "x" juego.

set -euo pipefail

# Constantes
source "$(dirname -- "${BASH_SOURCE[0]}")/../helpers/paths.sh"
source "$HELPERS_DIR/prompt.sh" # emit prompt
source "$HELPERS_DIR/pc_info.sh" # general info, lang
source "$HELPERS_DIR/network.sh" # internet download internet upload Mbps

# Variables necesarias
output=""
template="$TEMPLATES_DIR/template_ready_to_game.md"
internet=false
export game="None|Null|Nothing (Ignore)"
export cash="0"
export internet_download="ignore" 
export internet_upload="ignore"

# -------- Usage
usage() {
    cat <<'USAGE'
Usage: ready_to_game.sh [options]
    -g NAME     Name of Game
    -c NUMBER   Budget cash
    -i BOOL     Internet
    -o FILE     Write the file
    -h          This help
USAGE
}

# -------- args
while getopts g:c:i:o:h flag
do
    case "$flag" in
        g) game=${OPTARG};;
        c) cash=${OPTARG};;
        i) internet=true;;
        o) output=${OPTARG};;
        h) usage; exit 0;;
        ?) usage >&2; exit 1;
    esac
done


# Variables
echo Language
export lang="$(run_os_lang)"
echo General info
export general_info="$(run_fastfetch_non_permissive)"
if [[ $internet == true ]]; then
    echo Internet speed
    internet_download="$(bytes_to_mbps "$(measure_download)")"
    internet_upload="$(bytes_to_mbps "$(measure_upload)")"
fi
echo Space
export space="$(df -h)"

# Emit prompt
emit_prompt "$template" "$output"