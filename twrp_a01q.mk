#
# SPDX-License-Identifier: Apache-2.0
#
# OrangeFox para o Samsung Galaxy A01 (SM-A015M, a01q)

# Userspace de 64 bits: o kernel stock já é arm64
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/samsung/a01q/device.mk)

PRODUCT_DEVICE := a01q
PRODUCT_NAME := twrp_a01q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A015M
PRODUCT_MANUFACTURER := samsung
PRODUCT_RELEASE_NAME := Galaxy A01
