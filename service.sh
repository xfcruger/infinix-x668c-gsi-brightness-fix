#!/system/bin/sh

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 5
done

resetprop -n persist.sys.qcom-brightness 4095
