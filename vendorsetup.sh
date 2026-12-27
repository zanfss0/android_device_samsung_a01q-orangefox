#
# SPDX-License-Identifier: Apache-2.0
#
# Variáveis do OrangeFox para o Galaxy A01 (a01q)

if [ "$1" = "a01q" ] || [ "$FOX_BUILD_DEVICE" = "a01q" ]; then
    export LC_ALL="C"
    export ALLOW_MISSING_DEPENDENCIES=true
    export FOX_BUILD_DEVICE="a01q"
    export FOX_TARGET_DEVICES="a01q"
    export TARGET_DEVICE_ALT="a01q"
    export FOX_BUILD_TYPE="Unofficial"

    # Aparelho
    export FOX_SAMSUNG_DEVICE=1
    export FOX_RECOVERY_INSTALL_PARTITION="/dev/block/bootdevice/by-name/recovery"
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
    export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
    # Vanilla: nunca altera o boot.img sozinho
    export FOX_VANILLA_BUILD=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_QUICK_BACKUP_LIST="/boot;/dtbo;/recovery;"

    # Tela 720x1520 com notch central (medidas na escala de 1080 px de largura)
    export OF_SCREEN_H=2280
    export OF_STATUS_H=88
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_CLOCK_POS=1
    export OF_ALLOW_DISABLE_NAVBAR=0

    # Sem LED de notificação nem lanterna pelo recovery
    export OF_USE_GREEN_LED=0
    export OF_FLASHLIGHT_ENABLE=0

    # Ferramentas
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_NANO_EDITOR=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_DELETE_AROMAFM=1
fi
