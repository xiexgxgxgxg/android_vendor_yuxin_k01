K01_VENDOR_PATH := vendor/yuxin/k01/proprietary
PRODUCT_COPY_FILES += \
    $(K01_VENDOR_PATH)/etc/firmware/WIFI_RAM_CODE_6735:$(TARGET_COPY_OUT_VENDOR)/firmware/WIFI_RAM_CODE_6735 \
    $(K01_VENDOR_PATH)/etc/firmware/WMT_SOC.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/WMT_SOC.cfg \
    $(K01_VENDOR_PATH)/etc/firmware/ROMv2_lm_patch_1_0_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/ROMv2_lm_patch_1_0_hdr.bin \
    $(K01_VENDOR_PATH)/etc/firmware/ROMv2_lm_patch_1_1_hdr.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/ROMv2_lm_patch_1_1_hdr.bin

PRODUCT_PACKAGES += lights.mt6737m memtrack.mt6737m

# The K01 MD1 loader searches /etc/firmware for the 1_lwg_n pair.
PRODUCT_COPY_FILES += \
    $(K01_VENDOR_PATH)/etc/firmware/modem_1_lwg_n.img:system/etc/firmware/modem_1_lwg_n.img \
    $(K01_VENDOR_PATH)/etc/firmware/dsp_1_lwg_n.bin:system/etc/firmware/dsp_1_lwg_n.bin

PRODUCT_PACKAGES += k01_wmt_loader k01_6620_launcher
PRODUCT_PACKAGES += k01_libbt_vendor k01_libbluetooth_mtk

PRODUCT_COPY_FILES += vendor/yuxin/k01/radio/k01-ccci:$(TARGET_COPY_OUT_VENDOR)/etc/k01-ccci
PRODUCT_PACKAGES += \
    $(addprefix k01_radio_bin_,ccci_fsd ccci_mdinit gsm0710muxd) \
    $(addprefix k01_radio_lib_,libccci_util libnvram libcustom_nvram libnvram_platform libnvram_sec libmtk_drvb libaed libmrdump libfs_mgr) \
    $(addprefix k01_radio_lib64_,libaed libccci_util libmal libmdfx libmrdump librilmtk librilutils mtk-ril)
