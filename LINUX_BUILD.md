# Building Mega Man Star Force DX on Linux

The build toolkit for Mega Man Star Force DX was primarily written for Windows using `.bat` scripts and C# Mono executable console tools. However, the build can be securely and cleanly executed on a Linux host (e.g. Arch Linux) by adapting the build flow.

Below are the steps required to replicate the native Linux build process.

## 1. System Dependencies

Ensure you have the required native toolchains and emulators.
On Arch Linux:
```bash
sudo pacman -S base-devel cmake git wine python
```

## 2. Acquiring and Building Custom Tools

The build process requires custom tools properly linked inside the `_tools` directory.

### `armips`
An assembler for various architectures.
```bash
git clone https://github.com/Kingcom/armips.git
cd armips && mkdir build && cd build
cmake .. && make
cp armips ../../_tools/
```

### `ndstool`
A Nintendo DS ROM manipulation utility.
Install this from the AUR (`ndstool`), or compile from source, then link it:
```bash
ln -s /usr/bin/ndstool _tools/ndstool
```

### Compressors
The CUE-provided GBA/DS compressors (`lzss`, `blz`, etc.) are needed.
```bash
git clone https://github.com/PeterLemon/Nintendo_DS_Compressors.git
gcc compressors/blz.c -o _tools/blz_bin
gcc compressors/lzss.c -o _tools/lzss_bin
gcc compressors/huffman.c -o _tools/huffman_bin
# ... Repeat for lze, lzx, rle etc.
```

**Wrapper Scripts**:
The original Windows binaries were customized to perform in-place modification. For the open-source compressors, you will need a wrapper script saved as the tool name (e.g., `_tools/blz`) to intercept decompression outputs or encode properly to an output file.
```bash
#!/bin/bash
# Example logic for the CUE compressor wrapper (saved in _tools/ as 'blz', 'lzss', etc.)
if [ "$#" -eq 2 ]; then
    _tools/${0##*/}_bin "$1" "$2" "$2.tmp"
    if [ -f "$2.tmp" ]; then
        mv -f "$2.tmp" "$2"
    fi
else
    _tools/${0##*/}_bin "$@"
fi
```

## 3. Base ROM Selection

For the best results, ensure you have multiple versions of the US ROMs to feed the unpacker.
Crucially, **the script pulls specific shared `subscreen` models from the Dragon base version of the ROM**. You should place the ROM files inside a `_rom/` directory and ensure that `dragon-us.nds` exists to avoid mismatched missing file errors.

## 4. Bypassing Mono Crashes (Wine)

Some tools like `sfarctool.exe`, `PixelPet.exe`, and `TextPet.exe` were written in C# and rely heavily on native Windows console drivers. Running these directly under Linux `mono` may cause fatal system-IO crashes.

**Solution**: Execute these executables through `wine` instead of `mono`. Furthermore, intercept `wine`'s standard console input blocking by routing `/dev/null` to standard input:
```bash
exec < /dev/null
wine tools/sfarctool.exe [args]
wine tools/TextPet.exe [args]
```

## 5. Build Execution

After preparing `make.sh` and `gfx.sh` via a conversion of the `.bat` scripts (replacing `copy /Y` with `cp -f`, parsing the `_LZSS_FLAGS=-ewn`, etc.), initiate the build.

```bash
./make.sh
```

If successful, the final patched ROM will be waiting in `_rom/MegaManStarForceDX.nds`!
