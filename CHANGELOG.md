## [v1.0.47] - Unreleased

### New Features

*   **Backpack Flashing:** Flash ExpressLRS Backpack firmware over the Backpack's own Wi-Fi hotspot, the same way you flash receivers and transmitters. A new RX/TX | Backpack switch on the Flash screen covers all four Backpack types: TX Backpacks, VRx Backpacks (goggles and video receivers, such as HDZero Goggles), Timer Backpacks (started from RotorHazard's ExpressLRS plugin) and AAT Backpacks. Pick the Backpack type, vendor and product, and the app shows the steps to put that Backpack into Wi-Fi mode and join its hotspot. Your binding phrase, Wi-Fi credentials and Wi-Fi-on interval are applied to the Backpack as the ExpressLRS Web Flasher does. Backpack releases from 1.5.0 onward are supported.
*   **Offline Backpack Firmware:** Download Backpack releases while online, then flash at the field with no internet, just as with receiver firmware.
*   **Backpack Safety Checks:** The app recognises whether the connected device is a receiver/transmitter or a Backpack, and which Backpack type it is, and refuses to flash firmware meant for a different kind of device. If the firmware target doesn't match the Backpack, you're asked before anything is sent.

### Improvements

*   **Separate 2.4GHz and Sub-GHz Domains on Dual-Band Hardware:** Dual-band receivers and transmitters now have their own 2.4GHz setting (ISM or EU CE LBT) next to the 900/433MHz domain, as in the ExpressLRS Web Flasher. Any combination can be flashed, for example 2.4GHz ISM with EU 868MHz; before, choosing EU 868 or EU 433 always switched 2.4GHz to LBT. Until you change it, the 2.4GHz setting follows that same rule, so nothing changes for existing setups. When the target is filled in from the connected device, its current domains are filled in too.
*   **Firmware Manager Tabs:** Downloaded firmware is split into RX/TX and Backpack tabs. The "Max Cached Versions" limit now applies to each tab separately, so downloading a Backpack release never removes receiver firmware.
*   **Connected Backpack on the Dashboard:** The dashboard shows when a Backpack, rather than a receiver or transmitter, is connected.
*   **Target Follows the Connected Device:** When you move on to a different receiver, transmitter or Backpack, the target picked automatically for the previous one is replaced with the new device's, and a message says so. A target you chose yourself is never changed. A new "Use Connected Device" button on the target card, and in the target mismatch dialog, switches to the connected device's target in one tap.
*   **Platform Updates:** Built with Flutter 3.50.1 and updated Android build tools.
*   **Help When No Device Is Found:** When the app can't find a device, the dashboard now says what to do next instead of only offering Retry. A "How to connect" guide covers putting a receiver or transmitter into WiFi mode, home WiFi versus the device's own hotspot, and the hotspot names and password, with buttons to open your phone's WiFi settings (Android) and to enter the device's IP address.
*   **Clearer Flash Errors:** When a device refuses firmware because it isn't built for its chip ("Wrong Magic Byte") or doesn't fit ("Not Enough Space"), the app now explains what happened, that nothing was written, and what to check, instead of a generic failure. The app also checks the firmware image itself before sending it, and stops with an explanation if the image is damaged.
*   **Clearer Target Mismatch Warning:** When the selected target differs from what the device reports, the warning now names both, explains that devices on factory or older firmware sometimes report an earlier name for the same hardware, and says what Force Flash does and what happens if the target is wrong.
*   **Backpacks on Factory Firmware:** Many Backpacks still on their factory firmware report a target name of their own (a RadioMaster Pocket's reports DUPLETX_TX_BACKPACK). Instead of warning that the firmware doesn't match, the app now explains that this is common on a first flash and asks you to confirm your hardware.
*   **Usage Analytics:** Flash and download events now also record the device's chip type, whether it is a transmitter or receiver, the firmware file size, a standard error code and how many times the upload was retried, plus an event when a flash starts and when the app is opened. This shows which devices and errors need work. The privacy policy lists everything that is sent, and Settings → App & Storage → Share Analytics still turns it all off.

### Bug Fixes

*   **New Device Not Recognised After a Swap:** Every ExpressLRS device uses the same address on its own hotspot, and receivers share the same name on home Wi-Fi, so after swapping devices the app kept showing the first one until it was restarted. The app now checks which device is connected every 10 seconds and picks up a swap within about 10 seconds.
*   **Slower Device Responses Over Time:** Connection checks to addresses that weren't in use could queue up and delay every request to the device the longer the app ran. Unused addresses are now only tried when the device stops answering, and each attempt gives up after 3 seconds instead of 30.
*   **Previous Device's Firmware Sent to the Next One:** After a flash, the app reused the firmware it had built and could send it to the next device even when a different target was selected. Flashing a second, different receiver then failed (often with "Not Enough Space"), and a receiver with the same chip could have been given the wrong product's firmware. Firmware is now built for every flash.
*   **"Wrong Magic Byte" on Devices with Older Firmware:** The app already refuses firmware built for a different chip, but it could only tell a device's chip when the device's firmware reports a current target name. Devices on older or factory firmware (for example a RadioMaster Pocket that reports "RadioMaster_Zorro_2400_TX") skipped the check, and "Flash Anyway" then sent firmware the device rejected with "Wrong Magic Byte". The app now identifies these devices' chips too, so the mismatch is caught before anything is sent.
*   **"No host specified" When Flashing:** After the phone's Wi-Fi changed (for example, joining a device's hotspot and back), the app could show the device as connected but lose its address, and the flash failed with "No host specified in URI /update". The address is now kept up to date, and if it is ever missing the app restores it or asks you to wait for the device to reconnect.
*   **Flashes Failing on a Dropped Connection:** If the device refused the connection or it dropped before the upload began, the flash failed straight away; the app now tries again automatically, up to twice. A connection that drops during an upload leaves the device stuck partway through the update, so the next flash failed with "Aborted". The app now recognises that reply and flashes again on its own. If an upload can't be restarted, the app explains that nothing was installed and that the device needs a power-cycle before flashing again.
*   **Device Discovery Stopped Working:** If device discovery failed to start, it could stay off until the phone's Wi-Fi changed. It now recovers, and retries when the network port is briefly busy.
*   **Wrong App Language for Norwegian:** Phones set to Norwegian Nynorsk, or to Norwegian without a variant, got English or German. They now get the Norwegian translation. When none of the phone's languages is translated, the app uses English.

