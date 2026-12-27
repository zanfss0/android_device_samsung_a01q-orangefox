# OrangeFox para o Samsung Galaxy A01 (a01q)

Árvore de recovery OrangeFox (branch `fox_12.1`) para o **SM-A015M / SM-A015M/DS**.

> **Ainda não foi testado em nenhum aparelho.** O executável do recovery abriu
> até a tela principal em um emulador, com uma tela simulada de 720x1520. Touch,
> USB, brilho e gravação em partições só podem ser testados no aparelho.

## O que tem aqui

| Item | Valor |
| --- | --- |
| Chip | SDM439 (`msm8937`) |
| Kernel, DTB e DTBO | os do recovery stock `A015MUBS5CWI3`, sem alteração |
| Userspace | arm64, com kernel 4.9 arm64 |
| Tela | 720x1520, notch central |
| Imagem | cabeçalho v2, partição de 64 MB |

O kernel stock foi escolhido porque já traz os drivers de todas as variantes de
tela e touch do aparelho.

O bootloader sempre carrega o ramdisk em `0x83600000`, por isso o ramdisk
comprimido só pode ter 38797312 bytes. O build falha se passar disso.

## Limitações

- **`/data` criptografado não abre.** Não há descriptografia. Para acessar o
  armazenamento interno é preciso usar *Format Data*, que apaga tudo. Para
  instalar ROMs, use o cartão SD, um pendrive OTG ou `adb sideload`.
- Depois que a ROM inicia, ela criptografa `/data` de novo, e o recovery volta a
  não enxergar o armazenamento interno.
- As partições dinâmicas (`system`, `vendor`, `product`, `odm`) são somente
  leitura; grave-as por zip da ROM ou pelo fastbootd.

## Compilar

1. Baixe o código do OrangeFox `fox_12.1` com o
   [orangefox_sync.sh](https://gitlab.com/OrangeFox/sync).
2. Coloque esta árvore em `device/samsung/a01q`.
3. Extraia o kernel do recovery stock (os binários da Samsung não ficam aqui):

   ```bash
   python3 device/samsung/a01q/tools/extract-stock.py recovery.img
   ```

   O `recovery.img` está no arquivo `AP_*.tar.md5` da firmware. Se vier como
   `.lz4`, descompacte antes com `lz4 -d recovery.img.lz4`.
4. Compile:

   ```bash
   export FOX_BUILD_DEVICE=a01q
   source build/envsetup.sh
   lunch twrp_a01q-eng
   mka adbd recoveryimage
   ```

## Créditos

OrangeFox e TeamWin. Referências usadas na conferência: as árvores de
OrangeFoxRecovery, Samsung-SDM439, brigudav e Zhenya-3415 para SDM439/a01q.
