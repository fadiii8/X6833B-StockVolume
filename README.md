![banner](banner.png)

# X6833B Stock Volume

Low volume fix for the Infinix Note 30 (X6833B) on AOSP A16.

Custom ROMs on this phone ship with lower speaker volume than stock. This module brings back the stock values.

## What it changes
- `vendor/etc/audio_policy_volumes.xml` - stock volume curves
- `vendor/etc/audio_device.xml` - speaker mixer paths, stock values
- `vendor/etc/audio_param/SpeechVol_AudioParam.xml` - stock call volume

Extra speaker mixer overrides that are not on stock (Lineout, Handset, ADDA_DL_GAIN) are removed. Android 16 Assistant entries in the curves are kept.

## Results
Speaker is noticeably louder by ear on my device. Curve estimate: about +7 dB at step 4, +5 dB at step 8, +2 dB at step 12. Full volume curve is unchanged. No sound-meter measurement was done.

## Requirements
- Infinix Note 30 (X6833B) only
- Root with module support, tested with KowSU

## Install
1. Download the zip from Releases
2. KowSU Manager > Modules > Install from storage
3. Select the zip and reboot

## Uninstall
Remove the module and reboot. If the phone does not boot, use KowSU safe mode.

Use at your own risk. Earphone and call volume have not been confirmed by testing.

By @whoisfadi
