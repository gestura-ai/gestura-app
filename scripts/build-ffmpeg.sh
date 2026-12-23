#!/usr/bin/env bash
# Builds the FFmpeg that Gestura bundles for screen recording, from FFmpeg's own
# source, without its GPL parts and with nothing else linked in.
#
#   scripts/build-ffmpeg.sh <target triple> <output file>
#   scripts/build-ffmpeg.sh --source <directory>
#
# The second form copies the matching source archive into a directory. The LGPL
# asks for it beside the installers, so each release carries it.
#
# When the version changes, update crates/gestura-gui/licenses/ffmpeg/README.txt
# and release/release-definition.json with it.
#
# Linux needs nasm and the libxcb headers. macOS needs nasm for the Intel build.
# Windows is cross-built on Linux with mingw-w64.
set -euo pipefail

FFMPEG_VERSION=6.1.1
FFMPEG_SHA256=8684f4b00f94b85461884c3719382f1261f0d9eb3d59640a1f4ac0873616f968

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_archive="${root}/target/ffmpeg/ffmpeg-${FFMPEG_VERSION}.tar.xz"

check_source() {
  local sum
  if command -v sha256sum >/dev/null; then sum=$(sha256sum "$1"); else sum=$(shasum -a 256 "$1"); fi
  [ "${sum%% *}" = "$FFMPEG_SHA256" ] || { echo "$1 is not FFmpeg $FFMPEG_VERSION" >&2; exit 1; }
}

if [ ! -f "$source_archive" ]; then
  mkdir -p "$(dirname "$source_archive")"
  curl -fsSL --retry 5 --retry-all-errors -o "${source_archive}.part" \
    "https://ffmpeg.org/releases/ffmpeg-${FFMPEG_VERSION}.tar.xz"
  check_source "${source_archive}.part"
  mv "${source_archive}.part" "$source_archive"
fi
check_source "$source_archive"

if [ "$1" = --source ]; then
  cp "$source_archive" "$2/"
  exit 0
fi

triple=$1
mkdir -p "$(dirname "$2")"
output="$(cd "$(dirname "$2")" && pwd)/$(basename "$2")"

flags=(
  --disable-everything --disable-autodetect --disable-doc --disable-debug
  --disable-network --disable-ffplay --disable-ffprobe --enable-small
  --enable-protocol=file --enable-encoder=mpeg4 --enable-decoder=rawvideo,bmp
  --enable-muxer=mp4,mov,matroska,avi --enable-filter=crop,scale,format,null
)
case "$triple" in
  x86_64-unknown-linux-gnu)
    flags+=(--enable-indev=xcbgrab --enable-libxcb --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxcb-shape) ;;
  x86_64-pc-windows-msvc)
    flags+=(--enable-indev=gdigrab --arch=x86_64 --target-os=mingw32 --enable-w32threads
            --enable-cross-compile --cross-prefix=x86_64-w64-mingw32- --extra-ldflags=-static) ;;
  aarch64-apple-darwin | x86_64-apple-darwin)
    arch=${triple%%-*}; arch=${arch/aarch64/arm64}
    flags+=(--enable-indev=avfoundation --enable-avfoundation --enable-cross-compile --target-os=darwin
            --arch="$arch" --cc="clang -arch $arch" --extra-cflags=-mmacosx-version-min=10.15
            --extra-ldflags="-arch $arch -mmacosx-version-min=10.15") ;;
  *) echo "no FFmpeg build for $triple" >&2; exit 1 ;;
esac

work=$(mktemp -d)
mkdir "$work/src" "$work/build"
tar -xf "$source_archive" -C "$work/src" --strip-components=1
cd "$work/build"
"$work/src/configure" "${flags[@]}" | tee configure.log
grep -q '^License: LGPL version 2.1 or later$' configure.log || { echo "this build isn't LGPL" >&2; exit 1; }
make -j"$(getconf _NPROCESSORS_ONLN)"

if [ -f ffmpeg.exe ]; then cp ffmpeg.exe "$output"; else cp ffmpeg "$output"; fi
echo "Built FFmpeg $FFMPEG_VERSION for $triple: $output"
