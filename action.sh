#!/system/bin/sh
MODDIR="${0%/*}"
echo "=========================================="
echo "   Menjalankan Doze Whitelist Cleaner...  "
echo "=========================================="
. "$MODDIR/core.sh"
BOUND=$(bind_sysconfig_xml)
echo "XML Partisi Di-Bind: $BOUND berkas"
run_clean "Manual-Action"
