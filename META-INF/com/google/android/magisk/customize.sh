# Copyright (C) 2026 by @wreyxis

ui_print "
    ____                         _     
   / __ \_      __________  ____(_)____
  / / / / | /| / / ___/ _ \/ / / / / ___/
 / /_/ /| |/ |/ / /  /  __/ /_/ / (__  ) 
 \___\_\|__/|__/_/   \___/\__, /_/____/  
                         /____/          
"

ui_print "============================================="
ui_print "          AlwaysHigh-endocked Module         "
ui_print "              Crafted by @wreyxis            "
ui_print "============================================="
ui_print ""

MOD_RUNTIME_DIR="/data/adb/modules/always_highendocked"
CONFIG_FILE="$MODPATH/config.sh"
PERSIST_CONFIG="$MOD_RUNTIME_DIR/config.sh"

# Detect firmware / ROM info
rom_name=$(getprop ro.build.display.id)
[ -z "$rom_name" ] && rom_name=$(getprop ro.system.build.id)
mi_os_ver=$(getprop ro.mi.os.version.name)
[ -z "$mi_os_ver" ] && mi_os_ver=$(getprop ro.build.version.incremental)

ui_print "- Checking firmware & environment..."
if [ -n "$mi_os_ver" ]; then
    ui_print "- Firmware       : $mi_os_ver"
elif [ -n "$rom_name" ]; then
    ui_print "- Firmware       : $rom_name"
else
    ui_print "- Firmware       : Generic Android"
fi
ui_print ""

# Explain what AlwaysHigh-endocked modifies and where it installs
ui_print "---------------------------------------------"
ui_print "        Modifications & Target Paths         "
ui_print "---------------------------------------------"
ui_print "- Module dir     : $MODPATH"
ui_print "- Runtime config : $PERSIST_CONFIG"
ui_print "- WebUI path     : $MODPATH/webroot/index.html"
ui_print "- Service hook   : $MODPATH/service.sh"
ui_print "- Changes        : DeviceLevelList, Window Blur,"
ui_print "                   High-End flags, AOD, Super"
ui_print "                   Wallpapers, Camera Pro, FPS,"
ui_print "                   Charging & Haptics (resetprop"
ui_print "                   + settings put)"
ui_print "---------------------------------------------"
ui_print ""

# Create default config.sh inside module (and preserve existing one if present)
ui_print "- Preparing default configuration..."
if [ -f "$PERSIST_CONFIG" ]; then
    ui_print "- Existing config.sh found, keeping your settings."
    cp -f "$PERSIST_CONFIG" "$CONFIG_FILE" 2>/dev/null
else
    cat <<'EOF' > "$CONFIG_FILE"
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

# Extract optional webroot/scripts if present
if [ -d "$MODPATH/webroot" ]; then
    ui_print "- WebUI assets verified."
fi

# Set permissions
ui_print "- Setting file permissions..."
set_perm_recursive "$MODPATH" 0 0 0755 0644
[ -f "$MODPATH/service.sh" ] && set_perm "$MODPATH/service.sh" 0 0 0755
[ -f "$MODPATH/action.sh" ] && set_perm "$MODPATH/action.sh" 0 0 0755
[ -f "$MODPATH/customize.sh" ] && set_perm "$MODPATH/customize.sh" 0 0 0755

# Fetch Device, Kernel & Root Info
Device=$(getprop ro.product.device)
Model=$(getprop ro.product.model)
Brand=$(getprop ro.product.brand)
Architecture=$(getprop ro.product.cpu.abi)
SDK=$(getprop ro.system.build.version.sdk)
Android=$(getprop ro.system.build.version.release)
Kernel=$(uname -r 2>/dev/null || cat /proc/version 2>/dev/null | cut -d' ' -f3)
Time=$(date "+%d %b - %H:%M %Z")

ui_print ""
ui_print "---------------------------------------------"
ui_print "      Device, Kernel & Root Information      "
ui_print "---------------------------------------------"
ui_print "- Device       : $Model [$Device]"
ui_print "- Brand        : $Brand"
ui_print "- Android      : $Android (SDK $SDK)"
ui_print "- Kernel       : $Kernel"
ui_print "- CPU Arch     : $Architecture"
ui_print "- Installed at : $Time"

if [ "$KSU" ]; then
    ui_print "- Root         : KernelSU"
    ui_print "- KSU Version  : $KSU_KERNEL_VER_CODE (kernel) / $KSU_VER_CODE (ksud)"
elif [ "$APATCH" ]; then
    ui_print "- Root         : APatch"
    ui_print "- APatch Ver   : ${APATCH_VER_CODE:-N/A}"
elif [ "$MAGISK_VER_CODE" ]; then
    ui_print "- Root         : Magisk"
    ui_print "- Magisk Ver   : $MAGISK_VER ($MAGISK_VER_CODE)"
else
    ui_print "- Root         : Unknown"
fi
ui_print "---------------------------------------------"
ui_print ""
ui_print "- Installation complete! Reboot to apply changes."
