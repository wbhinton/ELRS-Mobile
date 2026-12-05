# Poradnik krok po kroku

## Faza 1: Pamięć podręczna oprogramowania układowego (Caching Firmware)
1. **Połącz się z internetem:** Upewnij się, że Twój telefon jest połączony z internetem (np. domowe Wi-Fi lub sieć komórkowa).
2. **Otwórz Menedżer oprogramowania (Firmware Manager):** Przejdź do sekcji Firmware Manager w aplikacji.
3. **Pobierz wydanie (Release):** Stuknij ikonę pobierania obok wybranego wydania ExpressLRS. Spowoduje to bezpieczne zapisanie w pamięci podręcznej telefonu wymaganych docelowych wersji oprogramowania i definicji sprzętowych, co umożliwia korzystanie w 100% offline.
4. **Oprogramowanie Backpack:** Aby sflashować Backpack, otwórz kartę **Backpack** w Firmware Manager i pobierz wydanie Backpack w taki sam sposób.

## Faza 2: Łączenie z urządzeniem
1. **Włącz urządzenie:** Włącz odbiornik (RX) lub nadajnik (TX) ExpressLRS.
2. **Poczekaj na hotspot:** Poczekaj, aż urządzenie przejdzie w tryb hotspota Wi-Fi (co sygnalizuje szybkie miganie diody LED).
3. **Połącz się z hotspotem:** Połącz Wi-Fi w telefonie z siecią `ExpressLRS RX` lub `ExpressLRS TX`, używając hasła `expresslrs`.
* **Uwaga:** ELRS Mobile natywnie obsługuje wymuszone routowanie (forced routing), dbając o to, aby telefon nie przełączył się cicho z powrotem na sieć 5G/LTE.

## Faza 3: Flashowanie oprogramowania
1. **Przejdź do Flash Device:** Z głównego pulpitu (Dashboard) wybierz **Flash Device**.
2. **Wybór celu (Target):** Użyj rozwijanych list, aby wybrać producenta oraz konkretny model sprzętu.
3. **Wybór wersji:** Wybierz dostępną wersję oprogramowania ze swojego repozytorium offline.
4. **Konfiguracja i profile:** Wybierz lub utwórz **profil flashowania** (np. "Moje quady", "Race Spec"), aby wczytać swoje niestandardowe dane uwierzytelniające. Aplikacja zapamiętuje w tych nazwa-profile danych takich jak Wi-Fi SSID, hasło Wi-Fi, fraza wiążąca (Binding Phrase), domena regulacyjna (Regulatory Domain) oraz interwały automatycznego włączania Wi-Fi (Auto-On), dzięki czemu nie trzeba ich wpisywać ponownie przy zmianie konfiguracji.
5. **Kompilacja i flashowanie:** Stuknij **FLASH**. System modyfikuje plik binarny Twoimi lokalnymi danymi uwierzytelniającymi i przesyła go.
* **Kluczowe:** Zawsze czekaj na komunikat o sukcesie oraz na moment, w którym dioda LED urządzenia wznowi miganie, zanim odłączysz zasilanie!

## Flashowanie Backpacka
1. **Pobierz oprogramowanie Backpack:** Będąc online, pobierz wydanie Backpack (1.5.0 lub nowsze) z karty **Backpack** w Firmware Managerze.
2. **Uruchom Wi-Fi w Backpacku:** Każdy typ Backpacka uruchamia swój hotspot w inny sposób. Na ekranie Flash przełącz się na **Backpack**, wybierz **Backpack Type** i stuknij **How do I connect to my Backpack?**, aby poznać kroki.
3. **Dołącz do hotspota Backpacka:** Połącz telefon z własną siecią Backpacka (na przykład `ExpressLRS TX Backpack`) używając hasła `expresslrs`. Aplikacja znajdzie Backpack i przełączy ekran Flash w tryb Backpack.
4. **Wybierz cel i wersję:** Wybierz producenta i produkt swojego Backpacka oraz pobraną wersję Backpacka.
5. **Flashowanie:** Stuknij **FLASH**. Twoja fraza wiążąca, sieć Wi-Fi z hasłem oraz interwał auto-włączania Wi-Fi z aktywnego profilu zostaną wbudowane w oprogramowanie Backpacka, dokładnie tak, jak robi to ExpressLRS Web Flasher.

---

# FAQ

