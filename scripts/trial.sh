#!/usr/bin/env bash
# Runs the real packaging script with only the long builds left out.
echo "bash $BASH_VERSION"; src="$1"; shift
sed '/^main "\$@"$/d' "$src" > scripts/trial-tmp.sh
cat >> scripts/trial-tmp.sh <<'S'
R=target/universal-apple-darwin/release
check_prerequisites() { :; }; build_frontend() { :; }; sign_cli_universal() { :; }; stage_cli() { :; }; stage_ffmpeg() { :; }; sign_sidecars() { :; }; sign_and_notarize() { :; }
build_cli_universal() { mkdir -p "$R"; cp /bin/ls "$R/gestura"; }
build_gui() { local a="$R/bundle/macos/Gestura.app/Contents"; mkdir -p "$a/MacOS" "$a/Resources/licenses"; cp /bin/ls "$a/MacOS/gestura-ffmpeg"; cp -R crates/gestura-gui/licenses/ffmpeg "$a/Resources/licenses/"; }
main "$@"
S
bash scripts/trial-tmp.sh "$@"
