---
title: User Guide
slug: user_guide
sidebar:
  order: 1
---

ELRS Mobile flashes and configures ExpressLRS receivers (RX) and transmitters (TX) from your phone, over Wi-Fi, with no laptop and no internet connection at the field. It works with ESP-based hardware (ESP8285, ESP32, ESP32-C3, ESP32-S3) and ExpressLRS 3.3.x and 4.x firmware. It also flashes ExpressLRS Backpacks: TX, VRx, Timer and AAT. See [Supported Hardware](/supported_hardware) for every compatible device.

The workflow has two halves: download firmware while you have internet, then flash anywhere.

---

## Installation

| Platform | Where to get it |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone and iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, without Google Play | [Direct APK download](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases), or [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

The store versions update through Google Play and the App Store. The direct-download APK checks for a new release once a day and offers to download it; you can also check any time from **Settings → About & Legal → Check for Updates**, skip a version, or be reminded later. Your settings and profiles are kept when you install an update.

Want new features early? Join the [Google Play beta](https://play.google.com/apps/testing/io.datarx.elrsmobile) or the [TestFlight beta](https://testflight.apple.com/join/jwU1WrpX).

On first launch the app shows a short disclaimer. Flashing firmware always carries some risk to your hardware; accept it to continue.

---

## Quick start: flashing your first device

### Step 1: Download firmware (at home)

1. On the Dashboard, open **Firmware Manager**.
2. Tap the download icon next to the ExpressLRS version you want. Only versions 3.3.0 and newer are listed: they are the first with the unified firmware that ELRS Mobile builds on.
3. When the download finishes, the version shows **Ready for offline use**. The firmware and the hardware definitions it needs are now stored on your phone.

Download firmware on your home Wi-Fi or mobile data. You can't download while your phone is connected to a receiver's or transmitter's Wi-Fi hotspot, because that network has no internet.

The Firmware Manager has two tabs: **RX/TX** for receiver and transmitter firmware, and **Backpack** for [Backpack firmware](#flashing-a-backpack). The header shows how many versions you've stored against your limit. The limit applies to each tab separately, so downloading a Backpack release never removes receiver firmware. Change it in **Settings → App & Storage → Max Cached Versions**, and delete versions you no longer need.

### Step 2: Connect to your device

1. Power on your receiver or transmitter and wait for it to start its Wi-Fi hotspot. By default this happens 60 seconds after power-on if it hasn't connected to its partner. Transmitters can also start Wi-Fi from the ExpressLRS Lua script on your radio.
2. On your phone, join the **ExpressLRS RX** or **ExpressLRS TX** network. The password is `expresslrs`.
3. Open ELRS Mobile. The Dashboard finds the device automatically and shows its product name, firmware version, target and regulatory domain.

If the Dashboard shows **No Device Found**, tap **Retry**. If your device is on a different network (for example, joined to your home Wi-Fi), tap the gear icon on the device card and enter its IP address.

Devices running firmware older than 3.1 are detected too, so you can bring them up to a current release.

### Step 3: Flash

1. On the Dashboard, tap **Flash Device**.
2. Check the target. The app preselects the target that matches the connected device when it can; otherwise choose Device Type, Device Vendor, Regulatory & Frequency, and Device Target.
3. Choose the firmware version. Versions you've downloaded are marked **(Cached)**. If the hardware needs a newer version than you have, the app says so and offers to download a compatible one.
4. Check the firmware options: flashing profile, binding phrase, Wi-Fi network and password, regulatory domain, and Wi-Fi auto-on interval.
5. Tap **Flash**.

The progress bar follows each step: locating and unpacking your downloaded firmware, building it with your settings, uploading it, and **Writing to Device — Please Wait** while the device installs it and restarts. When the device confirms, you'll see **Flashing Successful! Device is rebooting**, and the Dashboard reconnects once it's back.

---

## Flashing a Backpack

An ExpressLRS Backpack is a separate Wi-Fi chip that sits alongside a transmitter, goggles, a race timer or an antenna tracker, with its own firmware. ELRS Mobile flashes all four types over the Backpack's own Wi-Fi hotspot, offline, the same way it flashes receivers:

| Backpack type | Found in |
| :--- | :--- |
| TX Backpack | Radios and TX modules |
| VRx Backpack | FPV goggles and video receivers, such as HDZero Goggles |
| Timer Backpack | RotorHazard race timers |
| AAT Backpack | Antenna trackers |

Backpack releases from 1.5.0 onward are supported.

### Step 1: Download Backpack firmware (at home)

In **Firmware Manager**, open the **Backpack** tab and tap the download icon next to the Backpack release you want.

### Step 2: Start the Backpack's Wi-Fi

Each Backpack type starts its hotspot differently. The app shows these steps too: on the flashing screen, switch to **Backpack**, choose your **Backpack Type**, and tap **How do I connect to my Backpack?**

- **TX Backpack:** Turn on your radio with the TX module installed. In the ExpressLRS Lua script, open **WiFi Connectivity** and choose **Enable Backpack WiFi**. Join **ExpressLRS TX Backpack**.
- **VRx Backpack:** Turn on the goggles or video receiver, and the radio whose TX it's bound to. In the Lua script, open **WiFi Connectivity** and choose **Enable VRx WiFi**. Join **ExpressLRS VRx Backpack**.
- **Timer Backpack:** With the timer powered on, open the ExpressLRS Backpack plugin settings in RotorHazard and choose **Start Backpack WiFi**. Join **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Power on the tracker and press the button on the AAT Backpack once. Its screen shows "Wifi mode". Join **ExpressLRS AAT Backpack**.

The password is `expresslrs`. Return to ELRS Mobile: it finds the Backpack automatically, and the Dashboard shows that a Backpack is connected.

:::caution[TX Backpack: join the Backpack's network]
A transmitter can start two hotspots. **ExpressLRS TX** belongs to the transmitter itself and can't update the Backpack; join **ExpressLRS TX Backpack**.
:::

### Step 3: Flash

1. On the Dashboard, tap **Flash Device**. The **RX/TX | Backpack** switch at the top is set to **Backpack** when a Backpack is connected.
2. Choose the Backpack type, vendor and product. If the app can tell which Backpack is connected, it fills these in for you.
3. Choose a downloaded Backpack version.
4. Check the options. Your binding phrase, Wi-Fi network and password, and Wi-Fi auto-on interval from the active flashing profile are built into the Backpack firmware, as the ExpressLRS Web Flasher does.
5. Tap **Flash** and wait for the confirmation before powering off.

---

## Safety checks

The app checks your choices before flashing and stops if something looks wrong.

:::danger[Incompatible chip]
Firmware for one chip can never run on another (for example, ESP32 firmware on an ESP8285 receiver). The app blocks the flash and tells you which chip each one is. Choose a target for your device's chip.
:::

:::caution[Target mismatch]
If the selected target doesn't match the product the device reports, you'll see **Target Mismatch**. Check your selection first. If you're sure it's right (for example, recovering from a bad flash or moving to a newer target definition), tap **Force Flash**.
:::

:::danger[Backpack or receiver firmware on the wrong device]
Backpack firmware would leave a receiver or transmitter unusable, and receiver or transmitter firmware would do the same to a Backpack. The app recognises which kind of device is connected, and which Backpack type, and blocks firmware meant for anything else. Join the right device's hotspot, or switch the **RX/TX | Backpack** setting.
:::

:::note[Backpack on factory firmware]
Many Backpacks still on their factory firmware report a target name of their own (a RadioMaster Pocket's reports `DUPLETX_TX_BACKPACK`). When the app doesn't recognise the name, it explains this instead of warning of a mismatch, and asks you to confirm your hardware before flashing.
:::

:::note[No binding phrase]
Flashing without a binding phrase works, but the device will only bind using the default (empty) phrase. The app asks before continuing.
:::

:::caution[Flash not confirmed]
If the device disconnects before confirming the flash (it lost power, restarted, or the Wi-Fi link dropped), the app can't tell whether the update finished. It shows an amber warning instead of reporting success. Reconnect and check the firmware version on the Dashboard; if it hasn't changed, flash again.
:::

---

## Flashing profiles

A flashing profile saves a binding phrase, home Wi-Fi network and password, default regulatory domains, and Wi-Fi auto-on interval under a name. Use one per fleet or radio setup, and switch between them in one tap.

Manage profiles in **Settings → Profiles & Network**:

- **Add:** tap **+**, type a name, and tap **Add**.
- **Switch:** choose a profile from the **Flashing Profile** list. It's also available on the flashing screen.
- **Edit:** change any field; the active profile saves automatically.
- **Delete:** select the profile and tap the delete icon. You always keep at least one profile.

Binding phrases and Wi-Fi passwords are stored in your phone's encrypted secure storage.

---

## Device configuration

On the Dashboard, tap **Device Config** to open the connected device's own ExpressLRS settings page inside the app. Use it to change Wi-Fi and binding settings, model match, serial protocol, PWM output mapping and other device options. The app keeps the page locked to your device.

---

## Settings

| Section | What's there |
| :--- | :--- |
| Profiles & Network | Flashing profiles, binding phrase, home Wi-Fi network and password, default 2.4 GHz and sub-GHz regulatory domains |
| App & Storage | Max cached versions (counted separately for RX/TX and Backpack firmware), Firmware Manager, clear the firmware cache, app language, anonymous usage analytics (on by default; turn off with **Share Analytics**) |
| Advanced & Debug | Expert Mode and its tools (below) |
| About & Legal | App version, legal notice and license, support development, and **Check for Updates** in the direct-download APK |

Change the app language from Settings or the language button in the top bar. ELRS Mobile is available in 18 languages.

---

## Expert Mode

Turn on **Settings → Advanced & Debug → Expert Mode** to unlock:

- **STM32 targets.** Older STM32-based hardware can't be flashed over Wi-Fi, and only ExpressLRS 3.3.x supports it. The app builds the firmware with your settings so you can flash it from a PC with an STLink or Betaflight passthrough.
- **Download Binary.** Save the built firmware file instead of flashing it, for manual flashing or auditing.
- **Export ExpressLRS Lua Scripts.** Save the ExpressLRS tool, bind phrase manager and widgets as a zip, for EdgeTX 2.12.1 or newer and ExpressLRS 3.5.4 or newer. Delete `elrs.lua` from `SCRIPTS/TOOLS` on the radio's SD card, then extract the zip to the root of the card.
- **Export Legacy elrs.lua.** Save the older single-file script, for older EdgeTX, OpenTX, or radios low on memory.
- **Submit Debug Report.** Send device information and app logs to help fix a bug. Binding phrases and Wi-Fi passwords are never included.

---

## Troubleshooting

**The Dashboard can't find my device.** Make sure your phone is still joined to the device's Wi-Fi network; some phones leave networks that have no internet. On Android, ELRS Mobile keeps its traffic on that Wi-Fi network even without internet. Tap **Retry**, or enter the IP address from the gear icon (`10.0.0.1` on the device's own hotspot).

**My Backpack isn't found.** Check that your phone joined the Backpack's own network (for example **ExpressLRS TX Backpack**, not **ExpressLRS TX**), and that the Backpack's Wi-Fi is still on. If it timed out, start Wi-Fi again as described in [Flashing a Backpack](#flashing-a-backpack).

**I can't download firmware.** Disconnect from the device's hotspot and use a network with internet.

**My device is unresponsive after a failed flash.** Hold the BOOT button while plugging it in over USB to enter bootloader mode, then re-flash with the [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Wi-Fi-capable devices can also be recovered by holding BOOT for 60 seconds to start the Wi-Fi hotspot. The in-app **Help & Support** screen has these steps, a FAQ, and links to the ExpressLRS Discord.

**My profiles disappeared after updating.** Updating straight from v1.0.43 or older to v1.0.45 or newer can't carry saved profiles, binding phrases and Wi-Fi settings across a storage upgrade. The app tells you once; re-enter them in Settings.

---

Developers can verify the firmware ELRS Mobile builds with the [Firmware Validation Tools](/firmware-validation).
