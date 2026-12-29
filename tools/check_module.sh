#!/system/bin/sh
# Check if the module is installed and its files are mounted
MOD="/data/adb/modules/x6833b_volboost"

if [ ! -d "$MOD" ]; then
  echo "Module not installed"
  exit 1
fi

echo "Module found:"
cat "$MOD/module.prop"
echo

for f in \
  system/vendor/etc/audio_policy_volumes.xml \
  system/vendor/etc/audio_device.xml \
  system/vendor/etc/audio_param/SpeechVol_AudioParam.xml
do
  if [ -f "$MOD/$f" ]; then
    echo "ok  $f"
  else
    echo "missing  $f"
  fi
done

if [ -f "$MOD/disable" ]; then
  echo "Status: disabled"
elif [ -f "$MOD/remove" ]; then
  echo "Status: marked for removal"
else
  echo "Status: enabled"
fi
