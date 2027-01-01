#!/usr/bin/env bash
# Builds dist/boox-library.apk and dist/boox-notes.apk with the plain Android SDK (no Gradle).
# One icon per package: launchers such as InkOS key names and launches by package.
# Needs: JDK 17+, SDK build-tools + a platform. Override with ANDROID_HOME, BUILD_TOOLS, PLATFORM, KEYSTORE, KS_PASS.
set -euo pipefail
cd "$(dirname "$0")"
SDK=${ANDROID_HOME:-$HOME/Android/Sdk}
BT=${BUILD_TOOLS:-$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)}
JAR=${PLATFORM:-$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)}/android.jar
KEYSTORE=${KEYSTORE:-$HOME/.android/debug.keystore}
KS_PASS=${KS_PASS:-android}
OUT=build; rm -rf "./$OUT"; mkdir -p "$OUT/cls" dist

javac -nowarn --release 17 -cp "$JAR" -d "$OUT/cls" src/boox/shortcuts/*.java
"$BT/d8" --min-api 26 --lib "$JAR" --output "$OUT" $(find "$OUT/cls" -name '*.class')
"$BT/aapt2" compile --dir res -o "$OUT/res.zip"
for name in library notes; do
  "$BT/aapt2" link -I "$JAR" --manifest "manifests/$name.xml" -o "$OUT/$name.apk" "$OUT/res.zip"
  (cd "$OUT" && zip -qj "$name.apk" classes.dex)
  "$BT/zipalign" -f 4 "$OUT/$name.apk" "$OUT/$name-aligned.apk"
  "$BT/apksigner" sign --ks "$KEYSTORE" --ks-pass "pass:$KS_PASS" --out "dist/boox-$name.apk" "$OUT/$name-aligned.apk"
  rm -f "dist/boox-$name.apk.idsig"
  "$BT/apksigner" verify "dist/boox-$name.apk"
  echo "built dist/boox-$name.apk"
done
