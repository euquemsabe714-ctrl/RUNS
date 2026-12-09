#!/usr/bin/env bash
# Gera o APK do RS Runner (WebView com o jogo dentro). Funciona no GitHub Actions
# (Android SDK) e em Linux com: aapt2, zipalign, apksigner, dalvik-exchange e JDK.
set -euo pipefail
cd "$(dirname "$0")"
OUT="${OUT:-../dist}"; mkdir -p "$OUT"
rm -rf build && mkdir -p build/assets build/classes build/dex
cp ../web/index.html build/assets/index.html

AJ=/usr/lib/android-sdk/platforms/android-23/android.jar
BT=""
if [ -n "${ANDROID_HOME:-}" ] && [ -d "$ANDROID_HOME/build-tools" ]; then
  BT="$ANDROID_HOME/build-tools/$(ls "$ANDROID_HOME/build-tools" | sort -V | tail -1)/"
  AJ="$(ls -d "$ANDROID_HOME"/platforms/android-*/android.jar | sort -V | tail -1)"
fi
tool() { if [ -x "${BT}$1" ]; then echo "${BT}$1"; else echo "$1"; fi; }

javac --release 8 -cp "$AJ" -d build/classes src/com/rsatelie/runner/MainActivity.java
if [ -x "${BT}d8" ]; then
  "${BT}d8" --release --lib "$AJ" --output build/dex $(find build/classes -name '*.class')
else
  dalvik-exchange --dex --output=build/dex/classes.dex build/classes
fi

"$(tool aapt2)" compile --dir res -o build/res.zip
"$(tool aapt2)" link -o build/app-unsigned.apk -I "$AJ" --manifest AndroidManifest.xml -R build/res.zip \
  --min-sdk-version 21 --target-sdk-version 33 \
  --version-code "${VERSION_CODE:-1}" --version-name "${VERSION_NAME:-1.0}" -A build/assets
(cd build/dex && zip -q -u ../app-unsigned.apk classes.dex)
"$(tool zipalign)" -f -p 4 build/app-unsigned.apk build/app-aligned.apk

if [ -z "${KS:-}" ]; then
  KS=build/temp.keystore; KS_PASS=temp12345; KS_ALIAS=temp
  keytool -genkeypair -keystore "$KS" -alias "$KS_ALIAS" -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KS_PASS" -keypass "$KS_PASS" -dname "CN=RS Atelie" >/dev/null 2>&1
fi
"$(tool apksigner)" sign --ks "$KS" --ks-key-alias "$KS_ALIAS" --ks-pass "pass:$KS_PASS" --key-pass "pass:$KS_PASS" \
  --out "$OUT/RS-Runner.apk" build/app-aligned.apk
echo "APK pronto: $OUT/RS-Runner.apk"
