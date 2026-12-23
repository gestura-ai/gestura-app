# See .cargo/config.toml. Build for a baseline CPU (x86-64 with AVX2, or the
# platform's default arm64), not for the build machine's exact model.
set(GGML_NATIVE OFF CACHE BOOL "Portable build" FORCE)
