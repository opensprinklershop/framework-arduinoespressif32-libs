# Custom ESP32-C5 Arduino Libraries with PSRAM BSS Support

This package contains pre-compiled ESP-IDF libraries for ESP32-C5 with proper PSRAM support.

## Key Features

- `CONFIG_SPIRAM_ALLOW_BSS_SEG_EXTERNAL_MEMORY=y` - Enables EXT_RAM_BSS_ATTR
- `CONFIG_SPIRAM_ALLOW_NOINIT_SEG_EXTERNAL_MEMORY=y` - Enables NOINIT in PSRAM  
- `CONFIG_SPIRAM_USE_MALLOC=y` - malloc can use PSRAM
- `CONFIG_SPIRAM_TRY_ALLOCATE_WIFI_LWIP=y` - WiFi/LWIP use PSRAM
- `CONFIG_SPIRAM_MALLOC_RESERVE_INTERNAL=65536` - Reserve 64KB for DMA

## Build Source

Built from: https://github.com/pioarduino/esp32-arduino-lib-builder
With custom defconfig modifications in `configs/defconfig.esp32c5`

## Installation

### Option 1: Copy to PlatformIO packages (Recommended)

```bash
# Backup original libs
mv ~/.platformio/packages/framework-arduinoespressif32-libs/esp32c5 \
   ~/.platformio/packages/framework-arduinoespressif32-libs/esp32c5.original

# Copy custom libs
cp -r /path/to/framework-arduinoespressif32-libs/esp32c5 \
   ~/.platformio/packages/framework-arduinoespressif32-libs/
```

### Option 2: Use platform_packages in platformio.ini

```ini
platform_packages =
    framework-arduinoespressif32-libs @ file://../framework-arduinoespressif32-libs
```

**Note:** This method may have issues with PlatformIO's package management.

## Verification

After building, verify `esp_psram_init()` has real code (not just `ret`):

```bash
~/.platformio/packages/toolchain-riscv32-esp/bin/riscv32-esp-elf-nm \
    .pio/build/esp32-c5-matter/firmware.elf | grep _ext_ram
```

Should show:
```
42370xxx A _ext_ram_bss_end
42370000 A _ext_ram_bss_start
```


