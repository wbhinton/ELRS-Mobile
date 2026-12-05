# Walkthrough

## Phase 1: Caching Firmware
1. **Connect to the Internet:** Stelle sicher, dass dein Telefon mit dem Internet verbunden ist (z. B. Heim-WLAN oder mobiles Netzwerk).
2. **Open Firmware Manager:** Navigiere zum Firmware Manager in der App.
3. **Download Release:** Tippe auf das Download-Symbol neben deiner gewünschten ExpressLRS-Version. Dadurch werden die erforderlichen Firmware-Ziele und Hardwaredefinitionen sicher auf deinem Telefon für die 100%ige Offline-Nutzung zwischengespeichert.
4. **Backpack Firmware:** Um ein Backpack zu flashen, öffne den **Backpack**-Tab im Firmware Manager und lade ein Backpack-Release auf dieselbe Weise herunter.

## Phase 2: Connecting to Your Device
1. **Power on Device:** Schalte deinen ExpressLRS Receiver (RX) oder Transmitter (TX) ein.
2. **Wait for Hotspot:** Warte, bis das Gerät in den WLAN-Hotspot-Modus wechselt (gekennzeichnet durch eine schnell blinkende LED).
3. **Connect to Hotspot:** Verbinde das WLAN deines Telefons mit dem Netzwerk `ExpressLRS RX` oder `ExpressLRS TX` unter Verwendung des Passworts `expresslrs`.
* **Note:** ELRS Mobile verwaltet erzwungenes Routing nativ und stellt sicher, dass dein Telefon nicht im Hintergrund unbemerkt zu 5G/LTE zurückkehrt.

## Phase 3: Flashing Firmware
1. **Navigate to Flash Device:** Wähle im Haupt-Dashboard **Flash Device** aus.
2. **Target Selection:** Verwende die Dropdown-Menüs, um den Hersteller und das spezifische Hardware-Ziel auszuwählen.
3. **Version Selection:** Wähle eine verfügbare Firmware-Version aus deinem Offline-Repository aus.
4. **Configuration & Profiles:** Wähle oder erstelle ein **Flashing Profile** (z. B. "My Quads", "Race Spec"), um deine benutzerdefinierten Anmeldedaten zu laden. Die Anwendung speichert die WLAN SSID, das WLAN-Passwort, die Binding Phrase, die regulatorische Domäne (Regulatory Domain) und die Auto-On-Intervalle in diesen benannten Profilen, sodass du sie beim Wechsel zwischen verschiedenen Setups nicht erneut eingeben musst.
5. **Build & Flash:** Tippe auf **FLASH**. Das System versieht die Binärdatei mit deinen lokalen Anmeldedaten und lädt sie hoch.
* **Crucial:** Warte immer auf die Erfolgsmeldung und darauf, dass die Geräte-LED wieder blinkt, bevor du den Stecker ziehst!

## Flashing a Backpack
1. **Download Backpack Firmware:** Lade im Online-Zustand ein Backpack-Release (1.5.0 oder neuer) über den **Backpack**-Tab des Firmware Managers herunter.
2. **Start the Backpack's Wi-Fi:** Jeder Backpack-Typ startet seinen Hotspot auf andere Weise. Wechsle auf dem Flash-Bildschirm zu **Backpack**, wähle deinen **Backpack Type** aus und tippe auf **How do ich connect to my Backpack?**, um die Schritte anzuzeigen.
3. **Join the Backpack's Hotspot:** Verbinde dein Telefon mit dem eigenen Netzwerk des Backpacks (zum Beispiel `ExpressLRS TX Backpack`) mit dem Passwort `expresslrs`. Die App findet das Backpack und schaltet den Flash-Bildschirm in den Backpack-Modus um.
4. **Select Target and Version:** Wähle den Hersteller und das Produkt deines Backpacks sowie eine heruntergeladene Backpack-Version aus.
5. **Flash:** Tippe auf **FLASH**. Deine Binding Phrase, das WLAN-Netzwerk und -Passwort sowie das WLAN-Auto-On-Intervall aus dem aktiven Profil werden in die Backpack-Firmware integriert, genau wie beim ExpressLRS Web Flasher.

---

# FAQ

