#!/bin/bash
#
# SPDX-License-Identifier: Apache-2.0
#
# Chama o mkbootimg do AOSP, confere o tamanho do ramdisk e acrescenta
# SEANDROIDENFORCE no fim da imagem, antes do rodapé AVB, como a Samsung faz.
set -e

# O aboot deste aparelho ignora o endereço do cabeçalho e carrega o ramdisk em
# 0x83600000. A região reservada other_ext começa em 0x85b00000.
RAMDISK_MAX=$((0x85b00000 - 0x83600000))

ARGS=("$@")
OUTPUT=
RAMDISK=
while [ $# -gt 0 ]; do
    case "$1" in
        --output|-o) OUTPUT="$2"; shift ;;
        --ramdisk) RAMDISK="$2"; shift ;;
    esac
    shift
done

if [ -n "$RAMDISK" ]; then
    SIZE=$(stat -c %s "$RAMDISK")
    if [ "$SIZE" -gt "$RAMDISK_MAX" ]; then
        echo "ERRO: ramdisk com $SIZE bytes; o bootloader do a01q aceita até $RAMDISK_MAX." >&2
        exit 1
    fi
fi

python3 system/tools/mkbootimg/mkbootimg.py "${ARGS[@]}"

if [ -n "$OUTPUT" ]; then
    printf 'SEANDROIDENFORCE' >> "$OUTPUT"
fi