---

## [v1.0.46] - 2026-11-27

### Bug Fixes

*   **Firmware Versions Missing:** On November 27 the online list of ExpressLRS firmware versions was temporarily published without any releases, so the Firmware Manager and the Flash screen showed no versions to download. The firmware files themselves were never affected. The app now recognises an incomplete version list and uses the last complete one instead, either saved from a previous check or bundled with the app, so firmware stays available. When the online list is complete, the app uses it as before, so new releases appear immediately and withdrawn ones disappear.
*   **Cached Firmware as a Fallback:** If no version list is available at all, the app now shows the firmware you've already downloaded instead of an empty screen.

---

## [v1.0.45] - 2026-10-09

### New Features

*   **Direct-Download Builds:** The APK is now available straight from cdn.elrsmobile.com, reachable where Google Play and GitHub are blocked. Direct-download builds check for a newer release once a day (or on demand from Settings → Check for Updates) and offer to download it; you can skip a version or be reminded later. Play Store and App Store builds are unchanged: the stores handle their updates.

### Improvements

*   **Secure Storage Upgrade, Final Step:** Saved profiles, the binding phrase and Wi-Fi credentials now use only the current secure storage format. Installs that have run v1.0.44 keep everything. Updating straight from v1.0.43 or older can't carry these settings over; the app now says so once, instead of silently showing an empty profile, so you know to re-enter them in Settings.
*   **Check for Updates Feedback:** The Settings button shows progress while it checks and ignores repeat taps, so update dialogs no longer stack.
*   **Platform Updates:** Updated the components behind file saving (firmware and Lua script export), device information and app version reporting.
*   **Translations:** The update and settings-reset messages are available in all 18 supported languages.

### Bug Fixes

*   **Update Check Could Silently Fail:** In v1.0.44 direct-download builds the automatic check and the Settings button could fail without any message. Both now work reliably and show a clear message if the check can't complete.
*   **Download Gets the Exact Release:** The update dialog now downloads that release's own APK, so a cached copy of the previous version can't be served right after a release.

---

## [v1.0.44] - 2026-10-01

Production release of v1.0.44-rc2 after a week in open testing with no reported issues. No app changes since rc2 beyond the automatic sync of hardware target definitions from upstream ExpressLRS. See the v1.0.44-rc2 notes below for the full list of changes since v1.0.43.

---

## [v1.0.44-rc2] - 2026-09-23

Release candidate. Covers all changes since v1.0.43, including the internal v1.0.44-rc1 test build.

### New Features

*   **Update Devices on Older Firmware:** Receivers and transmitters running ExpressLRS firmware older than 3.1 are now detected, so you can bring them up to a current release straight from the app.
*   **Chip Compatibility Check:** The app now stops you from flashing firmware built for a different chip than your device has (for example, ESP32 firmware onto an ESP8285 receiver) and explains why, instead of offering a Force Flash that can never succeed.
*   **Fully Translated App:** Every screen, dialog and error message is now available in all 18 supported languages; previously many flashing, settings and Firmware Manager messages appeared only in English. Plurals read correctly in languages such as Polish, Czech, Russian and Ukrainian, and numbers use your local format.

### Improvements

*   **Accurate Flashing Progress:** The progress bar now follows the real flashing steps: finding and unpacking your cached firmware (the normal offline path), downloading only when a file is genuinely missing, building, uploading, and a final "Writing to Device — Please Wait" step while the device installs and reboots. It no longer sits frozen at 100% or labels offline work as "Downloading".
*   **Clearer Error Messages:** Flashing and Firmware Manager errors now show a plain explanation, with the device's own technical message underneath that you can copy into a bug report.
*   **Supported Firmware Versions Only:** The Firmware Manager and version picker now list only ExpressLRS 3.3.0 and newer, the first releases with the unified firmware ELRS Mobile builds on.
*   **Secure Storage Upgrade:** Saved profiles and credentials now use updated secure storage. Existing settings carry over automatically.

