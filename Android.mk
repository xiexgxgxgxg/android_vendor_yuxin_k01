# Use separate private paths for Android 6 libraries with conflicting SONAMEs.
LOCAL_PATH := $(call my-dir)
define k01-radio-blob
include $$(CLEAR_VARS)
LOCAL_MODULE := k01_radio_$(1)_$(basename $(2))
LOCAL_MODULE_CLASS := $(if $(filter bin,$(1)),EXECUTABLES,SHARED_LIBRARIES)
LOCAL_MODULE_TAGS := optional
LOCAL_VENDOR_MODULE := true
LOCAL_MULTILIB := $(if $(filter lib64,$(1)),64,32)
LOCAL_MODULE_PATH := $$(TARGET_OUT_VENDOR)/$(1)/k01-radio
LOCAL_MODULE_STEM := $(2)
LOCAL_SRC_FILES := $(if $(filter bin,$(1)),radio,proprietary/$(1))/$(2)
LOCAL_CHECK_ELF_FILES := false
LOCAL_STRIP_MODULE := false
include $$(BUILD_PREBUILT)
endef
$(foreach name,ccci_fsd ccci_mdinit gsm0710muxd,$(eval $(call k01-radio-blob,bin,$(name))))
$(foreach name,libccci_util libnvram libcustom_nvram libnvram_platform libnvram_sec libmtk_drvb libaed libmrdump libfs_mgr,$(eval $(call k01-radio-blob,lib,$(name).so)))
$(foreach name,libaed libccci_util libmal libmdfx libmrdump librilmtk librilutils mtk-ril,$(eval $(call k01-radio-blob,lib64,$(name).so)))
