# ARISR firmware for the STM32F103 prototype board (Blue Pill + SX1276 module)
VERSION     = $(shell cat .version)
PROJECT     = arisr-stm32f103-$(VERSION)
CPU         = cortex-m3
MCU         = stm32f103xb
FAMILY      = stm32f1xx
LDSCRIPT    = cmsis/linker/arisr_f103.ld
HAL_MODULES = hal hal_cortex hal_rcc hal_rcc_ex hal_gpio hal_flash hal_flash_ex
DEFS        = -DARISR_MAX_MSG=1024           # 20 KB of RAM
CORE       ?= $(firstword $(wildcard ../firmware-core lib/firmware-core) lib/firmware-core)
PROTO      ?= $(firstword $(wildcard ../lib-protoarisr-c lib/lib-protoarisr-c) lib/lib-protoarisr-c)

all:
-include $(CORE)/port/stm32/stm32.mk
ifeq ($(wildcard $(CORE)/port/stm32/stm32.mk),)
all:
	@echo "Missing libraries: run ./lib/configure.sh"; exit 1
endif
