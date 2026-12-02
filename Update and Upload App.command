#!/bin/bash
# My Mosque Pro — one double-click: puts the latest app into the phone apps, builds both,
# uploads the iPhone app to App Store Connect, and puts the Android file in Documents for Google Play.
cd "$(dirname "$0")" || exit 1
export MMP_CHAIN=1
bash ./update-app.sh || { read -n 1 -s -r -p "Press any key to close this window."; exit 1; }
VER=$(grep -Eo 'versionName "[^"]*"' android/app/build.gradle | head -1 | cut -d'"' -f2)
if [ -f android/app/build/outputs/bundle/release/app-release.aab ]; then
  cp android/app/build/outputs/bundle/release/app-release.aab "$HOME/Documents/MyMosquePro-Android-$VER.aab"
  echo "Android file for Google Play: Documents/MyMosquePro-Android-$VER.aab"
fi
echo ""
echo "=== Now uploading the iPhone app ==="
bash ./upload-ios.sh
echo ""
read -n 1 -s -r -p "All done. Press any key to close this window."
