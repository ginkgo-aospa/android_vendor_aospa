#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# Check for target product
ifeq (aospa_ginkgo,$(TARGET_PRODUCT))

# Inherit from framework configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from ginkgo device configuration
$(call inherit-product, device/xiaomi/ginkgo/device.mk)

# Inherit from common AOSPA configuration
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

# Device identifier
PRODUCT_NAME := aospa_ginkgo
PRODUCT_DEVICE := ginkgo
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi Note 8
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Bootanimation
TARGET_BOOT_ANIMATION_RES := 1080

# Use CCodec on 4.14 kernel (OMX service is unavailable)
PRODUCT_ODM_PROPERTIES := $(filter-out debug.stagefright.ccodec=0,$(PRODUCT_ODM_PROPERTIES))
PRODUCT_ODM_PROPERTIES += debug.stagefright.ccodec=1

# Use FunctionFS MTP with QTI USB Gadget HAL
PRODUCT_PROPERTY_OVERRIDES := $(filter-out vendor.usb.use_ffs_mtp=0,$(PRODUCT_PROPERTY_OVERRIDES))
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.usb.use_ffs_mtp=1 \
    sys.usb.mtp.batchcancel=1

# Remove conflicting trinket audio defaults overridden in device vendor.prop
PRODUCT_PROPERTY_OVERRIDES := $(filter-out \
    vendor.audio.feature.compr_voip.enable=false \
    vendor.audio.feature.kpi_optimize.enable=true \
    vendor.audio.feature.spkr_prot.enable=true \
    vendor.audio.offload.buffer.size.kb=32 \
    vendor.audio.offload.track.enable=true,$(PRODUCT_PROPERTY_OVERRIDES))

# Replace QCOM QBG/SM8350 charging daemon with SM6125/PMI632 blobs
PRODUCT_PACKAGES := $(filter-out hvdcp_opti init.qti.chg_policy,$(PRODUCT_PACKAGES))
PRODUCT_SOONG_NAMESPACES := $(filter-out vendor/qcom/common/vendor/charging,$(PRODUCT_SOONG_NAMESPACES))

endif
