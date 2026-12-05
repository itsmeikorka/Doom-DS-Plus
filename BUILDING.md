# Building Doom DS Plus

## Source base

Doom DS Plus 1.0.0 is a patch set for Crispy Doom 7.0.0 at commit:

```text
84fa41b790488b7e0e2e8a5f56c4c462fbaddada
```

The patches in `patches/` must be applied in stage-number order. Run:

```bash
./scripts/apply-patches.sh ./build/crispy-doom-ds-plus
```

The script obtains the exact upstream commit unless `CRISPY_DOOM_ARCHIVE` points to a local upstream tarball.

## Build environment

The release binary was cross-compiled for AArch64 in WSL2/Ubuntu 22.04 with:

- an AArch64 GCC toolchain targeting glibc 2.34 or older;
- SDL2 2.30.x built for AArch64 with KMSDRM support;
- SDL2_mixer built for AArch64;
- Autoconf, Automake, Make, Git and GNU patch.

The important configure options are:

```bash
./configure \
  --host=aarch64-linux-gnu \
  --disable-sdl2net \
  --without-libsamplerate \
  --without-libpng \
  --without-fluidsynth \
  --disable-bash-completion \
  --disable-doc \
  --disable-fonts \
  --disable-icons
```

Provide AArch64 SDL2 and SDL2_mixer include/library paths through `SDL_CFLAGS`, `SDL_LIBS`, `SDLMIXER_CFLAGS` and `SDLMIXER_LIBS`, then build the Doom target:

```bash
make -C textscreen -j"$(nproc)"
make -C pcsound -j"$(nproc)"
make -C opl -j"$(nproc)"
make -C src -j"$(nproc)" crispy-doom
```

The resulting binary is `src/crispy-doom`. The official 1.0.0 binary is an AArch64 ELF executable and requires no runtime libraries beyond SDL2, SDL2_mixer, libm and libc provided by BananaOS.

## Verification

Before distribution:

- verify the binary with `file` and `readelf -d`;
- verify that neither the install package nor source package contains a WAD;
- validate both ZIP files with `7z t`;
- test dual-screen output, sound, controls, save/load, sleep/resume and clean exit on physical RG DS Plus hardware.
