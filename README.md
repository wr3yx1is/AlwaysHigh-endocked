# AlwaysHigh-endocked

**AlwaysHigh-endocked** is a systemless Android root module crafted by **@wreyxis** for **KernelSU / KernelSU Next** (with compatibility notes for **APatch** and **Magisk** environments), designed to unlock higher-tier visual, graphics, display, charging, and haptic capabilities while pairing them with a **Vector LSPosed-inspired WebUI**. Instead of replacing core system APKs directly inside a `system/` overlay, the module focuses on runtime and boot-time property/setting tuning (`resetprop` and `settings put`), persistent configuration via `config.sh`, an interactive `webroot/index.html` control panel, and a guided `customize.sh` installer.

## Overview

Modern Android skins and OEM builds frequently gate UI smoothness, visual effects, lockscreen features, manual camera controls, and charging profiles behind conservative device tiers or regional/model flags. **AlwaysHigh-endocked** centralizes these toggles in one place so users can inspect and adjust their configuration without manually editing shell scripts on every boot.

## Key Features

### 1. Performance & Graphics Tuning
- **Device Level (`DeviceLevelList`):** Configures the system tier string (`v:1,c:X,g:Y`) controlling animation, texture, and UI bucketing. In the WebUI, this is exposed through **Material Design 3 Expressive** dotted sliders for CPU (`c`) and GPU (`g`) tiers alongside a live badge preview.
- **High-End Mode (`HIGH_END`):** Applies flagship-oriented visual and compute-tier properties (`persist.sys.advanced_visual_release`, `persist.sys.computility.cpulevel`, `persist.sys.computility.gpulevel`, and low-RAM flag overrides).
- **Window Blur (`WINDOW_BLUR`):** Toggles background blur support properties (`persist.sys.background_blur_supported`, `ro.miui.backdrop_sampling_enabled`) and the global `disable_window_blurs` setting.
- **Unlock Scrolling & Refresh Rate (`UNLOCK_FPS`):** Adjusts display refresh-rate properties and settings (`min_refresh_rate`, `peak_refresh_rate`, `ro.vendor.display.dynamic_fps`) to reduce aggressive per-app frame caps.

### 2. Flagship & OEM Features
- **Always-On Display (`AOD_ENABLE`):** Configures AOD support properties (`ro.vendor.display.aod_support`, `persist.vendor.display.aod_support`) and `aod_mode` in secure settings.
- **Super Wallpapers & Depth (`SUPER_WALLPAPER`):** Sets properties associated with 3D Super Wallpaper support and lockscreen depth effects (`ro.miui.support_super_wallpaper`, `persist.sys.wallpaper.depth_effect`).
- **Camera Pro Mode (`CAM_PRO`):** Exposes auxiliary/pro camera properties (`persist.vendor.camera.expose.aux`, `persist.sys.camera.pro_mode`).

### 3. Power & Haptics
- **Full Charging Wattage (`FAST_CHARGE`):** Sets charging-related properties (`persist.sys.chg.fast`, `persist.vendor.chg.max_watt_unlock`).
- **Soft Tactile Haptics (`RICH_HAPTICS`):** Configures haptic motor/level properties (`ro.vendor.haptic.level`, `persist.sys.haptic.on`, `sys.haptic.motor`) and `haptic_feedback_enabled`.

### 4. Vector-Style WebUI & Appearance Customization
- **Header & Animated Surfaces:** Features a Vector-inspired status header with HTML5 Canvas backgrounds (**Snow**, **Maze**, **Circuit**, **Code rain**, and **Static**).
- **Theming & Dynamic Accents:** Includes a bottom sheet with **Auto / Light / Dark** modes, **OLED Pure Black (AMOLED)** toggle, tonal palette preview strip, preset accent swatches (**Material**, **Teal**, **Blue**, **Purple**, **Burgundy**, **Orange**, **Yellow**, **Green**, **Sky**), and a custom **color wheel** picker persisted in `localStorage`.
- **Multi-Language Support:** Built-in localization switcher cycling between **English (`EN`)**, **Ukrainian (`UK`)**, and **Russian (`RU`)** across cards, sheets, and toast notifications.
- **Quick Actions:** One-tap **Soft Restart UI (SystemUI)** (`pkill -f com.android.systemui`) and **Reboot Device** controls wired to the KernelSU `ksu.exec` bridge.

## Module Structure

```text
AlwaysHigh-endocked/
├── module.prop          # Module metadata (ID, version, author, description)
├── customize.sh         # Installer banner, ROM/device/kernel/root readout & config setup
├── service.sh           # Boot & runtime applier reading config.sh
├── action.sh            # Action button script for root managers
└── webroot/
    └── index.html       # Self-contained Vector-style WebUI & M3E controls
