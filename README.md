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

## Usage in platformio.ini

```ini
platform_packages =
    framework-arduinoespressif32-libs @ file://../framework-arduinoespressif32-libs
```

