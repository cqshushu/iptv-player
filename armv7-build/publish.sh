#!/bin/bash
set -e
cd "/d/AI/AIC/GitHub相关/iptv-player-fork"
cp "/d/AI/AIC/GitHub相关/iptv-analysis/build-armv7/IPTV-Player-1.5.5-armv7.apk" armv7-build/
cp "/d/AI/AIC/build32/launcher.c" armv7-build/
cp "/d/AI/AIC/GitHub相关/iptv-analysis/build-armv7/dex_patch.py" armv7-build/
cp "/d/AI/AIC/GitHub相关/iptv-analysis/build-armv7/rebuild_apk.py" armv7-build/
cp "/d/AI/AIC/GitHub相关/iptv-analysis/build-armv7/final_check.py" armv7-build/
cp "/d/AI/AIC/GitHub相关/iptv-analysis/build-armv7/pipeline.sh" armv7-build/
git checkout -b armv7-support 2>/dev/null || git checkout armv7-support
git add armv7-build
git -c user.name="striver8" -c user.email="striver8@users.noreply.github.com" commit -m "armv7 (32-bit) rebuild of v1.5.5: prebuilt swap + JNI launcher + dex package patch" || true
git push -u origin armv7-support 2>&1 | tail -3
gh release create "v1.5.5-armv7" "./armv7-build/IPTV-Player-1.5.5-armv7.apk" --repo striver8/iptv-player --title "IPTV Player 1.5.5 armv7 (32-bit) rebuild" --notes "Unofficial armeabi-v7a rebuild of IPTV-Player-1.5.5-mobile.apk (versionCode 23). Swapped lib/arm64-v8a to lib/armeabi-v7a using nodejs-mobile v18.20.4 armv7 libnode, mpv-android 2026-09-17 armv7 libs, ijkplayer 0.8.8 armv7a AAR trio. Rebuilt libnode_launcher.so with NDK r27c. Dex patch Ldev/jdtech/mpv/ to Lis/xyz/mpv/. Signed self-signed CN=IPTV armv7 rebuild. SHA-256: 8cd0ba8fce1f1b8d57096ccd16cda3a18cddff7c2933b20f7a711ce76d3cfb43"
echo PUBLISH_DONE
