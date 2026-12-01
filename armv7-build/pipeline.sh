#!/bin/bash
set -o pipefail
cd "/d/AI/AIC/GitHub相关/iptv-analysis"
BT="/d/AI/AIC/GitHub相关/iptv-analysis/toolchains/build-tools/android-14"
JAVABIN="/c/Program Files/Eclipse Adoptium/jdk-25.0.5.10002-hotspot/bin"

echo "===== ORIGINAL badging ====="
"$BT/aapt.exe" dump badging iptv.apk 2>/dev/null | grep -E "package:|sdkVersion|targetSdk|native-code|application-label:"

echo "===== [1/4] dex patch ====="
mkdir -p build-armv7/dex-patched
cp apk-unpacked/classes.dex apk-unpacked/classes2.dex build-armv7/dex-patched/
PYTHONIOENCODING=utf-8 python build-armv7/dex_patch.py

echo "===== [2/4] rebuild zip ====="
PYTHONIOENCODING=utf-8 python build-armv7/rebuild_apk.py

echo "===== [3/4] zipalign ====="
"$BT/zipalign.exe" -f 4 build-armv7/unsigned.apk build-armv7/aligned.apk && echo ALIGN_OK

echo "===== [4/4] keystore + sign + verify ====="
if [ ! -f build-armv7/armv7.keystore ]; then
  "$JAVABIN/keytool" -genkeypair -keystore build-armv7/armv7.keystore -alias armv7 -keyalg RSA -keysize 2048 -validity 10000 -storepass iptv2026 -keypass iptv2026 -dname "CN=IPTV armv7 rebuild, O=local" 2>&1 | tail -1
fi
"$JAVABIN/java" -jar "$BT/lib/apksigner.jar" sign --ks build-armv7/armv7.keystore --ks-pass pass:iptv2026 --key-pass pass:iptv2026 --out build-armv7/IPTV-Player-1.5.5-armv7.apk build-armv7/aligned.apk && echo SIGN_OK
"$JAVABIN/java" -jar "$BT/lib/apksigner.jar" verify --print-certs build-armv7/IPTV-Player-1.5.5-armv7.apk 2>&1 | head -8

echo "===== FINAL badging ====="
"$BT/aapt.exe" dump badging build-armv7/IPTV-Player-1.5.5-armv7.apk 2>/dev/null | grep -E "package:|sdkVersion|targetSdk|native-code|application-label:"
PYTHONIOENCODING=utf-8 python build-armv7/final_check.py
