# Inherit proprietary vendor blobs for OPPO A12 (CPH2083)
$(call inherit-product-if-exists, vendor/oppo/CPH2083/CPH2083-vendor.mk)

# Product Identifiers
PRODUCT_NAME := cph2083
PRODUCT_DEVICE := CPH2083
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := CPH2083
PRODUCT_MANUFACTURER := OPPO

# Overlays (Notch, Battery 4230mAh, Auto-Brightness, Rotation, Wi-Fi/Hotspot ap0, Audio Jack, OTG, SystemUI)
DEVICE_PACKAGE_OVERLAYS += device/oppo/CPH2083/overlay

# System & Vendor Hardware Properties
TARGET_SYSTEM_PROP += device/oppo/CPH2083/cph2083.prop
TARGET_VENDOR_PROP += device/oppo/CPH2083/vendor.prop

# Keylayout, APN Config & Cleaned Vendor Configs
PRODUCT_COPY_FILES += \
    $(foreach f,$(wildcard device/oppo/CPH2083/configs/keylayout/*.kl),$(f):$(TARGET_COPY_OUT_SYSTEM)/usr/keylayout/$(notdir $(f))) \
    $(if $(wildcard device/oppo/CPH2083/configs/apns-conf.xml),device/oppo/CPH2083/configs/apns-conf.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/apns-conf.xml) \
    $(call find-copy-subdir-files,*,device/oppo/CPH2083/vendor_etc,$(TARGET_COPY_OUT_VENDOR)/etc)

# Core HALs & System Services (Matching CPH2083 VINTF Manifest)
PRODUCT_PACKAGES += \
    android.hardware.audio@4.0-impl \
    android.hardware.audio.effect@4.0-impl \
    android.hardware.biometrics.fingerprint@2.1-service \
    android.hardware.bluetooth@1.0-impl \
    android.hardware.camera.provider@2.4-impl \
    android.hardware.configstore@1.1-service \
    android.hardware.drm@1.0-impl \
    android.hardware.drm@1.1-service.clearkey \
    android.hardware.gatekeeper@1.0-impl \
    android.hardware.gnss@1.1-impl \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.health@2.0-impl \
    android.hardware.keymaster@3.0-impl \
    android.hardware.light@2.0-impl \
    android.hardware.media.omx@1.0-service \
    android.hardware.memtrack@1.0-impl \
    android.hardware.power@1.2-impl \
    android.hardware.sensors@1.0-impl \
    android.hardware.thermal@1.0-impl \
    android.hardware.usb@1.1-service \
    android.hardware.vibrator@1.0-impl \
    android.hardware.wifi@1.0-service \
    hostapd \
    wpa_supplicant \
    vndservicemanager

# Rootdir Init Scripts & fstab
PRODUCT_PACKAGES += \
    fstab.mt6765 \
    init.rc \
    init.cph2083.rc \
    init.usb.rc \
    init.zygote64_32.rc
