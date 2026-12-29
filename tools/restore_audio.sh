#!/system/bin/sh
# Restore audio files from a backup made by backup_audio.sh
# Usage: sh restore_audio.sh /sdcard/Download/audio_backup_YYYYMMDD_HHMMSS
SRC="$1"

if [ -z "$SRC" ] || [ ! -d "$SRC" ]; then
  echo "Usage: sh restore_audio.sh <backup_folder>"
  exit 1
fi

for f in \
  /vendor/etc/audio_policy_volumes.xml \
  /vendor/etc/audio_device.xml \
  /vendor/etc/audio_param/SpeechVol_AudioParam.xml
do
  if [ -f "$SRC$f" ]; then
    cp "$SRC$f" "$f"
    chmod 644 "$f"
    echo "restored $f"
  else
    echo "not in backup $f"
  fi
done

echo "Done. Reboot to apply."
