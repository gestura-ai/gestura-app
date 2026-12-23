# Bundled external binaries (Gestura CLI + ffmpeg)

This directory is the **build-time staging location** for binaries that are
bundled into the Gestura installer via Tauri's `externalBin` mechanism.

Currently two sidecars are bundled:

| Sidecar | Purpose |
|---------|---------|
| `gestura` | Gestura CLI (full agent access from a terminal) |
| `gestura-ffmpeg` | Screen-recorder backend (screen_record tool works out of the box) |

Both are declared in `crates/gestura-gui/tauri.conf.json`:

```json
"externalBin": [
  "binaries/gestura",
  "binaries/gestura-ffmpeg"
]
```

On Linux, the DEB/RPM packages install them in `/usr/bin`, so the CLI is on PATH.

## Naming convention (required by Tauri)

Tauri appends the target triple to the `externalBin` base name, so the staged
file must be named `<base>-<triple>[.exe]`.

### Gestura CLI

| Platform | Expected filename |
|----------|------------------|
| macOS universal | `gestura-universal-apple-darwin` |
| Linux x86\_64   | `gestura-x86_64-unknown-linux-gnu` |
| Windows x86\_64 | `gestura-x86_64-pc-windows-msvc.exe` |

### ffmpeg sidecar

| Platform | Expected filename |
|----------|------------------|
| macOS universal | `gestura-ffmpeg-universal-apple-darwin` |
| Linux x86\_64   | `gestura-ffmpeg-x86_64-unknown-linux-gnu` |
| Windows x86\_64 | `gestura-ffmpeg-x86_64-pc-windows-msvc.exe` |

Tauri drops the target triple when it installs a sidecar, so at runtime
`gestura-core-tools` looks for `gestura-ffmpeg[.exe]` next to the running executable.
If none is found it falls back to the system `ffmpeg` on `PATH`.
You can also override via the `GESTURA_FFMPEG_PATH` environment variable.

For shell-launch resume flows, the GUI now also prefers a matching Gestura CLI
next to the running app (or in the local `target/{debug,release}` tree during
development) before falling back to a globally installed `gestura` on `PATH`.
Set `GESTURA_CLI_PATH` to force a specific CLI binary when needed.

## How this directory is populated

`scripts/package-mac.sh` and `scripts/package-linux.sh` build both sidecars.
`scripts/package-windows.sh` builds the CLI and expects the ffmpeg sidecar to be
here already, because it is cross-built on Linux (WSL works):

```bash
scripts/build-ffmpeg.sh x86_64-pc-windows-msvc \
  crates/gestura-gui/binaries/gestura-ffmpeg-x86_64-pc-windows-msvc.exe
```

`scripts/build-ffmpeg.sh` builds FFmpeg from its own source without the GPL
parts, and stops if the result isn't under the LGPL. Its notice and license text
are in `crates/gestura-gui/licenses/ffmpeg` and ship in every installer. The
matching source archive ships beside the installers of each release.

Set `GESTURA_FFMPEG_SKIP_BUILD=1` to keep binaries that are already staged.

For the Gestura CLI sidecar:

1. Build the CLI (`cargo build --release -p gestura-cli ...`).
2. Copy into this folder under the expected name.
3. Ensure Linux/macOS binaries are executable (`chmod +x`).

Do **not** commit compiled binaries to git; only commit documentation and
ignore rules.
