#!/bin/sh
# Packages Nucleus into a standalone native macOS application bundle (Nucleus.app)
# with a Retina .icns app icon — opens a Metal GPU window directly with zero Terminal!
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
OUT_DIR=${1:-"$ROOT/dist"}
APP_BUNDLE="$OUT_DIR/Nucleus.app"

export PATH="$HOME/.blood/bin:$HOME/.local/blood:$PATH"

if [ ! -x "$ROOT/nucleus" ]; then
  echo "Building native Nucleus binary with Blood..."
  (cd "$ROOT" && blood build nucleus.main -o ./nucleus)
fi

if [ ! -x "$ROOT/nucleus-messenger" ]; then
  echo "Building isolated Room-2 Blind-Password Messenger binary with Blood..."
  (cd "$ROOT" && blood build nucleus_messenger.main -o ./nucleus-messenger)
fi

rm -rf "$APP_BUNDLE"
mkdir -p "$APP_BUNDLE/Contents/MacOS" "$APP_BUNDLE/Contents/Resources"

cp "$ROOT/nucleus" "$APP_BUNDLE/Contents/MacOS/Nucleus"
chmod +x "$APP_BUNDLE/Contents/MacOS/Nucleus"
if [ -x "$ROOT/nucleus-messenger" ]; then
  cp "$ROOT/nucleus-messenger" "$APP_BUNDLE/Contents/MacOS/nucleus-messenger"
  chmod +x "$APP_BUNDLE/Contents/MacOS/nucleus-messenger"
fi
[ -f "$ROOT/docs/assets/logo-dark.png" ] && cp "$ROOT/docs/assets/logo-dark.png" "$APP_BUNDLE/Contents/Resources/logo-dark.png"
[ -f "$ROOT/docs/assets/icon.png" ] && cp "$ROOT/docs/assets/icon.png" "$APP_BUNDLE/Contents/Resources/icon.png"

# Build Apple Retina AppIcon.icns from docs/assets/icon.png when sips & iconutil are present
if command -v sips >/dev/null 2>&1 && command -v iconutil >/dev/null 2>&1 && [ -f "$ROOT/docs/assets/icon.png" ]; then
  TMP_ICON=$(mktemp -d)
  ICONSET="$TMP_ICON/AppIcon.iconset"
  mkdir -p "$ICONSET"
  for sz in 16 32 128 256 512; do
    sips -z "$sz" "$sz" "$ROOT/docs/assets/icon.png" --out "$ICONSET/icon_${sz}x${sz}.png" >/dev/null
    sz2=$((sz * 2))
    sips -z "$sz2" "$sz2" "$ROOT/docs/assets/icon.png" --out "$ICONSET/icon_${sz}x${sz}@2x.png" >/dev/null
  done
  iconutil -c icns "$ICONSET" -o "$APP_BUNDLE/Contents/Resources/AppIcon.icns"
  rm -rf "$TMP_ICON"
fi

cat > "$APP_BUNDLE/Contents/Info.plist" << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key>
  <string>en</string>
  <key>CFBundleDisplayName</key>
  <string>Nucleus</string>
  <key>CFBundleExecutable</key>
  <string>Nucleus</string>
  <key>CFBundleIconFile</key>
  <string>AppIcon</string>
  <key>CFBundleIdentifier</key>
  <string>ai.nextscale.nucleus</string>
  <key>CFBundleInfoDictionaryVersion</key>
  <string>6.0</string>
  <key>CFBundleName</key>
  <string>Nucleus</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>0.3.0</string>
  <key>CFBundleVersion</key>
  <string>3</string>
  <key>LSMinimumSystemVersion</key>
  <string>15.0</string>
  <key>NSHighResolutionCapable</key>
  <true/>
</dict>
</plist>
PLIST

echo "Built native macOS app bundle: $APP_BUNDLE"
