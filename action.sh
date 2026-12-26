#!/system/bin/sh
echo "- AlwaysHigh-endocked by @wr3yx1is"
echo "- Applying current configuration..."
sh /data/adb/modules/always_highendocked/service.sh
echo "- Restarting SystemUI to apply blur & UI changes..."
pkill -f com.android.systemui
echo "- Done!"
