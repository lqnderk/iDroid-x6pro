#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later

# Builds the guest audio driver (guest/audio: a CoreAudio server plug-in, arm64e, iOS SDK)
# into build/guest-audio/iDroidAudio.driver, the bundle as it goes into the root's
# /Library/Audio/Plug-Ins/HAL (scripts/install-audio.sh puts it there).
set -e
cd "$(dirname "$0")/.."
O=build/guest-audio/iDroidAudio.driver
rm -rf "$O" && mkdir -p "$O"
EXTRA_INC=()
IOS_SDK="$(xcrun --sdk iphoneos --show-sdk-path)"
if [ ! -f "$IOS_SDK/System/Library/Frameworks/CoreAudio.framework/Headers/AudioServerPlugIn.h" ]; then
  MAC_CA="$(xcrun --sdk macosx --show-sdk-path)/System/Library/Frameworks/CoreAudio.framework/Headers"
  mkdir -p build/guest-audio/inc
  ln -sfn "$MAC_CA" build/guest-audio/inc/CoreAudio
  EXTRA_INC=(-isystem build/guest-audio/inc)
fi
xcrun -sdk iphoneos clang -arch arm64e -miphoneos-version-min="${IOS_MIN:-27.0}" -O1 -g -Wall -Wno-unused-parameter -bundle \
  "${EXTRA_INC[@]}" -framework CoreFoundation -framework CoreAudio -lobjc guest/audio/idroid_audio.c -o "$O/iDroidAudio"
rm -rf "$O/iDroidAudio.dSYM"
# dyld loads nothing unsigned; any signature does (ad hoc, in the binary).
codesign -f -s - "$O/iDroidAudio" 2>/dev/null
cp guest/audio/Info.plist "$O/Info.plist"
ls -l "$O"
