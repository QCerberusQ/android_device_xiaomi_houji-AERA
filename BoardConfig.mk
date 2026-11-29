#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Building with minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# Rules
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic

# Assert
TARGET_OTA_ASSERT_DEVICE := houji,houjiin

# Power
ENABLE_CPUSETS := true
ENABLE_SCHEDBOOST := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := houji
TARGET_NO_BOOTLOADER := true
TARGET_USES_UEFI := true
TARGET_USES_VULKAN := true

# Platform
TARGET_BOARD_PLATFORM := xiaomi_sm8650
TARGET_BOARD_PLATFORM_GPU := qcom-adreno750
QCOM_BOARD_PLATFORMS += xiaomi_sm8650

# Kernel
TARGET_KERNEL_ARCH            := arm64
TARGET_KERNEL_HEADER_ARCH     := arm64
BOARD_KERNEL_IMAGE_NAME       := Image
BOARD_BOOT_HEADER_VERSION     := 4
BOARD_KERNEL_PAGESIZE         := 4096
TARGET_KERNEL_CLANG_COMPILE   := true
TARGET_PREBUILT_KERNEL        := $(DEVICE_PATH)/prebuilt/kernel
BOARD_MKBOOTIMG_ARGS          += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS          += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_USES_GENERIC_KERNEL_IMAGE := true

# Ramdisk use lz4
BOARD_RAMDISK_USE_LZ4 := true

# A/B
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true

AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    init_boot \
    vendor_boot \
    dtbo \
    vbmeta \
    vbmeta_system \
    odm \
    product \
    system \
    system_ext \
    system_dlkm \
    vendor \
    vendor_dlkm

# Partitions
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := true
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 104857600

# Dynamic Partition
BOARD_SUPER_PARTITION_SIZE := 11811160064
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 11809841488
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := odm product system system_dlkm system_ext vendor vendor_dlkm

# File systems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# Workaround for error copying vendor files to recovery ramdisk
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor

TARGET_COPY_OUT_ODM := odm
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := ext4

BOARD_USES_VENDOR_DLKMIMAGE := true
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_VBMETA_SYSTEM := system system_dlkm system_ext product
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA4096
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2

# Extras
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
BOARD_HAS_LARGE_FILESYSTEM := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888

# Crypto
FIXED_DECRYPT := true
AERA_INCLUDE_CRYPTO := $(FIXED_DECRYPT)
AERA_INCLUDE_CRYPTO_FBE := $(FIXED_DECRYPT)
AERA_INCLUDE_FBE_METADATA_DECRYPT := $(FIXED_DECRYPT)
BOARD_USES_QCOM_FBE_DECRYPTION := $(FIXED_DECRYPT)
AERA_USE_FSCRYPT_POLICY := 2

# Init
TARGET_INIT_VENDOR_LIB := //$(DEVICE_PATH):libinit_xiaomi_sm8650
TARGET_RECOVERY_DEVICE_MODULES := libinit_xiaomi_sm8650
TARGET_PLATFORM_DEVICE_BASE := /devices/soc/

BOARD_USES_METADATA_PARTITION := true
PLATFORM_VERSION := 99.87.36
PLATFORM_SECURITY_PATCH := 2099-12-31
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
VENDOR_SECURITY_PATCH   := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH     := $(PLATFORM_SECURITY_PATCH)

# -----------------------------------------------------------------------------
# Aera Configuration
# -----------------------------------------------------------------------------

# Display & UI
AERA_THEME := portrait_hdpi
AERA_UI_ADAPTIVE_RESOLUTION := true
AERA_SCREEN_H := 2403
AERA_MAX_BRIGHTNESS := 2047
AERA_DEFAULT_BRIGHTNESS := 1200
AERA_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
AERA_FRAMERATE := 120
#AERA_SCREEN_BLANK_ON_BOOT := true
AERA_EXTRA_LANGUAGES := true

# Storage & File Systems
RECOVERY_SDCARD_ON_DATA := true
TARGET_USES_MKE2FS := true
AERA_INCLUDE_FUSE_EXFAT := true
AERA_NO_EXFAT_FUSE := true
AERA_INCLUDE_FUSE_NTFS := true
AERA_INCLUDE_NTFS_3G := true

