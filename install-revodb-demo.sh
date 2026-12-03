#!/usr/bin/env bash
set -euo pipefail

readonly release=v0.1.0-demo.2
readonly license_version=0.2
readonly archive_name=revodb-demo-linux-amd64.tar.gz
readonly agreement=./EVALUATION-LICENSE.md

fail() {
    printf 'RevoDB Demo: %s\n' "$1" >&2
    exit 1
}

asset_dir=$(cd -- "$(dirname -- "$0")" && pwd)
archive="$asset_dir/$archive_name"
target=.rapidoris
acceptance=
show_license=false

for arg in "$@"; do
    case "$arg" in
        --accept-license=*) acceptance=${arg#*=} ;;
        --show-license) show_license=true ;;
        --target=*) target=${arg#*=} ;;
        -h|--help)
            printf 'Usage: bash install-revodb-demo.sh [--show-license] [--accept-license=%s] [--target=DIR]\n' "$license_version"
            exit 0 ;;
        *) fail "Unknown option: $arg" ;;
    esac
done

[[ -f "$archive" && -f "$asset_dir/SHA256SUMS" ]] || fail 'Place the release archive and SHA256SUMS next to the installer.'
expected=$(awk -v name="$archive_name" '$2 == name {print $1}' "$asset_dir/SHA256SUMS")
[[ "$expected" =~ ^[0-9a-f]{64}$ ]] || fail 'Invalid or missing archive checksum.'
actual=$(sha256sum < "$archive")
[[ "${actual%% *}" == "$expected" ]] || fail 'Archive checksum mismatch.'

license_text=$(tar -xOzf "$archive" -- "$agreement")
[[ "$license_text" == *"**Version $license_version ·"* ]] || fail 'The archive contains a different agreement version.'
if "$show_license"; then
    printf '%s\n' "$license_text"
    exit 0
fi

if [[ -z "$acceptance" ]]; then
    [[ -t 0 ]] || fail "Review the agreement with --show-license, then pass --accept-license=$license_version."
    printf '%s\n\n' "$license_text" >&2
    printf 'Type "I accept" to accept version %s and install, or press Enter to decline: ' "$license_version" >&2
    IFS= read -r answer || fail 'Installation cancelled.'
    [[ "$answer" == 'I accept' ]] || fail 'Agreement declined. Installation cancelled.'
else
    [[ "$acceptance" == "$license_version" ]] || fail "This release requires explicit acceptance of agreement version $license_version."
fi

[[ -n "$target" ]] || fail 'Specify a non-empty installation path.'
target=$(realpath -ms -- "$target")
[[ "$target" != / ]] || fail 'Choose a destination other than the filesystem root.'

state_dir="${XDG_STATE_HOME:-$HOME/.local/state}/revodb-demo/$release"
receipt="$state_dir/acceptance.json"
(umask 077; mkdir -p -- "$state_dir")
exec 9>"$state_dir/install.lock"
flock -x 9

if [[ ! -f "$receipt" ]]; then
    acceptance_time=$(date -u +%Y-%m-%dT%H:%M:%SZ)
    receipt_tmp=$(mktemp -- "$state_dir/acceptance.XXXXXXXX")
    printf '{\n  "release": "%s",\n  "agreement_version": "%s",\n  "accepted_at_utc": "%s",\n  "archive_sha256": "%s"\n}\n' \
        "$release" "$license_version" "$acceptance_time" "$expected" > "$receipt_tmp"
    mv -T -- "$receipt_tmp" "$receipt"
fi

[[ ! -L "$target" ]] || fail 'The installation destination is a symbolic link.'
if [[ -e "$target" ]]; then
    [[ -d "$target" && -z "$(ls -A -- "$target")" ]] || fail 'The installation destination must be an empty directory.'
fi
mkdir -p -- "$(dirname -- "$target")"
stage=$(mktemp -d -- "$(dirname -- "$target")/.revodb-install.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
tar -xzf "$archive" -C "$stage" --no-same-owner
mv -T -- "$stage" "$target"
printf 'RevoDB Demo %s installed in %s\nLocal acceptance record: %s\n' "$release" "$target" "$receipt"
