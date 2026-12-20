#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
BUILD="$ROOT/build"
SDK="${ANDROID_SDK_ROOT:-/usr/lib/android-sdk}"
BT="$SDK/build-tools/29.0.3"
ANDROID="$SDK/platforms/android-23/android.jar"

rm -rf "$BUILD"
mkdir -p "$BUILD/gen/com/attheend1008/ytmp3" "$BUILD/dex"

"$BT/aapt" package -f \
  -M "$ROOT/AndroidManifest.xml" \
  -I "$ANDROID" \
  -F "$BUILD/YtMp3-unsigned.apk"

smali assemble -o "$BUILD/classes.dex" "$ROOT/smali"

cd "$BUILD"
mkdir -p dexed
cp YtMp3-unsigned.apk YtMp3.apk
zip -q YtMp3.apk classes.dex

"$BT/zipalign" -f 4 YtMp3.apk YtMp3-aligned.apk

KEY="$BUILD/ytmp3-release.keystore"
if [ ! -f "$KEY" ]; then
  keytool -genkeypair -v \
    -keystore "$KEY" \
    -storepass android -keypass android \
    -alias ytmp3 \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=YT MP3, OU=Android, O=attheend1008, L=Unknown, S=Unknown, C=US"
fi

"$BT/apksigner" sign --ks "$KEY" --ks-key-alias ytmp3 \
  --ks-pass pass:android --key-pass pass:android \
  --out "$ROOT/YtMp3.apk" YtMp3-aligned.apk

echo "Built: $ROOT/YtMp3.apk"
