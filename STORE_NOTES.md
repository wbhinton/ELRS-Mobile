# Store Release Notes

Short, user-facing notes to paste into the app stores for each release,
newest first. The full technical history lives in [CHANGELOG.md](CHANGELOG.md).

**Limits**

| Field | Where | Limit |
|---|---|---|
| What's new | Google Play Console, per track release | 500 characters |
| What to Test | App Store Connect → TestFlight, per build | 4,000 characters |
| What's New in This Version | App Store Connect, production only | 4,000 characters |

Release candidates need the Play and TestFlight notes; add App Store notes
when the release goes to production.

---

## v1.0.47

### Google Play — What's new

```
• Flash ExpressLRS Backpacks over Wi-Fi: TX, VRx (goggles), Timer and AAT
• Download Backpack firmware once, flash offline at the field
• Firmware Manager: separate RX/TX and Backpack tabs
• Target follows the device when you swap, plus a "Use Connected Device" button
• Fixes: swapped device not recognised, previous device's firmware sent to the next, "No host specified" after a Wi-Fi change
• Clearer flash errors
• Norwegian phones get the Norwegian translation
```

### App Store — What's New in This Version

```
What's new in ELRS Mobile 1.0.47:

• Backpack flashing: flash ExpressLRS TX, VRx (goggles and video receivers), Timer and AAT Backpacks over the Backpack's own Wi-Fi hotspot, with your binding phrase and Wi-Fi settings applied.
• Offline Backpack firmware: download a Backpack release once, then flash at the field with no internet.
• Safety checks stop receiver firmware going onto a Backpack, and the reverse.
• Dual-band hardware: set the 2.4GHz and 900/433MHz regulatory domains separately (for example ISM 2.4GHz with EU 868MHz), and the connected device's domains are filled in for you.
• Firmware Manager: downloaded firmware is split into RX/TX and Backpack tabs, each with its own storage limit.
• Flashing a fleet is faster: when you swap to a different device, the target updates on its own. A new "Use Connected Device" button switches to the connected device's target in one tap.
• Fixed: after swapping devices, the app could keep showing the previous one until it was restarted.
• Fixed: after flashing one device, the app could send the same firmware to the next device, even with a different target selected. Firmware is now built for every flash.
• Fixed: flashes could fail with "No host specified" after the phone's Wi-Fi changed.
• Fixed: device discovery could stop working until Wi-Fi was turned off and on.
• Flashes retry automatically when the connection to the device drops, and explain what to do when it can't be resumed.
• When no device is found, the dashboard offers a "How to connect" guide, with shortcuts to WiFi settings (Android) and to entering the device's IP address.
• Clearer messages when a device refuses firmware ("Wrong Magic Byte", "Not Enough Space"), and for Backpacks still on factory firmware.
• Norwegian phones now get the Norwegian translation; otherwise untranslated languages use English.
```

---

## v1.0.46

### Google Play — What's new

```
• Fixes firmware versions not appearing in the Firmware Manager and Flash screen
• If the online version list is incomplete, the app now uses the last complete list so firmware stays available
• Shows your downloaded firmware if no version list can be loaded
```

### App Store — What's New in This Version

```
What's new in ELRS Mobile 1.0.46:

• Fixes firmware versions not appearing in the Firmware Manager and on the Flash screen.
• If the online list of ExpressLRS releases is temporarily incomplete, the app now uses the last complete list, so you can still download and flash firmware.
• If no version list can be loaded at all, the app shows the firmware you've already downloaded.
```

---

## v1.0.45

### Google Play — What's new

```
• Saved profiles and credentials finish moving to the latest secure storage
• If an update from a much older version can't keep your saved settings, the app now tells you once so you can re-enter them
• Updated components for saving firmware files and the Lua script
• Update and settings messages translated into all 18 languages
```

### App Store — What's New in This Version

```
What's new in ELRS Mobile 1.0.45:

• Secure storage upgrade, final step: saved profiles, binding phrase and Wi-Fi credentials now use only the current storage format.
• Clear notice: if settings can't be carried over from a much older version of the app, you're told once so you can re-enter them in Settings.
• Updated components for saving firmware files and exporting the Lua script.
• New messages translated into all 18 supported languages.
```

---

## v1.0.44

### Google Play — What's new

```
• Update devices running firmware older than 3.1
• Blocks firmware built for a different chip, with an explanation
• Force Flash works again after a target mismatch
• Success is only reported once your device confirms the flash
• Progress bar shows each real flashing step
• Every screen and error message translated into all 18 languages
```

### App Store — What's New in This Version

```
What's new in ELRS Mobile 1.0.44:

• Update older devices: receivers and transmitters running ExpressLRS firmware older than 3.1 are now detected and can be brought up to a current release.
• Chip compatibility check: the app blocks firmware built for a different chip than your device and explains why.
• Reliable results: "Flashing Successful" is shown only when your device confirms the flash. If the connection drops before then, you get a warning to check the firmware version.
• Force Flash works again after a target mismatch.
• Accurate progress: the progress bar follows the real flashing steps, including a final "Writing to Device" step.
• Clearer errors: plain explanations with the device's technical message underneath for bug reports.
• Fully translated: every screen, dialog and error message is available in all 18 supported languages.
• Branded iOS launch screen and upgraded secure storage for saved profiles.
```

---

## v1.0.44-rc2

### Google Play — What's new

```
• Force Flash works again after a target mismatch
• The app only reports success when your device confirms the flash, and warns you if the connection drops mid-flash
• Blocks firmware built for a different chip, with an explanation
• Update devices running firmware older than 3.1
• Progress bar now shows each real flashing step
• Every screen and error message translated into all 18 languages
```

### TestFlight — What to Test

```
This release candidate reworks how flashing results are reported. Please focus on:

1. Normal flash: flash a receiver or transmitter and confirm the progress steps look right and it ends with "Flashing Successful".

2. Force Flash: select a target whose product name differs from your device (same chip), confirm the Target Mismatch dialog, tap Force Flash, and check the device boots the new firmware.

3. Wrong chip: select a target for a different chip than your device (e.g. an ESP32 target for an ESP8285 receiver). Flashing should be blocked with an "Incompatible chip" message, with no Force Flash option.

4. Interrupted flash: power-cycle the device while "Writing to Device" is shown. You should get an amber warning that the flash is unconfirmed, never "Flashing Successful".

5. No bind phrase: clear the binding phrase and tap Flash. You should be asked whether to continue without one.

6. Languages: switch the app language in Settings and look for untranslated text, cut-off labels, or wrong wording, especially on the flashing screen and in error messages.

Devices on firmware older than 3.1 should now be detected and flashable. Reports from anyone with one are especially welcome.
```
