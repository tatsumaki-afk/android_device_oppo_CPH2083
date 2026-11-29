LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)

LOCAL_MODULE := fstab.mt6765
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_SRC_FILES := etc/fstab.mt6765
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR_ETC)
include $(BUILD_PREBUILT)

$(foreach rc,$(wildcard $(LOCAL_PATH)/init*.rc), \
  $(eval include $(CLEAR_VARS)) \
  $(eval LOCAL_MODULE := $(notdir $(rc))) \
  $(eval LOCAL_MODULE_TAGS := optional) \
  $(eval LOCAL_MODULE_CLASS := ETC) \
  $(eval LOCAL_SRC_FILES := $(notdir $(rc))) \
  $(eval LOCAL_MODULE_PATH := $(TARGET_OUT_ROOT_ETC)/init) \
  $(eval include $(BUILD_PREBUILT)))