# Input & Haptics
AERA_INPUT_BLACKLIST := "hbtp_vm"
AERA_SUPPORT_INPUT_AIDL_HAPTICS := true
AERA_SUPPORT_INPUT_AIDL_HAPTICS_FQNAME := "IVibrator/vibratorfeature"
AERA_SUPPORT_INPUT_AIDL_HAPTICS_FIX_OFF := true

# Tools & Utilities
AERA_INCLUDE_FASTBOOTD := true
AERA_USE_TOOLBOX := true
AERA_INCLUDE_7ZA := true
AERA_INCLUDE_RESETPROP := true
AERA_INCLUDE_LIBRESETPROP := true
AERA_INCLUDE_REPACKTOOLS := true
AERA_INCLUDE_LPDUMP := true
AERA_INCLUDE_LPTOOLS := true

# Debugging & Logging
TARGET_USES_LOGD := true
AERA_INCLUDE_LOGCAT := true
# The Android module is crash_dump; its ARM64 installed filename is crash_dump64.
TARGET_RECOVERY_DEVICE_MODULES += debuggerd crash_dump service
RECOVERY_BINARY_SOURCE_FILES += \
    $(TARGET_OUT_EXECUTABLES)/debuggerd \
    $(TARGET_OUT_EXECUTABLES)/crash_dump64 \
    $(TARGET_OUT_EXECUTABLES)/service \
    $(TARGET_RECOVERY_ROOT_OUT)/system/bin/linker64
# Diagnostic dependencies; the image checker also checks the crash helper's
# PT_INTERP and complete DT_NEEDED closure, including the recovery linker.
HOUJI_RECOVERY_DIAGNOSTIC_LIBRARIES := \
    libdebuggerd_client \
    libprocinfo \
    libfs_mgr_binder \
    libsnapshot
TARGET_RECOVERY_DEVICE_MODULES += $(HOUJI_RECOVERY_DIAGNOSTIC_LIBRARIES)
RECOVERY_LIBRARY_SOURCE_FILES += \
    $(addprefix $(TARGET_OUT_SHARED_LIBRARIES)/,$(addsuffix .so,$(HOUJI_RECOVERY_DIAGNOSTIC_LIBRARIES)))
TARGET_RECOVERY_DEVICE_MODULES += strace
RECOVERY_BINARY_SOURCE_FILES += $(TARGET_OUT_EXECUTABLES)/strace

# Hardware, System & Crypto
AERA_EXCLUDE_APEX := true
AERA_EXCLUDE_DEFAULT_USB_INIT := true
AERA_HAS_EDL_MODE := false
AERA_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true
AERA_CUSTOM_CPU_TEMP_PATH := "/sys/class/thermal/thermal_zone1/temp"
TARGET_RECOVERY_QCOM_RTC_FIX := true
AERA_INCLUDE_OMAPI := true
AERA_OMAPI_UUID := 534552454144595f48414c5f55554944

