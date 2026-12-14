K01_VENDOR_PATH := vendor/yuxin/k01/proprietary
PRODUCT_COPY_FILES += \
    $(K01_VENDOR_PATH)/etc/firmware/WIFI_RAM_CODE_6735:$(TARGET_COPY_OUT_VENDOR)/firmware/WIFI_RAM_CODE_6735 \
    $(K01_VENDOR_PATH)/etc/firmware/WMT_SOC.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/WMT_SOC.cfg \
    $(K01_VENDOR_PATH)/etc/firmware/ROMv2_lm_patch_1_0_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/ROMv2_lm_patch_1_0_hdr.bin \
    $(K01_VENDOR_PATH)/etc/firmware/ROMv2_lm_patch_1_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/ROMv2_lm_patch_1_1_hdr.bin

PRODUCT_PACKAGES += lights.mt6737m memtrack.mt6737m
