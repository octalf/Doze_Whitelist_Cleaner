#!/system/bin/sh
MOUNT_MAP="/data/adb/doze_cleaner/mounted_xml.list"
if [ -f "$MOUNT_MAP" ]; then
  while IFS= read -r TARGET_XML; do
    [ -n "$TARGET_XML" ] && umount -l "$TARGET_XML" 2>/dev/null
  done < "$MOUNT_MAP"
fi
rm -rf /data/adb/doze_cleaner
