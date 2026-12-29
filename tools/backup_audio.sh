#!/system/bin/sh
# Backup current vendor audio files before flashing the module
OUT="/sdcard/Download/audio_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUT/vendor/etc/audio_param"

for f in \
  /vendor/etc/audio_policy_volumes.xml \
  /vendor/etc/audio_device.xml \
  /vendor/etc/audio_param/SpeechVol_AudioParam.xml
do
  if [ -f "$f" ]; then
    cp "$f" "$OUT$f"
    echo "saved $f"
  else
    echo "missing $f"
  fi
done

echo "Backup done: $OUT"