## Czy potrzebuję połączenia z internetem lub transmisji danych komórkowych, aby sflashować oprogramowanie?
Nie. ELRS Mobile oferuje funkcję **100% Offline Flashing** (flashowanie w 100% offline). O ile wcześniej pobrano wersję oprogramowania przez Firmware Manager w zasięgu domowego Wi-Fi, aplikacja potrafi dynamicznie skompletować i sflashować oprogramowanie całkowicie bez dostępu do internetu.

## Czy mogę sflashować swój ExpressLRS Backpack za pomocą ELRS Mobile?
Tak. ELRS Mobile obsługuje flashowanie wszystkich czterech typów Backpacków przez Wi-Fi: **TX Backpacks** (wbudowane w wiele radioręcznych i modułów TX), **VRx Backpacks** (gogle i odbiorniki wideo, np. gogle HDZero), **Timer Backpacks** (systemy pomiaru czasu RotorHazard) oraz **AAT Backpacks** (trackery antenowe). Wspierane są wydania Backpack od wersji 1.5.0 wzwyż, a podobnie jak oprogramowanie odbiornika, można je pobrać w domu i sflashować offline na polu.

## Jak włączyć tryb Wi-Fi w Backpacku?
Każdy Backpack tworzy własny hotspot z hasłem `expresslrs`:
* **TX Backpack:** W skrypcie Lua ExpressLRS w aparaturze otwórz **WiFi Connectivity** i wybierz **Enable Backpack WiFi**. Połącz się z `ExpressLRS TX Backpack`.
* **VRx Backpack:** Po włączeniu gogli lub odbiornika wideo i spętaniu ich z nadajnikiem, otwórz **WiFi Connectivity** w skrypcie Lua i wybierz **Enable VRx WiFi**. Połącz się z `ExpressLRS VRx Backpack`.
* **Timer Backpack:** W RotorHazard otwórz ustawienia wtyczki ExpressLRS Backpack i wybierz **Start Backpack WiFi**. Połącz się z `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Naciśnij przycisk na AAT Backpack raz, aż na jego ekranie pojawi się napis "Wifi mode". Połącz się z `ExpressLRS AAT Backpack`.

**Uwaga:** W przypadku TX Backpack nie łącz się z siecią `ExpressLRS TX`. Ta sieć należy do samego nadajnika i nie służy do aktualizacji Backpacka.

## Aplikacja twierdzi, że moje urządzenie to nie Backpack (lub nie jest odbiornikiem/nadajnikiem).
Backpack to oddzielny chip Wi-Fi z własnym oprogramowaniem układowym. Oprogramowanie Backpacka unieruchomiłoby odbiornik lub nadajnik, a oprogramowanie odbiornika/nadajnika zrobiłoby to samo z Backpackiem, dlatego aplikacja odmawia wysłania niewłaściwego pliku do złego urządzenia. Sprawdza ona również, czy oprogramowanie odpowiada podłączonemu typowi Backpacka. Upewnij się, że telefon jest połączony z właściwym hotspotem oraz że przełącznik **RX/TX | Backpack** i typ Backpacka pasują do flashowanego urządzenia.

## Mój Backpack zgłasza nazwę celu (target), której aplikacja nie rozpoznaje.
Wiele Backpacków działających nadal na fabrycznym oprogramowaniu zgłasza własną nazwę celu, więc jest to częste zjawisko przy pierwszym flashowaniu. Aplikacja prosi o potwierdzenie zamiast blokować proces. Sprawdź, czy wybrany producent i produkt odpowiadają Twojemu rzeczywistemu sprzętowi, a następnie kontynuuj.

## Czym są profile flashowania (Flashing Profiles) i jak ich używać?
Profile flashowania pozwalają na zapisywanie i przełączanie się pomiędzy wieloma konfiguracjami flashowania (np. "Moje quady", "Stock / Factory Reset", "Race Spec"). Każdy profil bezpiecznie przechowuje własną frazę wiążącą, SSID sieci Wi-Fi, hasło Wi-Fi, domeny regulacyjne oraz interwał automatycznego włączania Wi-Fi.

Aby ich użyć:
1. Stuknij ikonę **+** (Dodaj) obok rozwijanego menu "Flashing Profile" w karcie **Configuration Options**.
2. Nazwij swój nowy profil i dostosuj ustawienia. Zmiany są zapisywane automatycznie w czasie rzeczywistym.
3. Wybierz dowolny profil z menu rozwijanego, aby automatycznie podmienić wszystkie parametry.
4. Aby usunąć profil, wybierz go i stuknij ikonę kosza/usuwania (musisz mieć co najmniej dwa profile, aby móc jeden usunąć).

## Otrzymuję błąd "Not enough space" podczas flashowania odbiornika ESP8285.
Chipy ESP8285 (znajdujące się na wielu płytach AIO) mają tylko 1 MB całkowitej pamięci fizycznej. Bezpośrednia aktualizacja do głównej wersji (np. z 3.x do 4.x) przez Wi-Fi może doprowadzić do wyczerpania przestrzeni dwupartycyjnej, ponieważ plik przychodzący jest zbyt duży, aby rozpakować go obok aktualnie uruchomionego oprogramowania.

**Jak to naprawić:** Najpierw sflashuj odbiornik wersją pośrednią (np. **3.6.3**). Gdy uruchomi on szczuplejsze oprogramowanie 3.6.3, będziesz mieć wystarczająco dużo miejsca na partycji, aby pomyślnie sflashować docelową wersję 4.0. Alternatywnie włącz **Expert Mode** w Ustawieniach, zapisz skompilowany plik binarny lokalnie i sflashuj go ręcznie za pomocą przewodowego połączenia Betaflight Passthrough.

## Gdzie znajdę skrypt Lua ExpressLRS dla mojej aparatury?
ELRS Mobile zawiera uniwersalny, niezależny od wersji skrypt Lua wbudowany bezpośrednio w aplikację! Aby go pobrać:
1. Przejdź do **Settings** i włącz **Expert Mode**.
2. Stuknij **Export ELRS Lua Script**.
3. Spowoduje to zapisanie pliku `elrs.lua` bezpośrednio w pamięci lokalnej telefonu. Włącz aparaturę i podłącz ją do telefonu przez USB, upewniając się, że w aparaturze wybrano tryb "USB Storage" (Pamięć masowa USB), a następnie przenieś plik do folderu `SCRIPTS/TOOLS` za pomocą menedżera plików w telefonie.

**Uwaga:** Przed użyciem nowego skryptu należy usunąć z karty SD aparatury wszelkie wcześniejsze wersje skryptu `elrs.lua` (np. `elrs_v2.lua`, `elrs_v3.lua` itp.).

## Co jeśli flashowanie się nie powiodło i moje urządzenie nie odpowiada?
Jeśli urządzenie nie odpowiada po nieudanym flashowaniu, możesz je łatwo przywrócić:
1. Przytrzymaj przycisk BOOT na urządzeniu podczas podłączania go przez USB, aby przejść w tryb bootloadera.
2. Użyj komputera i narzędzia ExpressLRS Web Flasher, aby ponownie sflashować urządzenie przez przewodowe połączenie USB/UART.
3. W przypadku urządzeń z obsługą Wi-Fi możesz również przytrzymać przycisk BOOT... [tutaj urwane w oryginale, zachowuję strukturę]

**Uwaga:** W zakładce Zasoby (Resources Tab) znajduje się odnośnik do wideo pokazującego, jak to zrobić.

## Czy mogę zapisać plik oprogramowania w telefonie bez jego flashowania?
Tak. Przechodząc do **Settings** i włączając **Expert Mode**, odblokowujesz możliwość zapisu skompilowanego pliku binarnego oprogramowania bezpośrednio w pamięci lokalnej urządzenia mobilnego zamiast natywnego flashowania drogą radiową (OTA).

Jest to szczególnie przydatne, jeśli chcesz sflashować urządzenie ręcznie za pomocą dedykowanego programatora sprzętowego (np. adaptera STLink lub FTDI).

## Otrzymuję błąd "Target Mismatch". Co mam zrobić?
Błąd niezgodności celu (Target Mismatch) występuje wtedy, gdy wybrany w aplikacji cel sprzętowy nie zgadza się z celem oprogramowania aktualnie uruchomionego na urządzeniu.

Aby zapobiec przypadkowemu uszkodzeniu, aplikacja ostrzeże Cię w przypadku wykrycia niezgodności. Jeśli jednak masz pewność, że wybrany cel jest poprawny (na przykład konwertujesz urządzenie na inny wariant oprogramowania lub korygujesz poprzednie, błędne flashowanie), możesz stuknąć **FORCE FLASH** w oknie dialogowym niezgodności, aby zignorować to sprawdzenie i kontynuować proces flashowania.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->