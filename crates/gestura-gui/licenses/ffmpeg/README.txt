FFmpeg in Gestura
=================

Gestura records the screen with FFmpeg (https://ffmpeg.org), which is
installed beside it as a separate program named gestura-ffmpeg.

FFmpeg is licensed under the GNU Lesser General Public License, version 2.1
or later. The full text is in COPYING.LGPLv2.1. FFmpeg is the work of the
FFmpeg developers, and Gestura AI LLC does not own it.

Version:  6.1.1, unmodified, built without the parts of FFmpeg that are under
          the GPL.
Source:   ffmpeg-6.1.1.tar.xz, beside the installers of each release at
          https://github.com/gestura-ai/gestura-app/releases
          It is the archive published at
          https://ffmpeg.org/releases/ffmpeg-6.1.1.tar.xz
Build:    scripts/build-ffmpeg.sh in https://github.com/gestura-ai/gestura-app
          holds every build option.

You can replace gestura-ffmpeg with your own build of FFmpeg, or set the
environment variable GESTURA_FFMPEG_PATH to the FFmpeg you want Gestura to use.

On Windows, gestura-ffmpeg.exe also contains parts of the mingw-w64 runtime.
Their notices are in MINGW-W64.txt.
