#!/bin/bash
# Install custom ESP32-C5 libs with PSRAM BSS support to PlatformIO

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PIO_LIBS_DIR="$HOME/.platformio/packages/framework-arduinoespressif32-libs"

if [ ! -d "$PIO_LIBS_DIR" ]; then
    echo "ERROR: PlatformIO libs not found at $PIO_LIBS_DIR"
    echo "Please install the platform first: pio pkg install -g -p espressif32"
    exit 1
fi

# Backup original
if [ -d "$PIO_LIBS_DIR/esp32c5" ] && [ ! -d "$PIO_LIBS_DIR/esp32c5.original" ]; then
    echo "Creating backup: $PIO_LIBS_DIR/esp32c5.original"
    mv "$PIO_LIBS_DIR/esp32c5" "$PIO_LIBS_DIR/esp32c5.original"
fi

# Copy custom libs
echo "Installing custom ESP32-C5 libs..."
rm -rf "$PIO_LIBS_DIR/esp32c5"
cp -r "$SCRIPT_DIR/esp32c5" "$PIO_LIBS_DIR/"

echo ""
echo "ESP32-C5 libs installed with PSRAM BSS support!"
echo ""
echo "Key features enabled:"
echo "  - CONFIG_SPIRAM_ALLOW_BSS_SEG_EXTERNAL_MEMORY=y"
echo "  - CONFIG_SPIRAM_ALLOW_NOINIT_SEG_EXTERNAL_MEMORY=y"
echo ""
echo "To restore original: mv $PIO_LIBS_DIR/esp32c5.original $PIO_LIBS_DIR/esp32c5"
