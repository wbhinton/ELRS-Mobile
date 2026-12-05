---
title: "Benutzerhandbuch"
slug: de/user_guide
sidebar:
  order: 1
---

ELRS Mobile flasht und konfiguriert ExpressLRS-Empfänger (RX) und -Sender (TX) direkt vom Smartphone über WLAN – ganz ohne Laptop und ohne Internetverbindung auf dem Flugfeld. Die App funktioniert mit ESP-basierter Hardware (ESP8285, ESP32, ESP32-C3, ESP32-S3) sowie den ExpressLRS-Firmwareversionen 3.3.x und 4.x. Darüber hinaus lassen sich auch ExpressLRS Backpacks flashen: TX, VRx, Timer und AAT. Unter [Unterstützte Hardware](/supported_hardware) finden Sie alle kompatiblen Geräte.

Der Arbeitsablauf ist zweigeteilt: Firmware herunterladen, solange Internet verfügbar ist, und anschließend überall flashen.

---

## Installation

| Plattform | Bezugsquelle |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone und iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android (ohne Google Play) | [Direkter APK-Download](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases) oder [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Die Store-Versionen aktualisieren sich automatisch über Google Play und den App Store. Die direkt heruntergeladene APK sucht einmal täglich nach einer neuen Version und bietet diese zum Download an. Sie können außerdem jederzeit manuell unter **Einstellungen → Über & Rechtliches → Nach Updates suchen** nachsehen, eine Version überspringen oder sich später erinnern lassen. Ihre Einstellungen und Profile bleiben bei der Installation eines Updates erhalten.

Möchten Sie neue Funktionen vorab ausprobieren? Treten Sie der [Google Play Beta](https://play.google.com/apps/testing/io.datarx.elrsmobile) oder der [TestFlight Beta](https://testflight.apple.com/join/jwU1WrpX) bei.

Beim ersten Start zeigt die App einen kurzen Haftungsausschluss. Das Flashen von Firmware birgt stets ein gewisses Risiko für Ihre Hardware; akzeptieren Sie diesen Hinweis, um fortzufahren.

---

## Schnellstart: Das erste Gerät flashen

### Schritt 1: Firmware herunterladen (zu Hause)

1. Öffnen Sie auf dem Dashboard den **Firmware Manager**.
2. Tippen Sie auf das Download-Symbol neben der gewünschten ExpressLRS-Version. Es werden nur Versionen ab 3.3.0 aufgelistet, da diese als erste die vereinheitlichte Firmware unterstützen, auf der ELRS Mobile aufbaut.
3. Nach Abschluss des Downloads wird die Version als **Bereit für Offline-Nutzung** angezeigt. Die Firmware sowie die benötigten Hardwaredefinitionen sind nun auf Ihrem Telefon gespeichert.

Laden Sie Firmware über Ihr heimisches WLAN oder mobile Daten herunter. Der Download ist nicht möglich, während Ihr Telefon mit dem WLAN-Hotspot eines Empfängers oder Senders verbunden ist, da dieses Netzwerk keinen Internetzugang hat.

Der Firmware Manager verfügt über zwei Registerkarten: **RX/TX** für Empfänger- und Sender-Firmware sowie **Backpack** für [Backpack-Firmware](#ein-backpack-flashen). Die Kopfzeile zeigt an, wie viele Versionen Sie im Rahmen Ihres Limits gespeichert haben. Das Limit gilt für jede Registerkarte separat, sodass das Herunterladen einer Backpack-Version niemals Empfänger-Firmware löscht. Sie können diesen Wert unter **Einstellungen → App & Speicher → Max. zwischengespeicherte Versionen** anpassen und nicht mehr benötigte Versionen löschen.

### Schritt 2: Mit dem Gerät verbinden

1. Schalten Sie Ihren Empfänger oder Sender ein und warten Sie, bis dessen WLAN-Hotspot gestartet wird. Standardmäßig geschieht dies 60 Sekunden nach dem Einschalten, falls noch keine Verbindung zum Partnergerät hergestellt wurde. Sender können das WLAN zudem über das ExpressLRS-Lua-Skript auf Ihrer Fernsteuerung starten.
2. Verbinden Sie Ihr Telefon mit dem Netzwerk **ExpressLRS RX** oder **ExpressLRS TX**. Das Passwort lautet `expresslrs`.
3. Öffnen Sie ELRS Mobile. Das Dashboard findet das Gerät automatisch und zeigt dessen Produktnamen, Firmware-Version, Target und Frequenzregion an.

Falls das Dashboard **Kein Gerät gefunden** anzeigt, tippen Sie auf **Wiederholen**. Wenn sich Ihr Gerät in einem anderen Netzwerk befindet (z. B. verbunden mit Ihrem Heim-WLAN), tippen Sie auf das Zahnrad-Symbol auf der Gerätekarte und geben Sie dessen IP-Adresse ein.

Geräte mit Firmware älter als Version 3.1 werden ebenfalls erkannt, sodass Sie diese auf eine aktuelle Version aktualisieren können.

### Schritt 3: Flashen

1. Tippen Sie auf dem Dashboard auf **Gerät flashen**.
2. Überprüfen Sie das Target. Soweit möglich, wählt die App automatisch das zum verbundenen Gerät passende Target voraus; andernfalls wählen Sie Gerätetyp, Gerätehersteller, Region & Frequenz sowie das Gerätetarget manuell aus.
3. Wählen Sie die Firmware-Version. Heruntergeladene Versionen sind mit **(Zwischengespeichert)** gekennzeichnet. Benötigt die Hardware eine neuere Version als die auf Ihrem Gerät vorhandene, weist die App darauf hin und bietet den Download einer kompatiblen Version an.
4. Überprüfen Sie die Firmware-Optionen: Flash-Profil, Binding-Phrase, WLAN-Netzwerk und -Passwort, Frequenzregion sowie das WLAN-Auto-Ein-Intervall.
5. Tippen Sie auf **Flashen**.

Der Fortschrittsbalken begleitet jeden Schritt: Suchen und Entpacken der heruntergeladenen Firmware, Kompilieren mit Ihren Einstellungen, Hochladen sowie **Schreibe auf Gerät – Bitte warten**, während das Gerät die Aktualisierung installiert und neu startet. Nach der Bestätigung durch das Gerät erscheint die Meldung **Flashing erfolgreich! Gerät startet neu**, und das Dashboard verbindet sich automatisch wieder, sobald das Gerät betriebsbereit ist.

---

## Ein Backpack flashen

Ein ExpressLRS Backpack ist ein eigenständiger WLAN-Chip mit eigener Firmware, der zusammen mit einem Sender, einer Videobrille, einem Race-Timer oder einem Antennentracker betrieben wird. ELRS Mobile flasht alle vier Typen über den eigenen WLAN-Hotspot des Backpacks im Offline-Modus auf dieselbe Weise wie Empfänger:

| Backpack-Typ | Zu finden in |
| :--- | :--- |
| TX Backpack | Fernsteuerungen und TX-Modulen |
| VRx Backpack | FPV-Brillen und Videoempfängern wie z. B. HDZero Goggles |
| Timer Backpack | RotorHazard Race-Timern |
| AAT Backpack | Antennentrackern |

Unterstützt werden Backpack-Releases ab Version 1.5.0.

### Schritt 1: Backpack-Firmware herunterladen (zu Hause)

Öffnen Sie im **Firmware Manager** den Reiter **Backpack** und tippen Sie auf das Download-Symbol neben dem gewünschten Backpack-Release.

### Schritt 2: Das WLAN des Backpacks starten

Jeder Backpack-Typ startet seinen Hotspot auf andere Weise. Die App zeigt Ihnen diese Schritte ebenfalls an: Wechseln Sie auf dem Flash-Bildschirm zu **Backpack**, wählen Sie Ihren **Backpack-Typ** aus und tippen Sie auf **Wie verbinde ich mich mit meinem Backpack?**

- **TX Backpack:** Schalten Sie Ihre Fernsteuerung mit installiertem TX-Modul ein. Öffnen Sie im ExpressLRS-Lua-Skript den Bereich **WiFi Connectivity** und wählen Sie **Enable Backpack WiFi**. Verbinden Sie sich mit **ExpressLRS TX Backpack**.
- **VRx Backpack:** Schalten Sie die Videobrille oder den Videoempfänger sowie die Fernsteuerung ein, an deren TX das Gerät gebunden ist. Öffnen Sie im Lua-Skript **WiFi Connectivity** und wählen Sie **Enable VRx WiFi**. Verbinden Sie sich mit **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Schalten Sie den Timer ein, öffnen Sie die ExpressLRS Backpack-Plugin-Einstellungen in RotorHazard und wählen Sie **Start Backpack WiFi**. Verbinden Sie sich mit **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Schalten Sie den Tracker ein und drücken Sie die Taste am AAT Backpack einmal. Auf dessen Bildschirm wird „Wifi mode“ angezeigt. Verbinden Sie sich mit **ExpressLRS AAT Backpack**.

Das Passwort lautet `expresslrs`. Kehren Sie zu ELRS Mobile zurück: Die App erkennt das Backpack automatisch und das Dashboard zeigt an, dass ein Backpack verbunden ist.

:::caution[TX Backpack: Mit dem Netzwerk des Backpacks verbinden]
Ein Sender kann zwei Hotspots starten. **ExpressLRS TX** gehört zum Sender selbst und kann das Backpack nicht aktualisieren – verbinden Sie sich stattdessen mit **ExpressLRS TX Backpack**.
:::

### Schritt 3: Flashen

1. Tippen Sie auf dem Dashboard auf **Gerät flashen**. Der Schalter **RX/TX | Backpack** oben im Bildschirm steht auf **Backpack**, sobald ein Backpack verbunden ist.
2. Wählen Sie Backpack-Typ, Hersteller und Produkt aus. Wenn die App erkennen kann, welches Backpack verbunden ist, werden diese Felder automatisch ausgefüllt.
3. Wählen Sie eine heruntergeladene Backpack-Version aus.
4. Überprüfen Sie die Optionen. Ihre Binding-Phrase, das WLAN-Netzwerk und -Passwort sowie das WLAN-Auto-Ein-Intervall aus dem aktiven Flash-Profil werden genau wie beim ExpressLRS Web Flasher in die Backpack-Firmware integriert.
5. Tippen Sie auf **Flashen** und warten Sie die Bestätigung ab, bevor Sie das Gerät ausschalten.

---

## Sicherheitsüberprüfungen

Die App überprüft Ihre Einstellungen vor dem Flashen und bricht ab, falls etwas fehlerhaft erscheint.

:::danger[Inkompatibler Chip]
Firmware für einen bestimmten Chip kann niemals auf einem anderen Chip ausgeführt werden (z. B. ESP32-Firmware auf einem ESP8285-Empfänger). Die App blockiert den Flashvorgang und zeigt an, für welchen Chip die jeweilige Firmware bestimmt ist. Wählen Sie ein Target aus, das zum Chip Ihres Geräts passt.
:::

:::caution[Target-Fehlanpassung]
Wenn das ausgewählte Target nicht mit dem vom Gerät gemeldeten Produkt übereinstimmt, wird **Target Mismatch** angezeigt. Überprüfen Sie zunächst Ihre Auswahl. Wenn Sie sicher sind, dass diese korrekt ist (z. B. bei der Wiederherstellung nach einem fehlerhaften Flash oder beim Wechsel zu einer neueren Target-Definition), tippen Sie auf **Erzwungenes Flashen** (Force Flash).
:::

:::danger[Backpack- oder Empfänger-Firmware auf dem falschen Gerät]
Backpack-Firmware würde einen Empfänger oder Sender unbrauchbar machen, und umgekehrt gilt dasselbe für ein Backpack. Die App erkennt den angeschlossenen Gerätetyp sowie den Backpack-Typ und blockiert Firmware, die für andere Geräte bestimmt ist. Verbinden Sie sich mit dem Hotspot des korrekten Geräts oder ändern Sie die Einstellung **RX/TX | Backpack**.
:::

:::note[Backpack mit Werksfirmware]
Viele Backpacks mit Werksfirmware melden einen eigenen Target-Namen (z. B. meldet sich ein RadioMaster Pocket als `DUPLETX_TX_BACKPACK`). Wenn die App den Namen nicht erkennt, wird dies anstelle einer Fehlanpassungs-Warnung erläutert und Sie werden gebeten, Ihre Hardware vor dem Flashen zu bestätigen.
:::

:::note[Keine Binding-Phrase]
Das Flashen ohne Binding-Phrase ist möglich, allerdings verbindet sich das Gerät danach nur mit der Standard-Binding-Phrase (leer). Die App fordert Sie vor dem Fortfahren zu einer Bestätigung auf.
:::

:::caution[Flash nicht bestätigt]
Falls das Gerät die Verbindung trennt, bevor es den erfolgreichen Flashvorgang bestätigen kann (Stromausfall, Neustart oder Verbindungsabbruch des WLANs), kann die App nicht feststellen, ob das Update abgeschlossen wurde. In diesem Fall wird eine gelbe Warnung anstelle einer Erfolgsmeldung angezeigt. Stellen Sie die Verbindung wieder her und überprüfen Sie die Firmware-Version auf dem Dashboard; sollte diese unverändert sein, führen Sie den Flashvorgang erneut durch.
:::

---

## Flash-Profile

Ein Flash-Profil speichert eine Binding-Phrase, das Heim-WLAN samt Passwort, Standard-Frequenzregionen sowie das WLAN-Auto-Ein-Intervall unter einem Namen. Nutzen Sie ein Profil pro Modellflotte oder Funkeinstellung und wechseln Sie mit nur einem Tippen zwischen ihnen.

Verwalten Sie Ihre Profile unter **Einstellungen → Profile & Netzwerk**:

- **Hinzufügen:** Tippen Sie auf **+**, geben Sie einen Namen ein und tippen Sie auf **Hinzufügen**.
- **Wechseln:** Wählen Sie ein Profil aus der Liste **Flash-Profil** aus. Diese Option ist auch direkt auf dem Flash-Bildschirm verfügbar.
- **Bearbeiten:** Ändern Sie ein beliebiges Feld; das aktive Profil wird automatisch gespeichert.
- **Löschen:** Wählen Sie das Profil aus und tippen Sie auf das Löschen-Symbol. Es muss stets mindestens ein Profil erhalten bleiben.

Binding-WLAN-Passwörter und Binding-Phrasen werden im verschlüsselten sicheren Speicher Ihres Telefons abgelegt.

---

## Gerätekonfiguration

Tippen Sie auf dem Dashboard auf **Gerätekonfiguration**, um die internen ExpressLRS-Einstellungen des verbundenen Geräts direkt in der App zu öffnen. Nutzen Sie diese Ansicht, um WLAN- und Bindungseinstellungen, Modell-Matching, serielles Protokoll, PWM-Ausgangszuordnung und weitere Geräteoptionen anzupassen. Die App stellt sicher, dass diese Ansicht stets fest mit Ihrem Gerät verbunden bleibt.

---

## Einstellungen

| Bereich | Funktion |
| :--- | :--- |
| Profile & Netzwerk | Flash-Profile, Binding-Phrase, Heim-WLAN und -Passwort, Standard-Frequenzregionen für 2,4 GHz und Sub-GHz |
| App & Speicher | Max. zwischengespeicherte Versionen (separat gezählt für RX/TX- und Backpack-Firmware), Firmware Manager, Firmware-Cache leeren, App-Sprache, anonyme Nutzungsanalysen (standardmäßig aktiv; deaktivierbar über **Analysen teilen**) |
| Erweitert & Debuggen | Expertenmodus und dessen Werkzeuge (siehe unten) |
| Über & Rechtliches | App-Version, rechtliche Hinweise und Lizenz, Unterstützung der Entwicklung sowie **Nach Updates suchen** (in der direkt heruntergeladenen APK) |

Ändern Sie die Sprache der App entweder über die Einstellungen oder über die Sprachschaltfläche in der oberen Leiste. ELRS Mobile ist in 18 Sprachen verfügbar.

---

## Expertenmodus

Aktivieren Sie **Einstellungen → Erweitert & Debuggen → Expertenmodus**, um folgende Funktionen freizuschalten:

- **STM32-Targets.** Ältere Hardware auf Basis von STM32 kann nicht über WLAN geflasht werden, und dies wird erst ab ExpressLRS 3.3.x unterstützt. Die App kompiliert die Firmware mit Ihren Einstellungen, sodass Sie diese von einem PC aus mittels STLink oder Betaflight-Passthrough flashen können.
- **Binärdatei herunterladen.** Speichern Sie die kompilierte Firmware-Datei, anstatt sie direkt zu flashen – nützlich für manuelle Flashvorgänge oder Analysen.
- **ELRS-Lua-Skript exportieren.** Speichern Sie die Datei `elrs.lua` für EdgeTX- und OpenTX-Sender.
- **Debug-Bericht senden.** Senden Sie Geräteinformationen und App-Protokolle, um bei der Fehlerbehebung zu helfen. Binding-Phrasen und WLAN-Passwörter sind in diesen Berichten niemals enthalten.

---

## Fehlerbehebung

**Das Dashboard kann mein Gerät nicht finden.** Stellen Sie sicher, dass Ihr Telefon noch mit dem WLAN-Netzwerk des Geräts verbunden ist; einige Smartphones trennen die Verbindung zu Netzwerken ohne Internetzugang. Unter Android hält ELRS Mobile den Datenverkehr auch ohne Internet auf diesem WLAN-Reiter aktiv. Tippen Sie auf **Wiederholen** oder geben Sie die IP-Adresse über das Zahnrad-Symbol ein (`10.0.0.1` im Hotspot des Geräts).

**Mein Backpack wird nicht gefunden.** Überprüfen Sie, ob Ihr Telefon mit dem Netzwerk des Backpacks verbunden ist (z. B. **ExpressLRS TX Backpack** statt **ExpressLRS TX**) und ob das WLAN des Backpacks noch eingeschaltet ist. Sollte es zu einer Zeitüberschreitung gekommen sein, starten Sie das WLAN wie unter [Ein Backpack flashen](#ein-backpack-flashen) beschrieben erneut.

**Ich kann keine Firmware herunterladen.** Trennen Sie die Verbindung zum Geräte-Hotspot und nutzen Sie ein Netzwerk mit Internetverbindung.

**Mein Gerät reagiert nach einem fehlgeschlagenen Flash nicht mehr.** Halten Sie beim Einstecken über USB die BOOT-Taste gedrückt, um den Bootloader-Modus zu aktivieren, und flashen Sie das Gerät anschließend erneut mit dem [ExpressLRS Web Flasher](https://expresslrs.org/flasher). WLAN-fähige Geräte lassen sich zudem wiederherstellen, indem die BOOT-Taste 60 Sekunden lang gedrückt gehalten wird, um den WLAN-Hotspot zu starten. Der in die App integrierte **Hilfe & Support**-Bildschirm enthält diese Schritte, eine FAQ sowie Links zum ExpressLRS-Discord.

**Meine Profile sind nach einem Update verschwunden.** Ein direktes Update von Version v1.0.43 oder älter auf v1.0.45 oder neuer kann gespeicherte Profile, Binding-Phrasen und WLAN-Einstellungen aufgrund einer Speicher-Aktualisierung nicht übernehmen. Die App weist Sie einmalig darauf hin; geben Sie die Daten in den Einstellungen einfach erneut ein.

---

Entwickler können die von ELRS Mobile erstellte Firmware mit den [Firmware-Validierungswerkzeugen](/firmware-validation) überprüfen.

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->