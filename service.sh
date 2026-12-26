#!/system/bin/sh
MODDIR="${0%/*}"
EXT_DIR="/data/adb/doze_cleaner"

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 5
done

sleep 15

mkdir -p "$EXT_DIR"
touch "$EXT_DIR/.booted"

. "$MODDIR/core.sh"
run_clean "Auto-Boot"
