**AI-assisted macOS port.** This is a vibe-coded port of
[Foifur/libsm64-blender](https://github.com/Foifur/libsm64-blender) to macOS,
written with Claude (Anthropic) and reviewed and tested by me. It adds a
`libsm64.dylib` loader, an SDL2 audio backend, bundled macOS libraries, and
build scripts.

**Tested:** latest macOS, latest Blender, Apple Silicon. Works.
**Not tested:** Windows, Linux, Intel Macs. The bundled `libsm64.dylib` is
Apple Silicon only (run `build-libsm64-macos.sh` for a universal build).

**Windows code:** the `winmm` audio code and `sm64.dll` loading are the same,
but a few shared edits also touch the Windows path: a corrected SDL
background-events hint name, `SDL_QuitSubSystem` instead of `SDL_Quit`, a
clearer missing-library error, and a guard in `stop_audio_stream()`.

# libsm64-blender - Blender client for LibSM64

This add-on integrates [libsm64](https://github.com/libsm64/libsm64) into Blender.

If you find a way to crash it, please post an issue or otherwise let me know!

![Example map](https://github.com/libsm64/libsm64-blender/raw/master/docs/example.gif)
###### Example map by [Agent-11](https://github.com/agent-11)

### Installation

Windows and macOS are supported (macOS port: SDL2 audio backend, `libsm64.dylib` loading, bundled universal `libSDL2.dylib`).

**macOS:** the zip in this folder already contains an Apple Silicon `lib/libsm64.dylib` cross-compiled from upstream libsm64. If you would rather build it yourself (universal arm64 + x86_64), install the Xcode command line tools and run `./build-libsm64-macos.sh`, then `./build-zip.sh`. If Blender refuses to load a library with a code-signature error, run `codesign --force --sign - lib/*.dylib` and `xattr -dr com.apple.quarantine lib`.

Download the latest release zip [from here](https://github.com/dnfanjos/libsm64-blender-macos/releases/tag/1.0-macOS). In Blender, go to Edit -> Preferences -> Add-Ons and click the "Install" button to install the plugin from the zip file. Find the libsm64-blender addon in the addon list and enable it. If it does not show up, go to Edit -> Preferences -> Save&Load and make sure 'Auto Run Python Scripts' is enabled.

### Usage
You can use a XInput controller or a keyboard to control Mario. With the add-on enabled there should be a LibSM64 tab in the properties sidebar. Browse to an unmodified SM64 US z64 ROM, and then click the "Insert Mario" button to insert a controllable Mario at the 3D cursor location. To stop the simulation just delete the "LibSM64 Mario" object from the scene.

*Note:* The SM64 US ROM must be the one with the SHA1 checksum of `9bef1128717f958171a4afac3ed78ee2bb4e86ce`.

### Current Features
- Insert playable Mario into Blender scene
- Live edit updates to Mario's mesh

### Near-term Features
- Toggles to give wing/metal/vanish cap

### Far-term Features
- Moving platform support
