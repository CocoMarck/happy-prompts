#!/bin/bash
FASTFETCH_NON_PERMISSIVE_COMMAND="fastfetch -s os:kernel:de:wm:cpu:gpu:memory:disk:display --logo none"
OS_LANG_COMMAND="locale | grep -i LANG="

run_fastfetch_non_permissive() {
    eval "$FASTFETCH_NON_PERMISSIVE_COMMAND" 
}

run_os_lang() {
    eval "$OS_LANG_COMMAND"
}