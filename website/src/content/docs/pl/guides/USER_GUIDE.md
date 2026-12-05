---
title: "Przewodnik użytkownika"
slug: pl/user_guide
sidebar:
  order: 1
---

ELRS Mobile umożliwia wgrywanie oprogramowania i konfigurację odbiorników (RX) oraz nadajników (TX) ExpressLRS bezpośrednio z telefonu przez sieć Wi-Fi, bez użycia laptopa i bez dostępu do internetu w terenie. Działa z urządzeniami opartymi na układach ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) oraz oprogramowaniem ExpressLRS w wersjach 3.3.x i 4.x. Umożliwia również aktualizację plecaków ExpressLRS (Backpacks): TX, VRx, Timer oraz AAT. Zobacz stronę [Obsługiwany sprzęt](/supported_hardware), aby sprawdzić wszystkie kompatybilne urządzenia.

Cały proces składa się z dwóch etapów: pobrania oprogramowania, gdy masz dostęp do internetu, oraz flashowania w dowolnym miejscu.

---

## Instalacja

| Platforma | Gdzie pobrać |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone i iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, bez Google Play | [Bezpośrednie pobranie pliku APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [Wydania na GitHubie](https://github.com/wbhinton/ELRS-Mobile/releases) lub [Sklep GitHub](https://github.com/OpenHub-Store/Github-Store) |

Wersje ze sklepów aktualizują się automatycznie poprzez Google Play oraz App Store. Wersja pobrana bezpośrednio jako plik APK sprawdza dostępność nowych aktualizacji raz dziennie i proponuje ich pobranie; możesz też sprawdzić je w dowolnym momencie, przechodząc do **Ustawienia → Informacje i zasady prawne → Sprawdź aktualizacje**, pominąć daną wersję lub ustawić przypomnienie na później. Twoje ustawienia i profile zostają zachowane podczas instalacji aktualizacji.

Chcesz wcześnie wypróbować nowe funkcje? Dołącz do [testów beta w Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) lub [testów beta w TestFlight](https://testflight.apple.com/join/jwU1WrpX).

Przy pierwszym uruchomieniu aplikacja wyświetla krótką informację o wyłączeniu odpowiedzialności (disclaimer). Wgrywanie oprogramowania zawsze wiąże się z pewnym ryzykiem dla sprzętu – zaakceptuj ją, aby kontynuować.

---

## Szybki start: flashowanie pierwszego urządzenia

### Krok 1: Pobierz oprogramowanie (w domu)

1. Na pulpicie (Dashboard) otwórz **Menedżer oprogramowania** (Firmware Manager).
2. Stuknij ikonę pobierania obok wybranej wersji ExpressLRS. Wyświetlane są wyłącznie wersje 3.3.0 i nowsze: to pierwsze wersje ze zunifikowanym oprogramowaniem, na którym opiera się aplikacja ELRS Mobile.
3. Po zakończeniu pobierania przy wersji pojawi się komunikat **Gotowe do użytku offline** (Ready for offline use). Oprogramowanie oraz niezbędne definicje sprzętowe są teraz zapisane w Twoim telefonie.

Pobierz oprogramowanie, korzystając z domowej sieci Wi-Fi lub transmisji danych komórkowych. Nie możesz pobierać plików, gdy Twój telefon jest połączony z hotspotem Wi-Fi odbiornika lub nadajnika, ponieważ ta sieć nie ma dostępu do internetu.

Menedżer oprogramowania posiada dwie zakłady: **RX/TX** dla oprogramowania odbiorników i nadajników oraz **Backpack** dla [oprogramowania plecaków](#flashing-plecaka-backpack). Nagłówek informuje, ile wersji zapisano w pamięci w ramach wybranego limitu. Limit dotyczy każdej zakładki osobno, więc pobranie wydania dla plecaka nigdy nie powoduje usunięcia oprogramowania odbiornika. Możesz to zmienić w sekcji **Ustawienia → Aplikacja i pamięć masowa → Maks. zbuforowane wersje** oraz usuwać wersje, których już nie potrzebujesz.

### Krok 2: Połącz się z urządzeniem

1. Włącz odbiornik lub nadajnik i poczekaj, aż uruchomi swój hotspot Wi-Fi. Domyślnie dzieje się to 60 sekund po włączeniu, jeśli urządzenie nie połączyło się ze swoją parą. Nadajniki mogą również uruchomić sieć Wi-Fi za pomocą skryptu Lua ExpressLRS w Twojej aparaturze.
2. W telefonie połącz się z siecią **ExpressLRS RX** lub **ExpressLRS TX**. Hasło to `expresslrs`.
3. Otwórz aplikację ELRS Mobile. Pulpit automatycznie wykryje urządzenie i wyświetli jego nazwę, wersję oprogramowania, profil docelowy (target) oraz domenę regulacyjną.

Jeśli na pulpicie pojawi się komunikat **Nie znaleziono urządzenia** (No Device Found), stuknij **Ponów** (Retry). Jeśli Twoje urządzenie znajduje się w innej sieci (na przykład jest połączone z domowym Wi-Fi), stuknij ikonę koła zębatego na kafelku urządzenia i wpisz jego adres IP.

Urządzenia działające na oprogramowaniu starszym niż wersja 3.1 również są wykrywane, co pozwala na ich aktualizację do bieżącego wydania.

### Krok 3: Flashowanie

1. Na pulpicie stuknij **Sflashuj urządzenie** (Flash Device).
2. Sprawdź profil docelowy (target). Aplikacja automatycznie wybiera cel odpowiadający podłączonemu urządzeniu, o ile to możliwe; w przeciwnym razie wybierz Typ urządzenia (Device Type), Producenta urządzenia (Device Vendor), Normy i częstotliwość (Regulatory & Frequency) oraz Cel urządzenia (Device Target).
3. Wybierz wersję oprogramowania. Pobrane wcześniej wersje są oznaczone jako **(Zbuforowane / Cached)**. Jeśli sprzęt wymaga nowszej wersji niż ta, którą posiadasz, aplikacja poinformuje Cię o tym i zaoferuje pobranie kompatybilnego pliku.
4. Sprawdź opcje oprogramowania: profil flashowania, frazę powiązania (binding phrase), sieć Wi-Fi i hasło, domenę regulacyjną oraz interwał automatycznego włączania Wi-Fi.
5. Stuknij **Flash**.

Pasek postępu pokazuje kolejne etapy: lokalizowanie i rozpakowywanie pobranego oprogramowania, kompilowanie go z Twoimi ustawieniami, przesyłanie oraz komunikat **Zapisywanie w urządzeniu — Proszę czekać** (Writing to Device — Please Wait), podczas gdy urządzenie instaluje aktualizację i uruchamia się ponownie. Po potwierdzeniu przez urządzenie zobaczysz komunikat **Flashowanie powiodło się! Urządzenie uruchamia się ponownie** (Flashing Successful! Device is rebooting), a pulpit połączy się ponownie, gdy urządzenie będzie gotowe.

---

## Flashing plecaka (Backpack)

Plecaki ExpressLRS (Backpack) to osobne układy Wi-Fi działające obok nadajnika, gogli, systemu pomiaru czasu wyścigów (race timer) lub trackera antenowego, posiadające własne oprogramowanie. ELRS Mobile umożliwia aktualizację wszystkich czterech typów za pośrednictwem dedykowanego hotspotu Wi-Fi plecaka w trybie offline, w taki sam sposób, jak odbiorniki:

| Typ plecaka | Gdzie występuje |
| :--- | :--- |
| TX Backpack | Aparatury RC i moduły TX |
| VRx Backpack | Gogle FPV i odbiorniki wideo, np. gogle HDZero |
| Timer Backpack | Systemy pomiaru czasu RotorHazard |
| AAT Backpack | Tracker antenowy (Antenna Trackers) |

Obsługiwane są wydania Backpack w wersji 1.5.0 i nowsze.

### Krok 1: Pobierz oprogramowanie plecaka (w domu)

W **Menedżerze oprogramowania** otwórz zakładkę **Backpack** i stuknij ikonę pobierania obok wybranego wydania.

### Krok 2: Uruchom sieć Wi-Fi plecaka

Każdy typ plecaka uruchamia swój hotspot w inny sposób. Aplikacja również wyświetla te instrukcje: na ekranie flashowania przełącz na **Backpack**, wybierz **Typ plecaka** i stuknij **Jak połączyć się z plecakiem?** (How do I connect to my Backpack?)

- **TX Backpack:** Włącz aparaturę z zainstalowanym modułem TX. W skrypcie Lua ExpressLRS otwórz **WiFi Connectivity** i wybierz **Enable Backpack WiFi**. Połącz się z siecią **ExpressLRS TX Backpack**.
- **VRx Backpack:** Włącz gogle lub odbiornik wideo oraz aparaturę, z której nadajnikiem są powiązane. W skrypcie Lua otwórz **WiFi Connectivity** i wybierz **Enable VRx WiFi**. Połącz się z siecią **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Przy włączonym systemie pomiaru czasu otwórz ustawienia wtyczki ExpressLRS Backpack w programie RotorHazard i wybierz **Start Backpack WiFi**. Połącz się z siecią **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Włącz tracker i naciśnij raz przycisk na plecaku AAT. Na jego ekranie pojawi się napis „Wifi mode”. Połącz się z siecią **ExpressLRS AAT Backpack**.

Hasło to `expresslrs`. Wróć do aplikacji ELRS Mobile: automatycznie wykryje ona plecak, a na pulpicie pojawi się informacja o jego podłączeniu.

:::caution[TX Backpack: połącz się z siecią plecaka]
Nadajnik może uruchomić dwa hotspoty. **ExpressLRS TX** należy do samego nadajnika i nie służy do aktualizacji plecaka; musisz połączyć się z siecią **ExpressLRS TX Backpack**.
:::

### Krok 3: Flashowanie

1. Na pulpicie stuknij **Sflashuj urządzenie** (Flash Device). Przełącznik **RX/TX | Backpack** u góry zostanie automatycznie ustawiony na **Backpack**, gdy wykryto podłączony plecak.
2. Wybierz typ, producenta i model plecaka. Jeśli aplikacja potrafi określić, jaki plecak jest podłączony, pola te zostaną wypełnione automatycznie.
3. Wybierz pobraną wersję oprogramowania plecaka.
4. Sprawdź opcje. Twoja fraza powiązania (binding phrase), sieć Wi-Fi i hasło oraz interwał automatycznego włączania Wi-Fi z aktywnego profilu flashowania zostaną wbudowane w oprogramowanie plecaka, tak jak w przypadku narzędzia ExpressLRS Web Flasher.
5. Stuknij **Flash** i poczekaj na komunikat potwierdzenia przed odłączeniem zasilania.

---

## Kontrole bezpieczeństwa

Aplikacja sprawdza wybrane opcje przed rozpoczęciem flashowania i przerywa proces, jeśli wykryje nieprawidłowości.

:::danger[Nekompatybilny układ]
Oprogramowanie przeznaczone dla jednego układu nie może działać na innym (np. oprogramowanie ESP32 na odbiorniku ESP8285). Aplikacja blokuje proces flashowania i informuje, z jakim układem mamy do czynienia. Wybierz odpowiedni profil docelowy dla układu w swoim urządzeniu.
:::

:::caution[Niedopasowanie celu (Target Mismatch)]
Jeśli wybrany cel nie odpowiada modelowi zgłaszanemu przez urządzenie, zobaczysz ostrzeżenie o **Niedopasowaniu celu**. Najpierw sprawdź swój wybór. Jeśli masz pewność, że jest poprawny (np. podczas ratowania urządzenia po nieudanym flashowaniu lub przechodzeniu na nowszą definicję celu), stuknij **Wymuś flashowanie** (Force Flash).
:::

:::danger[Oprogramowanie plecaka lub odbiornika na niewłaściwym urządzeniu]
Oprogramowanie plecaka unieruchomi odbiornik lub nadajnik, a oprogramowanie odbiornika/nadajnika zrobi to samo z plecakiem. Aplikacja rozpoznaje podłączony rodzaj urządzenia oraz typ plecaka i blokuje oprogramowanie przeznaczone do innych celów. Połącz się z hotspotem właściwego urządzenia lub zmień ustawienie przełącznika **RX/TX | Backpack**.
:::

:::note[Plecak z fabrycznym oprogramowaniem]
Wiele plecaków działających nadal na fabrycznym oprogramowaniu zgłasza własną nazwę celu (np. RadioMaster Pocket zgłasza `DUPLETX_TX_BACKPACK`). Gdy aplikacja nie rozpoznaje nazwy, wyjaśnia to zamiast ostrzegać o niedopasowaniu i prosi o potwierdzenie typu sprzętu przed rozpoczęciem flashowania.
:::

:::note[Brak frazy powiązania]
Flashowanie bez podania frazy powiązania jest możliwe, jednak urządzenie będzie parować się wyłącznie przy użyciu domyślnej (pustej) frazy. Aplikacja wyświetli zapytanie przed kontynuowaniem.
:::

:::caution[Brak potwierdzenia flashowania]
Jeśli urządzenie rozłączy się przed potwierdzeniem zakończenia procesu (straciło zasilanie, uruchomiło się ponownie lub zerwało się połączenie Wi-Fi), aplikacja nie może stwierdzić, czy aktualizacja się powiodła. Zamiast komunikatu o sukcesie pojawi się pomarańczowe ostrzeżenie. Połącz się ponownie i sprawdź wersję oprogramowania na pulpicie; jeśli się nie zmieniła, przeprowadź flashowanie ponownie.
:::

---

## Profile flashowania

Profil flashowania pozwala zapisać pod jedną nazwą frazę powiązania (binding phrase), domową sieć Wi-Fi i hasło, domyślne domeny regulacyjne oraz interwał automatycznego włączania Wi-Fi. Używaj jednego profilu dla danej floty modeli lub konfiguracji aparatury i przełączaj się między nimi jednym dotknięciem.

Zarządzaj profilami w sekcji **Ustawienia → Profile i sieć**:

- **Dodaj:** stuknij **+**, wpisz nazwę i stuknij **Dodaj**.
- **Przełącz:** wybierz profil z listy **Profil flashowania** (Flashing Profile). Opcja ta jest również dostępna bezpośrednio na ekranie flashowania.
- **Edytuj:** zmień dowolne pole; aktywny profil zapisuje się automatycznie.
- **Usuń:** zaznacz profil i stuknij ikonę usuwania. W aplikacji musi zawsze pozostać co najmniej jeden profil.

Frazy powiązania oraz hasła do sieci Wi-Fi są przechowywane w zaszyfrowanej, bezpiecznej pamięci Twojego telefonu.

---

## Konfiguracja urządzenia

Na pulpicie stuknij **Konfiguracja urządzenia** (Device Config), aby otworzyć wewnątrz aplikacji dedykowaną stronę ustawień ExpressLRS podłączonego urządzenia. Użyj jej, aby zmienić ustawienia Wi-Fi i powiązania (binding), dopasowanie modelu (model match), protokół szeregowy, mapowanie wyjść PWM oraz inne opcje urządzenia. Aplikacja utrzymuje stronę zablokowaną dla Twojego urządzenia.

---

## Ustawienia

| Sekcja | Co się tam znajduje |
| :--- | :--- |
| Profile i sieć | Profile flashowania, fraza powiązania, domowa sieć Wi-Fi i hasło, domyślne domeny regulacyjne 2,4 GHz i sub-GHz |
| Aplikacja i pamięć masowa | Maksymalna liczba zbuforowanych wersji (liczona osobno dla oprogramowania RX/TX oraz Backpack), Menedżer oprogramowania, czyszczenie pamięci podręcznej oprogramowania, język aplikacji, anonimowe statystyki użycia (włączone domyślnie; można wyłączyć za pomocą opcji **Udostępniaj statystyki**) |
| Zaawansowane i debugowanie | Tryb ekspercki i powiązane narzędzia (poniżej) |
| Informacje i zasady prawne | Wersja aplikacji, informacje prawne i licencja, wsparcie rozwoju projektu oraz opcja **Sprawdź aktualizacje** w wersji APK pobranej bezpośrednio |

Zmień język aplikacji w Ustawieniach lub za pomocą przycisku wyboru języka na górnym pasku. Aplikacja ELRS Mobile jest dostępna w 18 językach.

---

## Tryb ekspercki

Włącz opcję **Ustawienia → Zaawansowane i debugowanie → Tryb ekspercki**, aby odblokować:

- **Cele STM32 (STM32 targets).** Starszy sprzęt oparty na układach STM32 nie może być flashowany przez sieć Wi-Fi, a jego obsługa jest wspierana wyłącznie od wersji ExpressLRS 3.3.x. Aplikacja kompiluje oprogramowanie z Twoimi ustawieniami, dzięki czemu możesz je wgrać z poziomu komputera PC za pomocą programatora STLink lub funkcji passthrough w Betaflight.
- **Pobierz plik binarny.** Zapisz skompilowany plik oprogramowania zamiast go wgrywać – przydatne do ręcznego flashowania lub weryfikacji.
- **Eksportuj skrypt Lua ELRS.** Zapisz plik `elrs.lua` dla aparatur działających pod kontrolą systemów EdgeTX i OpenTX.
- **Wyślij raport debugowania.** Wyślij informacje o urządzeniu oraz logi aplikacji, aby pomóc w naprawieniu błędu. Frazy powiązania i hasła do Wi-Fi nigdy nie są dołączane do raportu.

---

## Rozwiązywanie problemów

**Pulpit nie może znaleźć mojego urządzenia.** Upewnij się, że Twój telefon nadal jest połączony z siecią Wi-Fi urządzenia – niektóre telefony automatycznie rozłączają się z sieciami, które nie mają dostępu do internetu. W systemie Android aplikacja ELRS Mobile utrzymuje ruch sieciowy w tej sieci Wi-Fi nawet pomimo braku internetu. Stuknij **Ponów** lub wpisz adres IP z ikony koła zębatego (`10.0.0.1` w hotspotcie samego urządzenia).

**Mój plecak nie został znaleziony.** Sprawdź, czy Twój telefon połączył się z własną siecią plecaka (np. **ExpressLRS TX Backpack**, a nie **ExpressLRS TX**) oraz czy sieć Wi-Fi plecaka jest włączona. Jeśli upłynął limit czasu, uruchom sieć Wi-Fi ponownie zgodnie z opisem w sekcji [Flashing plecaka](#flashing-plecaka-backpack).

**Nie mogę pobrać oprogramowania.** Rozłącz się z hotspotem urządzenia i skorzystaj z sieci z dostępem do internetu.

**Moje urządzenie nie odpowiada po nieudanym flashowaniu.** Przytrzymaj przycisk BOOT podczas podłączania urządzenia przez port USB, aby wejść w tryb bootloadera, a następnie przeprowadź ponowne flashowanie za pomocą narzędzia [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Urządzenia obsługujące Wi-Fi można również odratować, przytrzymując przycisk BOOT przez 60 sekund w celu uruchomienia hotspotu Wi-Fi. Ekran **Pomoc i wsparcie** w aplikacji zawiera te kroki, sekcję FAQ oraz odnośniki do serwisu Discord projektu ExpressLRS.

**Moje profile zniknęły po aktualizacji.** Aktualizacja przeprowadzona bezpośrednio z wersji v1.0.43 lub starszej do wersji v1.0.45 lub nowszej nie przenosi zapisanych profili, fraz powiązania i ustawień Wi-Fi ze względu na zmianę struktury pamięci masowej. Aplikacja poinformuje Cię o tym jednorazowo; wprowadź dane ponownie w Ustawieniach.

---

Programisti mogą weryfikować oprogramowanie skompilowane przez aplikację ELRS Mobile za pomocą [narzędzi weryfikacji oprogramowania](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->