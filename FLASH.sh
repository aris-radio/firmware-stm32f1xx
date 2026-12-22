#!/bin/bash
# ./FLASH.sh [swd|uart|usb|cube] [port] [baud rate]
#   swd   ST-Link with st-flash      uart  ROM bootloader with stm32flash (BOOT0 high, then reset)
#   usb   DFU with dfu-util          cube  STM32CubeProgrammer
case "$1" in help|-h|--help) sed -n '2,4p' "$0"; exit 0;; esac
cd "$(dirname "$0")" && make flash FLASH="${1:-swd}" USB="${2:-/dev/ttyUSB0}" RATE="${3:-115200}"
