#!/bin/bash
# Run after the release executable and bundle have passed the native checks.
set -euo pipefail

mode=${1:?Expected ad-hoc or developer-id}
tag=${2:-}
app=build/Meanwhile.app
plist=$app/Contents/Info.plist
executable=$app/Contents/MacOS/meanwhile
archive=Meanwhile-macOS-arm64.zip

[[ $(lipo -archs "$executable") == arm64 ]]
[[ -s $app/Contents/Resources/Meanwhile.icns ]]
if [[ -n "$tag" ]]; then
  [[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Expected vX.Y.Z" >&2; exit 1; }
  plutil -replace CFBundleShortVersionString -string "${tag#v}" "$plist"
  plutil -replace CFBundleVersion -string "${GITHUB_RUN_NUMBER:?Missing build number}" "$plist"
fi
plutil -lint "$plist"

case "$mode" in
  ad-hoc)
    codesign --force --sign - "$app"
    ;;
  developer-id)
    : "${IDENTITY:?Missing Developer ID Application identity}" "${PROFILE:?Missing notary profile}"
    codesign --force --options runtime --timestamp --sign "$IDENTITY" "$app"
    codesign --verify --strict --verbose=2 "$app"
    ditto -c -k --keepParent "$app" build/submission.zip
    xcrun notarytool submit build/submission.zip --keychain-profile "$PROFILE" \
      --wait --output-format plist > build/notary.plist
    [[ $(plutil -extract status raw build/notary.plist) == Accepted ]]
    xcrun stapler staple "$app"
    xcrun stapler validate "$app"
    spctl --assess --type execute --verbose=2 "$app"
    ;;
  *) echo "Unknown signing mode: $mode" >&2; exit 1 ;;
esac

codesign --verify --strict --verbose=2 "$app"
mkdir -p build/release
ditto -c -k --keepParent "$app" "build/release/$archive"
# Verify and run a fresh extraction, exactly as downloaded.
unpacked=$(mktemp -d)
trap 'rm -rf "$unpacked"' EXIT
ditto -x -k "build/release/$archive" "$unpacked"
copy=$unpacked/Meanwhile.app
codesign --verify --strict --verbose=2 "$copy"
if [[ -n "$tag" ]]; then
  [[ $(plutil -extract CFBundleShortVersionString raw "$copy/Contents/Info.plist") == "${tag#v}" ]]
fi
"$copy/Contents/MacOS/meanwhile" --simulate 1 > build/release-smoke.txt
cd build/release
shasum -a 256 "$archive" > "$archive.sha256"
shasum -a 256 -c "$archive.sha256"
