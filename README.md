<p align="center">
  <img src="assets/logo.png" alt="" width="88">
</p>

<h1 align="center">RustTube for Windows</h1>

<p align="center">
  A personal fork of <a href="https://github.com/amitskr/RustTube">amitskr/RustTube</a> for experimenting with desktop playback and memory use.
</p>

<p align="center">
  <a href="https://github.com/jojomojo249/RustTube/tree/windows">Windows branch</a> ·
  <a href="https://github.com/amitskr/RustTube/releases/latest">Original downloads</a> ·
  <a href="https://github.com/amitskr/RustTube#readme">Upstream documentation</a>
</p>

## What’s different?

The [Windows branch](https://github.com/jojomojo249/RustTube/tree/windows) starts from RustTube 1.4.0. It keeps the original player and changes how updates reach a custom build.

- **In-app updates** only accept release assets from this fork.
- **Upstream changes** can be previewed on a separate branch before they reach the Windows build.

There’s no custom binary yet. To try the player, download the Windows x64 ZIP from the [original releases](https://github.com/amitskr/RustTube/releases/latest), extract it and open `rusttube.exe`.

## Checking for updates

From the `windows` branch in PowerShell 7, with the original repository configured as `upstream`, run

```powershell
./tools/Update-Fork.ps1
```

Add `-Prepare` to merge a newer stable release into a local test branch. Check playback, seeking and memory use before merging it back into `windows`.

## Credits

RustTube is the work of [amitskr and contributors](https://github.com/amitskr/RustTube/graphs/contributors). The original [MIT license](LICENSE) is preserved.
