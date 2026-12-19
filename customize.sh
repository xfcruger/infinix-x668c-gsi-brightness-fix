#!/system/bin/sh

SKIPUNZIP=1
MIN_MAGISK=26400

if [ "$BOOTMODE" != true ]; then
  abort "! Please install this module in the Magisk app, not in recovery"
fi

if [ -z "$MAGISK_VER_CODE" ] || [ "$MAGISK_VER_CODE" -lt "$MIN_MAGISK" ]; then
  abort "! Requires Magisk 26.4+ (current: ${MAGISK_VER:-unknown})"
fi

ui_print "- Infinix Hot 12 Pro (X668C) GSI brightness fix"
ui_print "- Setting prop: persist.sys.qcom-brightness=4095"
ui_print "- Magisk: ${MAGISK_VER} (${MAGISK_VER_CODE})"

ui_print "- Extracting module files"
unzip -oq "$ZIPFILE" -x 'META-INF/*' -d "$MODPATH"

ui_print "- Setting permissions"
set_perm_recursive "$MODPATH" 0 0 0755 0644
