#!/bin/zsh
# Builds a universal (Apple Silicon + Intel) "XAMPP Control Panel.app" and a DMG installer into ./build
set -e
cd "$(dirname "$0")"
VERSION=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" Resources/Info.plist)
APP="build/XAMPP Control Panel.app"
rm -rf build && mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
for arch in arm64 x86_64; do
  swiftc -O -target $arch-apple-macos13.0 -o build/XAMPPControlPanel-$arch Sources/XAMPPControlPanel.swift
done
lipo -create -output "$APP/Contents/MacOS/XAMPPControlPanel" build/XAMPPControlPanel-arm64 build/XAMPPControlPanel-x86_64
rm build/XAMPPControlPanel-*
cp Resources/Info.plist "$APP/Contents/"
cp Resources/AppIcon.icns "$APP/Contents/Resources/"
codesign --force --deep -s - "$APP"

# DMG installer: drag the app onto the Applications shortcut
STAGE=build/dmg; mkdir -p "$STAGE"
cp -R "$APP" "$STAGE/"
ln -s /Applications "$STAGE/Applications"
hdiutil create -quiet -volname "XAMPP Control Panel" -srcfolder "$STAGE" -fs HFS+ -format UDZO -ov "build/XAMPP-Control-Panel-$VERSION.dmg"
rm -rf "$STAGE"
echo "Built: $APP"
echo "Installer: build/XAMPP-Control-Panel-$VERSION.dmg"
