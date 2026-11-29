$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)
$(call inherit-product, device/oppo/CPH2083/device_CPH2083.mk)

PRODUCT_NAME := aosp_CPH2083
PRODUCT_DEVICE := CPH2083
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := CPH2083
PRODUCT_MANUFACTURER := OPPO
