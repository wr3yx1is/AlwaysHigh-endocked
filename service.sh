#!/system/bin/sh
MODDIR=${0%/*}
CONFIG="$MODDIR/config.sh"

if [ ! -f "$CONFIG" ]; then
    cat <<EOF > "$CONFIG"
DEVICE_LEVEL="v:1,c:3,g:3"
WINDOW_BLUR=1
HIGH_END=1
AOD_ENABLE=0
SUPER_WALLPAPER=1
CAM_PRO=1
UNLOCK_FPS=1
FAST_CHARGE=1
RICH_HAPTICS=1
EOF
fi

. "$CONFIG"

# 1. DeviceLevelList
if [ -n "$DEVICE_LEVEL" ]; then
    resetprop ro.system.build.device_level "$DEVICE_LEVEL"
    resetprop persist.sys.device_level "$DEVICE_LEVEL"
fi

# 2. Розмиття вікон
if [ "$WINDOW_BLUR" = "1" ]; then
    resetprop persist.sys.background_blur_supported true
    resetprop ro.miui.backdrop_sampling_enabled true
    settings put global disable_window_blurs 0
else
    resetprop persist.sys.background_blur_supported false
    settings put global disable_window_blurs 1
fi

# 3. High-End режим
if [ "$HIGH_END" = "1" ]; then
    resetprop persist.sys.advanced_visual_release 3
    resetprop persist.sys.computility.cpulevel 3
    resetprop persist.sys.computility.gpulevel 3
    resetprop ro.config.low_ram false
fi

# 4. AOD
if [ "$AOD_ENABLE" = "1" ]; then
    resetprop ro.vendor.display.aod_support 1
    resetprop persist.vendor.display.aod_support 1
    settings put secure aod_mode 1
else
    settings put secure aod_mode 0
fi

# 5. Супершпалери та глибина
if [ "$SUPER_WALLPAPER" = "1" ]; then
    resetprop ro.miui.support_super_wallpaper 1
    resetprop persist.sys.wallpaper.depth_effect 1
fi

# 6. Камера Pro-режим
if [ "$CAM_PRO" = "1" ]; then
    resetprop persist.vendor.camera.expose.aux 1
    resetprop persist.sys.camera.pro_mode 1
fi

# 7. Зняття обмеження частоти екрана
if [ "$UNLOCK_FPS" = "1" ]; then
    resetprop ro.vendor.display.dynamic_fps 0
    settings put system min_refresh_rate 120
    settings put system peak_refresh_rate 120
fi

# 8. Розблокування повної потужності зарядки
if [ "$FAST_CHARGE" = "1" ]; then
    resetprop persist.sys.chg.fast 1
    resetprop persist.vendor.chg.max_watt_unlock 1
fi

# 9. М'яка тактильна вібрація (Taptic-style Haptics)
if [ "$RICH_HAPTICS" = "1" ]; then
    resetprop ro.vendor.haptic.level 3
    resetprop persist.sys.haptic.on 1
    resetprop sys.haptic.motor linear
    settings put system haptic_feedback_enabled 1
fi