# Modules Load
# Native FastRPC precedes AudioPD; all payloads come from installed partitions.
# VA and WCD939x slaves are runtime codec prerequisites.
# Use native early dependency resolution for their installed modules.
# audio_pkt must probe at ADSP boot; loaded later it stays "dev is in reset".
AERA_LOAD_VENDOR_MODULES := "drm_display_helper.ko qseecom_proxy.ko smcinvoke_dlkm.ko hdcp_qseecom_dlkm.ko gh_irq_lend.ko gh_mem_notifier.ko qcom_glink.ko qrtr-smd.ko qcom_glink_smem.ko qcom_smd.ko rproc_qcom_common.ko qmi_helpers.ko pdr_interface.ko pmic_glink.ko altmode-glink.ko redriver.ko repeater.ko ucsi_glink.ko wcd_usbss_i2c.ko dwc3-msm.ko msm_ext_display.ko sync_fence.ko msm_hw_fence.ko llcc-qcom.ko panel_event_notifier.ko msm-mmrm.ko pm8941-pwrkey.ko msm_drm.ko msm_sysstats.ko msm_performance.ko coresight.ko msm_kgsl.ko q6_pdr_dlkm.ko q6_notifier_dlkm.ko snd_event_dlkm.ko gpr_dlkm.ko audpkt_ion_dlkm.ko audio_pkt_dlkm.ko spf_core_dlkm.ko qcom_sysmon.ko qcom_q6v5.ko qcom_pil_info.ko qcom_ramdump.ko qcom_q6v5_pas.ko adsp_loader_dlkm.ko xiaomi_touch.ko synaptics_tcm2.ko nxp-nci.ko stm_st54se_gpio.ko stm_nfc_i2c.ko cnss_utils.ko cnss_prealloc.ko cnss_plat_ipc_qmi_svc.ko pcie-pdc.ko pci-msm-drv.ko mhi.ko wlan_firmware_service.ko cnss2.ko frpc-adsprpc.ko lpass_cdc_va_macro_dlkm.ko wcd939x_slave_dlkm.ko"
# Recovery lifecycle policy: defer WLAN/network leaves until primary data is accessible.
# Installed active-slot modules are staged and loaded by the native loader.
# Never add audio here: Post_Decrypt inserts this list synchronously at the CE unlock
# (HyperOS PIN reboot, AERA_HANDOFF.md 64-66, 73-75). Audio loads from userspace via
# vendor/etc/aera/houji-audio.modules (pinctrl_lpi_dlkm last); this list is reference only.
HOUJI_AUDIO_POST_DECRYPT_MODULES := audpkt_ion_dlkm.ko audio_pkt_dlkm.ko q6_dlkm.ko pinctrl_lpi_dlkm.ko stub_dlkm.ko audio_prm_dlkm.ko wcd_core_dlkm.ko typec_analog_acc_dlkm.ko lpass_cdc_dlkm.ko swr_dlkm.ko wcd9xxx_dlkm.ko lpass_cdc_tx_macro_dlkm.ko fsa4480-i2c.ko mbhc_dlkm.ko wcd937x_dlkm.ko wcd9378_dlkm.ko wcd939x_dlkm.ko swr_ctrl_dlkm.ko lpass_cdc_rx_macro_dlkm.ko wsa883x_dlkm.ko wsa884x_dlkm.ko slimbus.ko btpower.ko bt_fm_slim.ko cs35l41_dlkm.ko swr_haptics_dlkm.ko hdmi_dlkm.ko machine_dlkm.ko
AERA_POST_DECRYPT_MODULES := "rfkill.ko cfg80211.ko gsim.ko rmnet_mem.ko usb_f_gsi.ko ipam.ko cnss_nl.ko qrtr-mhi.ko qca_cld3_kiwi_v2.ko"
AERA_LOAD_VENDOR_MODULES_EXCLUDE_GKI := true

# Wi-Fi
TARGET_RECOVERY_DEVICE_MODULES += libnl libssl
RECOVERY_LIBRARY_SOURCE_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/libnl.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/libssl.so

# Use the C++ runtime built with the recovery core.
TARGET_RECOVERY_DEVICE_MODULES += libc++
RECOVERY_LIBRARY_SOURCE_FILES += $(TARGET_OUT_SHARED_LIBRARIES)/libc++.so

# Framework dependencies of the bundled Adreno EGL and Mapper4 libraries
HOUJI_RECOVERY_GRAPHICS_LIBRARIES := \
    android.hardware.graphics.allocator@2.0 \
    android.hardware.graphics.allocator@3.0 \
    android.hardware.graphics.allocator@4.0 \
    android.hardware.graphics.allocator-V2-ndk \
    android.hardware.graphics.common-V4-ndk \
    android.hardware.graphics.common-V6-ndk \
    android.hardware.graphics.common@1.0 \
    android.hardware.graphics.common@1.1 \
    android.hardware.graphics.common@1.2 \
    android.hardware.graphics.mapper@2.0 \
    android.hardware.graphics.mapper@2.1 \
    android.hardware.graphics.mapper@3.0 \
    android.hardware.graphics.mapper@4.0 \
    libgralloctypes \
    libhardware \
    libjsoncpp \
    libnativewindow \
    libsync \
    libui

TARGET_RECOVERY_DEVICE_MODULES += $(HOUJI_RECOVERY_GRAPHICS_LIBRARIES)
RECOVERY_LIBRARY_SOURCE_FILES += \
    $(addprefix $(TARGET_OUT_SHARED_LIBRARIES)/,$(addsuffix .so,$(HOUJI_RECOVERY_GRAPHICS_LIBRARIES)))
