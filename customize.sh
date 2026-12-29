[ "$(getprop ro.product.vendor.device)" = "X6833B" ] || abort "! X6833B only"

ui_print " "
ui_print "  X6833B Stock Volume"
sleep 0.4
ui_print "  by @whoisfadi"
sleep 0.4
ui_print " "
ui_print "  Targeting vendor/etc:"
sleep 0.4
ui_print "  > audio_policy_volumes.xml"
sleep 0.3
ui_print "    stock volume curves"
sleep 0.4
ui_print "  > audio_device.xml"
sleep 0.3
ui_print "    speaker mixer paths, stock values"
sleep 0.4
ui_print "  > audio_param/SpeechVol_AudioParam.xml"
sleep 0.3
ui_print "    stock call volume"
sleep 0.4
ui_print " "
ui_print "  Done. Reboot to apply."
ui_print " "

set_perm_recursive $MODPATH/system/vendor 0 0 0755 0644 u:object_r:vendor_configs_file:s0
