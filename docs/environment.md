# Development environment

Target: ESP32-S3

## Pinned versions

- ESP-IDF: `v6.1.1`
- Python: `3.15` (managed by ESP-IDF Tools)
- VS Code: latest stable
- Espressif IDF extension: latest stable
- OrbStack: latest stable

## Setup on macOS

1. Install Homebrew packages:

   ```sh
   -   brew install cmake ninja dfu-util ccache
   brew install --cask visual-studio-code orbstack
   ```

2. Install ESP-IDF and its toolchain:

   ```sh
   mkdir -p ~/esp
   git clone --branch v6.1.1 --depth 1 --recursive https://github.com/espressif/esp-idf.git ~/esp/esp-idf
   cd ~/esp/esp-idf
   ./install.sh esp32s3
   ```

3. In VS Code, install the `espressif.esp-idf-extension` extension. Run **ESP-IDF: Configure ESP-IDF extension** and choose **Use existing setup**:
   - ESP-IDF directory: `~/esp/esp-idf`
   - Tools directory: `~/.espressif`
   -   - Python environment: `~/.espressif/python_env/idf6.1_py3.15_env`

4. Confirm toolchain:

   ```sh
   . ~/esp/esp-idf/export.sh
   idf.py --version
   idf.py set-target esp32s3
   ```

OrbStack is installed for optional Linux containers; the ESP-IDF macOS toolchain does not require it.
