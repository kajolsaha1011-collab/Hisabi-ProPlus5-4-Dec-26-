#!/usr/bin/env bash
# ফিঙ্গারপ্রিন্ট (অ্যাপ লক) চালানোর জন্য প্রয়োজনীয় অনুমতি Android প্রজেক্টে নিশ্চিত করে।
# android.yml ও release-aab.yml দুটোই এটি চালায় (cap add android-এর পর)।
set -euo pipefail
MANIFEST="android/app/src/main/AndroidManifest.xml"
test -f "$MANIFEST" || { echo "AndroidManifest.xml পাওয়া যায়নি"; exit 1; }

if ! grep -q "android.permission.USE_BIOMETRIC" "$MANIFEST"; then
  sed -i 's#<application#<uses-permission android:name="android.permission.USE_BIOMETRIC" />\n    <application#' "$MANIFEST"
fi
grep -q "android.permission.USE_BIOMETRIC" "$MANIFEST" || { echo "USE_BIOMETRIC বসানো যায়নি"; exit 1; }
echo "---- AndroidManifest.xml ----"
cat "$MANIFEST"
