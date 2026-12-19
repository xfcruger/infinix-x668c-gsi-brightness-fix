# Infinix Hot 12 Pro (X668C) GSI Brightness Fix

A simple systemless Magisk module that fixes the backlight brightness slider scale on GSI ROMs (tested on Pixel Experience 12) for **Infinix Hot 12 Pro (`X668C`)**.

## How it works

On `X668C` GSI builds, the display backlight range defaults to standard AOSP values (`0–255`), whereas the hardware panel operates on a `0–4095` scale. This module automatically persists the required Treble property on boot via `system.prop`:

```ini
persist.sys.qcom-brightness=4095
```

This eliminates the need to manually run `setprop` through a root shell after every reboot.

## Requirements

* **Device:** Infinix Hot 12 Pro (`X668C` / Unisoc T616)
* **ROM:** Android 12+ GSI
* **Root:** Magisk **26.4+** (tested and working on Magisk 28 / 29)

## Installation

1. Download the latest `infinix-gsi-brightness-fix.zip` from the Releases page.
2. Open the **Magisk** app -> go to **Modules** -> tap **Install from storage**.
3. Select the downloaded `.zip` archive.
4. **Reboot** your device.

> **Note:** Installation via custom recovery (TWRP) is intentionally blocked in `customize.sh`. Flash through the Magisk app only.

## Verification

To verify that the property has been applied after rebooting, run the following command in Termux or ADB shell:

```sh
getprop persist.sys.qcom-brightness
```

Expected output:
```text
4095
```

## Credits

* **Author:** [xfcruger](https://github.com)
* **Based on:** 4PDA Infinix Hot 12 Pro community GSI workaround
