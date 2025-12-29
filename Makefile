# ==============================================================================
#  STM32F4 Discovery Makefile (Updated with SPI/I2C/DMA)
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. CONFIGURATION: PATHS
#    IMPORTANT: Change this path to match where you cloned the STM32CubeF4 repo!
# ------------------------------------------------------------------------------
STM32_REPO_PATH = .

# ------------------------------------------------------------------------------
# 2. CONFIGURATION: TOOLS
# ------------------------------------------------------------------------------
CC = arm-none-eabi-gcc
SZ = arm-none-eabi-size
CP = arm-none-eabi-objcopy

# ------------------------------------------------------------------------------
# 3. SOURCE FILES
# ------------------------------------------------------------------------------
# Local Project Files (Your Code)
SOURCES  = main.c
SOURCES += stm32f4xx_it.c
SOURCES += system_stm32f4xx.c
SOURCES += startup_stm32f407vgtx.s

# HAL Driver Sources (The "Engine")
HAL_DIR = $(STM32_REPO_PATH)/Drivers/STM32F4xx_HAL_Driver/Src
SOURCES += $(HAL_DIR)/stm32f4xx_hal.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_cortex.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_rcc.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_gpio.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_exti.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_pwr_ex.c

# --- NEW: Drivers required by the Discovery Board (BSP) ---
SOURCES += $(HAL_DIR)/stm32f4xx_hal_dma.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_spi.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_i2c.c
SOURCES += $(HAL_DIR)/stm32f4xx_hal_i2c_ex.c

# BSP Sources (Board Support Package - for LED3, LED4, etc.)
BSP_DIR = $(STM32_REPO_PATH)/Drivers/BSP/STM32F4-Discovery
SOURCES += $(BSP_DIR)/stm32f4_discovery.c

# ------------------------------------------------------------------------------
# 4. COMPILER FLAGS & INCLUDES
# ------------------------------------------------------------------------------
# Include Paths
INCLUDES  = -I.
INCLUDES += -I$(STM32_REPO_PATH)/Drivers/CMSIS/Device/ST/STM32F4xx/Include
INCLUDES += -I$(STM32_REPO_PATH)/Drivers/CMSIS/Include
INCLUDES += -I$(STM32_REPO_PATH)/Drivers/STM32F4xx_HAL_Driver/Inc
INCLUDES += -I$(STM32_REPO_PATH)/Drivers/BSP/STM32F4-Discovery

# Compiler Flags
CFLAGS  = -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard
CFLAGS += -DSTM32F407xx -DUSE_HAL_DRIVER
CFLAGS += $(INCLUDES)
CFLAGS += -g -Wall -O0

# Linker Flags
LDSCRIPT = STM32F407VGTX_FLASH.ld
LDFLAGS = -mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard -T$(LDSCRIPT) --specs=nosys.specs

# ------------------------------------------------------------------------------
# 5. BUILD TARGETS
# ------------------------------------------------------------------------------
TARGET = firmware.elf

all: $(TARGET)

$(TARGET): $(SOURCES)
	@echo "------------------------------------------------------------"
	@echo "Compiling and Linking..."
	$(CC) $(CFLAGS) $(LDFLAGS) $(SOURCES) -o $@
	@echo "------------------------------------------------------------"
	@echo "Build SUCCESS! Output file: $(TARGET)"
	@echo "------------------------------------------------------------"
	$(SZ) $@

clean:
	rm -f $(TARGET) compile_commands.json
