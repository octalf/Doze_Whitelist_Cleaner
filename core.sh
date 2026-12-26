#!/system/bin/sh
MODDIR="${0%/*}"
EXT_DIR="/data/adb/doze_cleaner"
WHITELIST_FILE="$EXT_DIR/whitelist.txt"
OVERRIDE_DIR="$EXT_DIR/xml_override"
MOUNT_MAP="$EXT_DIR/mounted_xml.list"
BLOCKED_LIST="$EXT_DIR/blocked_packages.list"
LOGFILE="$EXT_DIR/cleaner.log"

mkdir -p "$EXT_DIR" "$OVERRIDE_DIR"
[ ! -f "$WHITELIST_FILE" ] && [ -f "$MODDIR/whitelist.txt" ] && cp "$MODDIR/whitelist.txt" "$WHITELIST_FILE"

get_safe_pattern() {
  grep -v '^[[:space:]]*#' "$WHITELIST_FILE" 2>/dev/null | sed '/^[[:space:]]*$/d' | tr -d '\r' | tr '\n' '|' | sed 's/|$//'
}

bind_sysconfig_xml() {
  SAFE_PATTERN=$(get_safe_pattern)
  PARTITIONS="/system /vendor /product /system_ext /odm /my_product /oem"
  SUBDIRS="etc/sysconfig etc/permissions"

  if [ -f "$MOUNT_MAP" ]; then
    while IFS= read -r TARGET_XML; do
      [ -n "$TARGET_XML" ] && umount -l "$TARGET_XML" 2>/dev/null
    done < "$MOUNT_MAP"
  fi
  rm -rf "$OVERRIDE_DIR"/*
  : > "$MOUNT_MAP"
  : > "$BLOCKED_LIST.tmp"

  XML_COUNT=0
  for PART in $PARTITIONS; do
    [ ! -d "$PART" ] && continue
    for SUB in $SUBDIRS; do
      TARGET_DIR="$PART/$SUB"
      [ ! -d "$TARGET_DIR" ] && continue
      for XML_FILE in "$TARGET_DIR"/*.xml; do
        [ ! -f "$XML_FILE" ] && continue
        if grep -Eq 'allow-in-power-save|allow-in-data-usage-save' "$XML_FILE"; then
          MOD_XML="$OVERRIDE_DIR$XML_FILE"
          mkdir -p "$(dirname "$MOD_XML")"

          grep -E 'allow-in-power-save|allow-in-data-usage-save' "$XML_FILE" | sed -n 's/.*package="\([^"]*\)".*/\1/p' | while read -r XML_PKG; do
            [ -z "$XML_PKG" ] && continue
            if [ -z "$SAFE_PATTERN" ] || ! echo "$XML_PKG" | grep -Eq "^($SAFE_PATTERN)$"; then
              echo "$XML_PKG" >> "$BLOCKED_LIST.tmp"
            fi
          done

          if [ -n "$SAFE_PATTERN" ]; then
            awk -v pat="$SAFE_PATTERN" '
              /allow-in-power-save|allow-in-data-usage-save/ {
                if ($0 ~ "package=\"(" pat ")\"") { print; next }
                else { next }
              }
              { print }
            ' "$XML_FILE" > "$MOD_XML"
          else
            grep -Ev 'allow-in-power-save|allow-in-data-usage-save' "$XML_FILE" > "$MOD_XML"
          fi

          chmod --reference="$XML_FILE" "$MOD_XML" 2>/dev/null || chmod 0644 "$MOD_XML"
          chown --reference="$XML_FILE" "$MOD_XML" 2>/dev/null || chown 0:0 "$MOD_XML"
          chcon --reference="$XML_FILE" "$MOD_XML" 2>/dev/null

          if mount --bind "$MOD_XML" "$XML_FILE" 2>/dev/null; then
            echo "$XML_FILE" >> "$MOUNT_MAP"
            XML_COUNT=$((XML_COUNT + 1))
          fi
        fi
      done
    done
  done
  echo "$XML_COUNT"
}

run_clean() {
  MODE="$1"
  echo "==========================================" > "$LOGFILE"
  echo "Waktu Eksekusi : $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOGFILE"
  echo "Mode           : $MODE" >> "$LOGFILE"
  MOUNTED_TOTAL=$(wc -l < "$MOUNT_MAP" 2>/dev/null || echo 0)
  echo "XML Di-Bind    : $MOUNTED_TOTAL berkas partisi" >> "$LOGFILE"
  echo "==========================================" >> "$LOGFILE"

  SAFE_PATTERN=$(get_safe_pattern)
  CURRENT_LIST=$(dumpsys deviceidle whitelist | cut -d',' -f2 | sort -u)
  REMOVED_COUNT=0
  SKIPPED_COUNT=0

  for PKG in $CURRENT_LIST; do
    PKG=$(echo "$PKG" | tr -d '[:space:]')
    [ -z "$PKG" ] && continue
    if [ -n "$SAFE_PATTERN" ] && echo "$PKG" | grep -Eq "^($SAFE_PATTERN)$"; then
      echo "[SKIP]    $PKG" >> "$LOGFILE"
      SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
    else
      dumpsys deviceidle whitelist -"$PKG" >/dev/null 2>&1
      cmd deviceidle sys-whitelist -"$PKG" >/dev/null 2>&1
      echo "[REMOVED] $PKG" >> "$LOGFILE"
      echo "$PKG" >> "$BLOCKED_LIST.tmp"
      REMOVED_COUNT=$((REMOVED_COUNT + 1))
    fi
  done

  if [ -f "$BLOCKED_LIST.tmp" ]; then
    sort -u "$BLOCKED_LIST.tmp" > "$BLOCKED_LIST"
    rm -f "$BLOCKED_LIST.tmp"
  fi
  BLOCKED_TOTAL=$(wc -l < "$BLOCKED_LIST" 2>/dev/null || echo 0)

  echo "------------------------------------------" >> "$LOGFILE"
  echo "Total Terblokir : $BLOCKED_TOTAL paket (XML + Runtime)" >> "$LOGFILE"
  echo "Total Dilindungi: $SKIPPED_COUNT paket" >> "$LOGFILE"

  if [ -f "$MODDIR/module.prop" ]; then
    NOW=$(date "+%H:%M"); if [ -f "$EXT_DIR/.booted" ]; then STAT_PREFIX="✅ Aktif"; else STAT_PREFIX="⚠️ Butuh Reboot"; fi; sed -i "s/^description=.*/description=$STAT_PREFIX ($MODE • 🕒 $NOW) | 📦 $MOUNTED_TOTAL XML | 🚫 $BLOCKED_TOTAL Terblokir | 🛡️ $SKIPPED_COUNT Dilindungi/" "$MODDIR/module.prop"
  fi
  echo "Selesai! $BLOCKED_TOTAL paket terblokir, $SKIPPED_COUNT paket dilindungi."
}