## Do I need an internet connection or cellular service to flash firmware?
Nein. ELRS Mobile bietet **100% Offline-Flashing**. Solange du die Firmware-Version zuvor über den Firmware Manager im Heim-WLAN heruntergeladen hast, kann die App die Firmware komplett offline zusammenstellen und flashen.

## Can I flash my ExpressLRS Backpack with ELRS Mobile?
Ja. ELRS Mobile flasht alle vier Backpack-Typen über WLAN: **TX Backpacks** (integriert in viele Fernsteuerungen und TX-Module), **VRx Backpacks** (Brillen und Videoempfänger wie HDZero Goggles), **Timer Backpacks** (RotorHazard-Renn-Timer) und **AAT Backpacks** (Antennentracker). Backpack-Releases ab Version 1.5.0 werden unterstützt und können wie Receiver-Firmware zu Hause heruntergeladen und auf dem Feld offline geflasht werden.

## How do I put my Backpack into Wi-Fi mode?
Jedes Backpack startet einen eigenen Hotspot mit dem Passwort `expresslrs`:
* **TX Backpack:** Öffne im ExpressLRS Lua-Skript auf deiner Fernsteuerung den Punkt **WiFi Connectivity** und wähle **Enable Backpack WiFi**. Verbinde dich mit `ExpressLRS TX Backpack`.
* **VRx Backpack:** Wenn die Brille oder der Videoempfänger eingeschaltet und mit deinem TX gebunden ist, öffne **WiFi Connectivity** im Lua-Skript und wähle **Enable VRx WiFi**. Verbinde dich mit `ExpressLRS VRx Backpack`.
* **Timer Backpack:** Öffne in RotorHazard die Einstellungen des ExpressLRS Backpack-Plugins und wähle **Start Backpack WiFi**. Verbinde dich mit `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Drücke den Knopf am AAT Backpack einmal, bis auf dem Bildschirm "Wifi mode" angezeigt wird. Verbinde dich mit `ExpressLRS AAT Backpack`.

**Note:** Verbinde dich bei einem TX Backpack nicht mit `ExpressLRS TX`. Dieses Netzwerk gehört zum Sender selbst und kann das Backpack nicht aktualisieren.

## The app says my device is not a Backpack (or not a receiver/transmitter).
Ein Backpack ist ein separates WLAN-Chipmodul mit eigener Firmware. Backpack-Firmware würde einen Empfänger oder Sender unbrauchbar machen, und Receiver/Transmitter-Firmware würde dasselbe mit einem Backpack tun. Daher weigert sich die App, die jeweilige Firmware an das falsche Gerät zu senden. Sie prüft zudem, ob die Firmware zum verbundenen Backpack-Typ passt. Stelle sicher, dass dein Telefon mit dem richtigen Hotspot verbunden ist und dass der **RX/TX | Backpack**-Schalter sowie der Backpack-Typ zum Gerät passen, das du flashen möchtest.

## My Backpack reports a target name the app doesn't recognise.
Viele Backpacks, die sich noch auf ihrer Werkssurware befinden, melden einen eigenen Zielnamen (Target Name), was beim ersten Flash-Vorgang normal ist. Die App bittet dich daher um Bestätigung, anstatt den Flash-Vorgang zu blockieren. Überprüfe, ob der ausgewählte Hersteller und das Produkt deiner tatsächlichen Hardware entsprechen, und fahre dann fort.

## What are Flashing Profiles and how do I use them?
Mit Flashing Profiles kannst du mehrere Flash-Konfigurationen speichern und zwischen ihnen wechseln (z. B. "My Quads", "Stock / Factory Reset", "Race Spec"). Jedes Profil speichert sicher seine eigene Binding Phrase, WLAN SSID, das WLAN-Passwort, regulatorische Domänen und das WLAN-Auto-On-Intervall.

So verwendest du sie:
1. Tippe auf das **+** (Hinzufügen)-Symbol neben dem Dropdown-Menü "Flashing Profile" in der Karte **Configuration Options**.
2. Benenne dein neues Profil und passe die Einstellungen an. Änderungen werden sofort automatisch gespeichert.
3. Wähle ein beliebiges Profil aus dem Dropdown-Menü aus, um alle Parameter automatisch zu übernehmen.
4. Um ein Profil zu löschen, wähle es aus und tippe auf das Mülleimer-/Lösch-Symbol (es müssen mindestens zwei Profil vorhanden sein, um eines zu löschen).

## I get a "Not enough space" error when flashing my ESP8285 receiver.
ESP8285-Chips (wie sie auf vielen AIO-Boards zu finden sind) haben nur insgesamt 1 MB physischen Speicher. Ein direktes Update auf ein großes Release (wie von 3.x auf 4.x) über WLAN kann dazu führen, dass der Platz für die Dual-Partition nicht ausreicht, da die eingehende Datei zu groß ist, um sie neben der aktuell laufenden Firmware zu entpacken. 

**So behoben:** Flashe deinen Empfänger zunächst auf eine Zwischenversion (wie **3.6.3**). Sobald darauf die schlankere 3.6.3-Firmware läuft, hast du genügend Speicherplatz, um erfolgreich auf dein gewünschtes 4.0-Ziel zu flashen. Alternativ kannst du den **Expert Mode** in den Einstellungen aktivieren, die erstellte Binärdatei lokal speichern und sie manuell über eine kabelgebundene Betaflight-Passthrough-Verbindung flashen.

## Where do I find the ExpressLRS Lua script for my radio?
ELRS Mobile enthält das universelle, versionsunabhängige Lua-Skript direkt integriert! So erhältst du es:
1. Gehe zu **Settings** und aktiviere den **Expert Mode**.
2. Tippe auf **Export ELRS Lua Script**.
3. Dadurch wird `elrs.lua` direkt im lokalen Speicher deines Telefons gespeichert. Schalte deine Fernsteuerung ein, verbinde sie über USB mit deinem Telefon, stelle sicher, dass du den Modus "USB Storage" (USB-Speicher) an deiner Fernsteuerung auswählst, und übertrage die Datei mit dem Dateimanager deines Telefons in den Ordner `SCRIPTS/TOOLS`. 

**Note:** Du musst alle vorherigen Versionen des elrs.lua-Skripts (z. B. elrs_v2.lua, elrs_v3.lua usw.) von der SD-Karte deiner Fernsteuerung löschen, bevor du das neue Skript verwendest.

## What if a flash fails and my device becomes unresponsive?
Wenn dein Gerät nach einem fehlgeschlagenen Flash-Vorgang nicht mehr reagiert, kannst du es ganz einfach wiederherstellen:
1. Halte die BOOT-Taste am Gerät gedrückt, während du es über USB anschließt, um in den Bootloader-Modus zu wechseln.
2. Verwende einen Computer und den ELRS Web Flasher, um das Gerät über eine kabelgebundene USB/UART-Verbindung neu zu flashen.
3. Bei WLAN-fähigen Geräten kannst du auch die BOOT-Taste gedrückt halten 

**Note:** Auf dem Reiter „Resources“ gibt es einen Videolink, der zeigt, wie das geht.

## Can I save the firmware file to my phone without flashing it?
Ja. Indem du in die **Settings** gehst und den **Expert Mode** aktivierst, schaltest du die Möglichkeit frei, die zusammengestellte Firmware-Binärdatei direkt im lokalen Speicher deines Mobilgeräts zu speichern, anstatt sie sofort Over-The-Air (OTA) zu flashen.

Dies ist besonders nützlich, wenn du das Gerät manuell mit einem dedizierten Hardware-Programmierer (wie einem STLink- oder FTDI-Adapter) flashen möchtest.

## I am getting a "Target Mismatch" error. What should I do?
Ein Fehler bezüglich einer Zielgruppen-Nichtübereinstimmung (Target Mismatch) tritt auf, wenn das in der App ausgewählte Hardware-Ziel nicht mit dem Ziel der Firmware übereinstimmt, die derzeit auf dem Gerät ausgeführt wird.

Um versehentliche Schäden zu vermeiden, warnt dich die App, wenn eine Nichtübereinstimmung erkannt wird. Wenn du dir jedoch sicher bist, dass das ausgewählte Ziel korrekt ist (z. B. wenn du ein Gerät auf eine andere Firmware-Variante umstellst oder einen vorherigen falschen Flash-Vorgang korrigierst), kannst du im Dialogfeld zur Nichtübereinstimmung auf **FORCE FLASH** tippen, um die Überprüfung zu umgehen und mit dem Flash fortzufahren.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->