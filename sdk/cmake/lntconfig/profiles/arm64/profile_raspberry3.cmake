# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: 2026 Ahmed ARIF <arif.ing@outlook.com>
# Raspberry Pi 3 Model B, native ARM64 profile.
# Excludes Pi 4 / Pi 5-only packages and drivers.

set(LNTCONFIG_PROFILE_PACKAGES
    sdbus
    usbdwc2
    smsc95xx
    cyw43455sdio
    cyw43455
    rpiq
    rpilanpropertychange
    bcmgpio
    pi_miniuart
    bcm2836pwm
    rpiwav
    vcos_win32_kern
    vchiq_arm_kern
    vchiq)

if(MESA_GALLIUM_FROM_SOURCE)
    list(APPEND LNTCONFIG_PROFILE_PACKAGES mesa_gallium)
else()
    list(APPEND LNTCONFIG_PROFILE_PACKAGES rpi3vc4_mesa_icd_stage)
endif()
list(APPEND LNTCONFIG_PROFILE_PACKAGES rpi3vc4)

set(LNTCONFIG_PROFILE_CONFIGS
    "BOOTLOADER_SCREEN_LOG_ENTRY:BOOL=ON"
    "RPI_SUPPORT:BOOL=ON"
    "RPI3_SUPPORT:BOOL=ON"
    "RPI4_SUPPORT:BOOL=OFF"
    "RPI5_SUPPORT:BOOL=OFF"
    "NINTENDO_SWITCH_SUPPORT:BOOL=OFF"
    "APPLE_SILICON_SUPPORT:BOOL=OFF")
