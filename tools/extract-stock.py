#!/usr/bin/env python3
#
# SPDX-License-Identifier: Apache-2.0
#
"""Extrai kernel, DTB e DTBO do recovery stock para prebuilt/.

Uso: python3 tools/extract-stock.py recovery.img
"""
import pathlib
import struct
import sys

PAGE_FIELD = 36


def pages(size, page):
    return (size + page - 1) // page * page


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    data = pathlib.Path(sys.argv[1]).read_bytes()
    if data[:4] == b'\x04\x22\x4d\x18':
        sys.exit('Arquivo .lz4: descompacte antes com "lz4 -d recovery.img.lz4".')
    if data[:8] != b'ANDROID!':
        sys.exit('Isto não é uma imagem de recovery Android.')
    kernel, _, ramdisk, _, second = struct.unpack_from('<5I', data, 8)
    page, version = struct.unpack_from('<2I', data, PAGE_FIELD)
    if version != 2:
        sys.exit(f'Cabeçalho v{version}; o esperado era v2.')
    dtbo_size, dtbo_off, _ = struct.unpack_from('<IQI', data, 1632)
    dtb_size, = struct.unpack_from('<I', data, 1648)

    pos = page
    parts = {'Image.gz': (pos, kernel)}
    pos += pages(kernel, page) + pages(ramdisk, page) + pages(second, page)
    if pos != dtbo_off:
        sys.exit('Offset do recovery_dtbo não confere.')
    parts['dtbo.img'] = (pos, dtbo_size)
    parts['dtb/a01q.dtb'] = (pos + pages(dtbo_size, page), dtb_size)

    magic = {'Image.gz': b'\x1f\x8b', 'dtbo.img': b'\xd7\xb7\xab\x1e',
             'dtb/a01q.dtb': b'\xd0\x0d\xfe\xed'}
    out = pathlib.Path(__file__).resolve().parent.parent / 'prebuilt'
    for name, (start, size) in parts.items():
        blob = data[start:start + size]
        if len(blob) != size or not blob.startswith(magic[name]):
            sys.exit(f'{name}: conteúdo inesperado.')
        (out / name).parent.mkdir(parents=True, exist_ok=True)
        (out / name).write_bytes(blob)
        print(f'{name}: {size} bytes')


if __name__ == '__main__':
    main()
