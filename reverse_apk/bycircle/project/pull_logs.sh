#!/usr/bin/env sh
# Copies the app's daily BLE log files from the phone into ./logs/.
# Usage: ./pull_logs.sh
set -e
export MSYS_NO_PATHCONV=1
cd "$(dirname "$0")"
mkdir -p logs
adb pull /sdcard/Android/data/com.fnwinter.bycircle/files/logs/. logs/
ls -la logs
