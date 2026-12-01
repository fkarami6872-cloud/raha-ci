#!/usr/bin/env bash
# Runs inside the emulator job: install the debug APK and capture each sample scene.
set -u
mkdir -p shots
adb install -r -g app/build/outputs/apk/bazaar/debug/app-bazaar-debug.apk
adb shell settings put system time_12_24 24 || true
cap() { sleep "$2"; adb exec-out screencap -p > "shots/$1.png"; ls -l "shots/$1.png"; }
run() { adb shell am force-stop com.raha.word; adb shell am start -W -n com.raha.word/.MainActivity --es shot "$1" >/dev/null; }
run intro;   cap 01-intro 6
run home;    cap 02-home 6
adb shell input swipe 540 1800 540 700 400; cap 03-home-pages 3
run range;   cap 04-range 5
run result;  cap 05-result 6
run editor;  cap 06-editor 7
adb shell input swipe 540 1800 540 700 400; cap 07-editor-table 3
adb logcat -d -s AndroidRuntime:E > shots/crash.txt || true
true
