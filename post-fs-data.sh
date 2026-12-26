#!/system/bin/sh
MODDIR="${0%/*}"
. "$MODDIR/core.sh"
bind_sysconfig_xml >/dev/null 2>&1