### Bug Fixes

*   **Force Flash Works Again:** Choosing Force Flash after a target mismatch could report success without installing anything. It now sends the firmware with the device's override flag and completes the update.
*   **No More False "Flashing Successful":** If the device rejected the firmware, lost power or restarted mid-flash, the app could still report success. It now reports success only when the device confirms it; if the connection drops before confirmation, you get an amber warning to check the firmware version instead.
*   **Correct Error When the Device Disconnects:** A device dropping the connection during an upload was wrongly reported as "No internet access". It now shows as a failed flash with the reason.
*   **Branded iOS Launch Screen:** Replaced the placeholder iOS launch image with the ELRS Mobile logo.

---

## [v1.0.43] - 2026-08-31

### New Features

*   **Quick Language Selection:** Added a dedicated language button in the Settings screen top navigation bar for immediate access to language switching across all 18 supported languages.
*   **Norwegian Language Support:** Added full Norwegian (Norsk Bokmål) localization support across the app UI, in-app guides, and website.

### Improvements

*   **Always Up-to-Date Hardware Support:** The app automatically syncs internal target definitions with upstream ExpressLRS releases.
*   **Enhanced Privacy & Experience:** Streamlined core functionality and improved reliability during firmware assembly and flashing.
*   **Translation Pipeline:** Enhanced automated translation workflows and local secret management.

---

## [v1.0.43-rc1] - 2026-08-17

### ExpressLRS Mobile App Changelog

#### Improvements

*   **Enhanced Privacy and Streamlined Experience:** We've removed internal developer features and telemetry collection. This change means the app no longer sends usage data, enhancing your privacy, and focuses the app on core functionality for a cleaner experience.
*   **Always Up-to-Date Hardware Support:** The app now automatically updates its internal list of supported ExpressLRS hardware and firmware targets directly from the official sources. This ensures that you always have access to the very latest options for flashing your devices without needing to wait for a new app version from the app store.

---

## [v1.0.42] - 2026-08-12

### New Features

*   **Support Link:** Added a Ko-fi support link in the Settings screen ("About & Legal" category) to allow users to support the development of the application.
*   **Localization:** Auto-translated support link labels across all supported languages (cs, de, es, fr, id, it, ja, ko, nl, pl, pt, ru, sv, th, uk, zh).

---

## [v1.0.41] - 2026-07-20

## ExpressLRS Mobile App - Changelog

We're excited to bring you a new update packed with features to make configuring and flashing your ExpressLRS hardware even easier and more reliable!

### New Features

*   **Configuration Profiles:** You can now create and save different "Flashing Profiles" for your ExpressLRS devices. This allows you to quickly switch between various settings and firmware configurations for different setups without having to re-enter them every time.
*   **Automatic Target Selection:** The app can now intelligently detect your connected ExpressLRS hardware and automatically suggest the correct target firmware. This makes the flashing process simpler and significantly reduces the chance of selecting the wrong target.
*   **Offline Firmware Management (Expert Mode):** For advanced users, you can now download firmware definition files and build firmware locally on your device, even without an active internet connection. This is perfect for flashing in the field or in areas with poor connectivity.
*   **Wi-Fi Hotspot Interval Control:** You can now directly configure how long your ExpressLRS device's Wi-Fi hotspot stays active after power-up, right within the app's settings. This customized setting is also saved as part of your new Configuration Profiles.

### Improvements

*   **Smarter Input Validation:** When entering settings or preparing to flash, the app now provides clearer feedback and error messages if your input is incorrect, helping you avoid mistakes before they become a problem.
*   **Enhanced Target Mismatch Warnings:** If the app detects a mismatch between your selected target and your hardware, the warning message is now clearer and easier to understand. Firmware file names are also more consistently formatted for better identification.
*   **Faster Firmware Building:** The app now builds firmware more efficiently, caching necessary files to avoid redundant processing. This means less waiting for you, especially if you need to retry a flashing attempt.
*   **Always Up-to-Date Targets:** The app now automatically receives the latest ExpressLRS hardware target definitions, ensuring compatibility with new devices and improved reliability when flashing.

### Bug Fixes

*   **Stable Hardware Communication:** We've made the communication with your ExpressLRS hardware much more stable, preventing crashes and improving overall reliability during configuration and flashing.
*   **Reliable Wi-Fi Disconnection Detection:** The app now correctly recognizes when you've disconnected from your device's Wi-Fi hotspot. This means you can seamlessly switch to your home Wi-Fi for firmware downloads without the app getting stuck offline.
*   **Prevented App Crashes:** Fixed an issue where the app could sometimes crash when interacting with certain Android system features or plugins, leading to a more stable overall experience.
*   **Offline Download Fixes:** Addressed issues that sometimes prevented firmware from being downloaded successfully when you were offline.
