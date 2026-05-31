# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from our custom product configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from borag device
$(call inherit-product, device/motorola/borag/device.mk)

PRODUCT_DEVICE := borag
PRODUCT_NAME := twrp_borag
PRODUCT_BRAND := motorola
PRODUCT_MODEL := Moto E22
PRODUCT_MANUFACTURER := motorola

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="borag_retail-user 12 SOVS32.121-21-3 f5f52 release-keys"

BUILD_FINGERPRINT := motorola/borag_retail/borag:12/SOVS32.121-21-3/f5f52:user/release-keys
