// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Bindingsfrase';

  @override
  String get networkSsidLabel => 'WiFi SSID';

  @override
  String get flashingButtonLabel => 'Flash';

  @override
  String get flashingStatusLocating => 'Finner fastvare';

  @override
  String get flashingStatusUnpacking => 'Pakker ut fastvare';

  @override
  String get flashingStatusDownloading => 'Laster ned fastvare';

  @override
  String get flashingStatusBuilding => 'Bygger fastvare';

  @override
  String get flashingStatusUploading => 'Laster opp til enhet';

  @override
  String get flashingStatusFinalizing => 'Skriver til enhet – Vennligst vent';

  @override
  String get flashDeviceLabel => 'Flash enhet';

  @override
  String get deviceConfigLabel => 'Enhetskonfigurasjon';

  @override
  String get firmwareManagerLabel => 'Fastvarebehandler';

  @override
  String get settingsLabel => 'Innstillinger';

  @override
  String get helpSupportLabel => 'Hjelp og støtte';

  @override
  String get noDeviceFoundLabel => 'Ingen enhet funnet';

  @override
  String get retryLabel => 'Prøv igjen';

  @override
  String get noDeviceFoundHint =>
      'Koble til enhetens Wi-Fi-hotspot, eller samme Wi-Fi-nettverk som den.';

  @override
  String get wifiSettingsLabel => 'Wi-Fi-innstillinger';

  @override
  String get enterIpAddressLabel => 'Skriv inn IP-adresse';

  @override
  String get connectHelpLink => 'Slik kobler du til';

  @override
  String get connectHelpTitle => 'Koble til enheten din';

  @override
  String get connectHelpStep1 =>
      'Sett enheten i Wi-Fi-modus. En mottaker starter Wi-Fi automatisk ca. 60 sekunder etter oppstart hvis ingen sender kobler seg til den. For en sender åpner du ExpressLRS Lua-skriptet på radioen, velger WiFi Connectivity og deretter Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'Hvis enheten ble flashet med hjemmenettverkets detaljer, kobler den seg til ditt vanlige Wi-Fi. Hold telefonen på samme nettverk, så finner appen enheten av seg selv.';

  @override
  String get connectHelpStep3 =>
      'Ellers kobler du til enhetens eget Wi-Fi-hotspot: «ExpressLRS RX» for en mottaker eller «ExpressLRS TX» for en sender, med passordet «expresslrs».';

  @override
  String get connectHelpStep4 =>
      'Finner du den fremdeles ikke? Skriv inn enhetens IP-adresse. På enhetens eget hotspot er den 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Kunne ikke åpne Wi-Fi-innstillinger. Åpne dem fra telefonens innstillinger for å koble til enhetens hotspot.';

  @override
  String get manualConnectionLabel => 'Manuell tilkobling';

  @override
  String get manualIpOverrideLabel => 'Manuell IP-overstyring';

  @override
  String get connectLabel => 'Koble til';

  @override
  String get cancelLabel => 'Avbryt';

  @override
  String get matchedLabel => 'Matchet';

  @override
  String get mismatchLabel => 'Avvik';

  @override
  String connectedLabel(String ip) {
    return 'Tilkoblet: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Standard 2,4 GHz-domene';

  @override
  String get defaultSubGHzDomainLabel => 'Standard Sub-GHz-domene';

  @override
  String get globalBindingPhraseLabel => 'Global bindingsfrase';

  @override
  String get homeWifiSsidLabel => 'Hjemme-WiFi SSID';

  @override
  String get homeWifiPasswordLabel => 'Hjemme-WiFi passord';

  @override
  String get manageCachedFirmwareLabel => 'Administrer bufret fastvare';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Last ned eller slett frakoblet fastvare';

  @override
  String get maxCachedVersionsLabel => 'Maks antall bufrede versjoner';

  @override
  String get clearFirmwareCacheLabel => 'Tøm fastvarebuffer';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Slett alle nedlastede fastvarefiler';

  @override
  String get clearLabel => 'TØM';

  @override
  String get appVersionLabel => 'Appversjon';

  @override
  String get legalLicenseLabel => 'Juridisk og lisens';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standard ansvarsfraskrivelse og GPLv3-lisens';

  @override
  String get supportDevelopmentLabel => 'Støtt utviklingen';

  @override
  String get supportDevelopmentSubtitle => 'Støtt utvikleren via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Del analysedata';

  @override
  String get shareAnalyticsSubtitle =>
      'Hjelp til med å forbedre appen ved å dele anonyme bruksdata';

  @override
  String get expertModeLabel => 'Ekspertmodus';

  @override
  String get expertModeSubtitle =>
      'Aktiver avansert fastvarehåndtering og nedlastinger';

  @override
  String get exportLuaPackageLabel => 'Export ExpressLRS Lua Scripts';

  @override
  String get exportLuaPackageSubtitle =>
      'For EdgeTX 2.12.1 or newer and ExpressLRS 3.5.4 or newer';

  @override
  String get exportLegacyLuaLabel => 'Export Legacy elrs.lua';

  @override
  String get exportLegacyLuaSubtitle =>
      'For older EdgeTX, OpenTX, or radios low on memory';

  @override
  String get submitDebugReportLabel => 'Send feilrapport til Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Hjelp oss å fikse feil ved å dele anonyme systemlogger';

  @override
  String get clearFirmwareCacheTitle => 'Tømme fastvarebuffer?';

  @override
  String get clearFirmwareCacheMessage =>
      'Dette vil slette alle nedlastede zip-filer med fastvare. Du må laste dem ned på nytt hvis du vil flashe frakoblet.';

  @override
  String get clearAllLabel => 'TØM ALT';

  @override
  String get submitDebugReportTitle => 'Send feilrapport';

  @override
  String get submitDebugReportMessage =>
      'Dette vil sende enhetsinformasjon og applogger til Sentry for feilsøking. Ingen personlig informasjon som bindingsfraser eller WiFi-passord vil bli inkludert.';

  @override
  String get describeIssueHint => 'Beskriv problemet du opplever...';

  @override
  String get proceedLabel => 'Fortsett';

  @override
  String get submittingReportProgress => 'Sender rapport…';

  @override
  String get saveLabel => 'Lagre';

  @override
  String get notSetLabel => 'Ikke angitt';

  @override
  String get languageOverrideLabel => 'Språk';

  @override
  String get languageOverrideSystemDefault => 'Systemstandard';

  @override
  String get legalNoticeSectionTitle => 'Juridisk merknad';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile er et gratis og åpen kildekode-prosjekt (FOSS) utviklet uavhengig av Weston Hinton. Dette prosjektet er ikke et offisielt produkt fra ExpressLRS LLC og støttes, godkjennes eller sertifiseres ikke offisielt av ExpressLRS-utviklingsteamet.';

  @override
  String get trademarkNoticeSectionTitle => 'Varemerkeerklæring';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS og ExpressLRS-logoen er varemerker for ExpressLRS LLC. Bruk av disse merkene er kun for beskrivende formål og kompatibilitet. For den offisielle ExpressLRS-konfiguratoren og dokumentasjon, vennligst besøk expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Offisiell støtte';

  @override
  String get officialSupportSectionText =>
      'Støtt det offisielle ExpressLRS-prosjektet: ';

  @override
  String get donateOpenCollectiveLabel => 'Doner via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Programvarelisens';

  @override
  String get gplv3NoticeText =>
      'Dette prosjektet er lisensiert under GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Veiledning for flashing';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Ressurser';

  @override
  String get resourceCommunitySupport => 'Fellesskap og støtte';

  @override
  String get resourceDiscordCommunity => 'Discord-fellesskap';

  @override
  String get resourceJoinDiscord => 'Bli med i ELRS Discord';

  @override
  String get resourceGithubRepo => 'GitHub-depot';

  @override
  String get resourceFlashRecovery => 'Gjenoppretting etter flashing';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Hvis enheten virker uresponsiv etter en mislykket flashing:';

  @override
  String get resourceRecoveryStep1 =>
      'Hold inne BOOT-knappen mens du kobler til via USB for å gå inn i bootloader-modus.';

  @override
  String get resourceRecoveryStep2 =>
      'Bruk ELRS Web Flasher på expresslrs.org/flasher for å flashe på nytt over USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'For WiFi-kompatible enheter, hold BOOT inne i 60 sekunder for å starte WiFi Hotspot-gjenopprettingsmodus.';

  @override
  String get resourceRecoveryStep4 =>
      'Bli med i #help på ELRS Discord — fellesskapet kan vanligvis gjenopprette enhver enhet.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Joshua Bardwells gjenopprettingsguide anbefales på det sterkeste:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Gjenopprettingsvideo';

  @override
  String get resourceLegalLiability => 'Juridisk og ansvar';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile leveres som den er, uten noen form for garanti. Utviklerne er ikke ansvarlige for eventuelle skader, tap av data eller maskinvarefeil som følge av bruk av denne applikasjonen, inkludert, men ikke begrenset til, ubrukelige («bricked») mottakere, sendere eller flykontrollere.\n\nVed å bruke denne appen påtar du deg fullt ansvar for maskinvaren din.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Vis fullstendig ansvarsfraskrivelse';

  @override
  String get disclaimerTitle => 'Bruk på eget ansvar';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile leveres som den er, uten noen form for garanti.';

  @override
  String get disclaimerLiability =>
      'Utviklerne er ikke ansvarlige for eventuelle skader, tap av data eller maskinvarefeil som følge av bruk av denne applikasjonen, inkludert, men ikke begrenset til, ubrukelige («bricked») mottakere, sendere eller flykontrollere.';

  @override
  String get disclaimerAgreement =>
      'Ved å bruke denne appen bekrefter du at du forstår risikoen ved å flashe tilpasset fastvare og påtar deg fullt ansvar for maskinvaren din.';

  @override
  String get disclaimerVerification =>
      'Bekreft alltid mål- og fastvareversjon før flashing. Behold en sikkerhetskopi av den opprinnelige fastvaren hvis mulig.';

  @override
  String get disclaimerUnderstand => 'Jeg forstår';

  @override
  String get optionsTitle => 'Fastvarealternativer';

  @override
  String get optionsSubtitle => 'Konfigurer binding og nettverksopplysninger.';

  @override
  String get wifiPasswordLabel => 'WiFi-passord';

  @override
  String get wifiOnIntervalLabel => 'Intervall for automatisk WiFi';

  @override
  String get regulatoryDomainLabel => 'Regulatorisk domene';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regulatorisk domene (900/433 MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulatorisk domene (2,4 GHz)';

  @override
  String get regDomainIsm => 'ISM (2.4GHz)';

  @override
  String get regDomainEuLbt => 'EU CE (2.4GHz LBT)';

  @override
  String get regDomainAu915 => 'AU (915MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915MHz)';

  @override
  String get regDomainEu868 => 'EU (868MHz)';

  @override
  String get regDomainIn866 => 'IN (866MHz)';

  @override
  String get regDomainAu433 => 'AU (433MHz)';

  @override
  String get regDomainEu433 => 'EU (433MHz)';

  @override
  String get regDomainUs433 => 'US (433MHz)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Fastvare lagret';

  @override
  String get flashErrorNoTarget => 'Vennligst velg en målenhet.';

  @override
  String get flashErrorNoVersion => 'Vennligst velg en fastvareversjon.';

  @override
  String get flashErrorNoDevice =>
      'Kan ikke flashe: ingen ELRS-enhet tilkoblet.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Inkompatibel chip: denne fastvaren er bygget for $targetChip, men den tilkoblede enheten er $deviceChip. Velg et mål for samme chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'mottaker eller sender';

  @override
  String get deviceKindBackpack => 'Bakpakk';

  @override
  String get deviceKindTxBackpack => 'TX-bakpakk';

  @override
  String get deviceKindVrxBackpack => 'VRx-bakpakk';

  @override
  String get deviceKindTimerBackpack => 'Tidtakerbakpakk';

  @override
  String get deviceKindAatBackpack => 'AAT-bakpakk';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'Den tilkoblede enheten er en mottaker eller sender, ikke en bakpakk. Bakpakk-fastvare er kun for den separate bakpakk-Wi-Fi-brikken og vil gjøre denne enheten ubrukelig. Koble til bakpakkens eget nettts hotspot, eller bytt til mottaker-/senderfastvare.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Den tilkoblede enheten er en $kind, ikke en mottaker eller sender. En bakpakk er en separat Wi-Fi-brikke med sin egen fastvare, og mottaker-/senderfastvare vil gjøre den ubrukelig. Bytt til bakpakk-fastvare, eller koble til mottakerens eller senderens eget hotspot.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Den tilkoblede enheten er en $found, men denne fastvaren er for en $expected. Hver bakpakktype kjører bare sin egen fastvare. Velg fastvaren som samsvarer med den tilkoblede enheten.';
  }

  @override
  String get backpackTypeLabel => 'Bakpakktype';

  @override
  String get backpackConnectHelpLink => 'Hvordan kobler jeg til bakpakken min?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Koble til $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Slå på radioen med TX-modulen installert.';

  @override
  String get backpackConnectStepTx2 =>
      'Åpne «WiFi Connectivity» i ExpressLRS Lua-skriptet på radioen, og velg deretter «Enable Backpack WiFi».';

  @override
  String get backpackConnectStepTx3 =>
      'Koble til WiFi-nettverket «ExpressLRS TX Backpack» på telefonen din med passordet «expresslrs». Ikke koble til «ExpressLRS TX»: det kan ikke oppdatere enheten (Backpack).';

  @override
  String get backpackConnectStepTx4 =>
      'Gå tilbake til denne appen. Enheten (Backpack) oppdages automatisk.';

  @override
  String get backpackConnectStepVrx1 =>
      'Slå på videobrillene eller videomottakeren, samt radioen med TX-modulen installert. Enheten (Backpack) må være bundet til den TX-en.';

  @override
  String get backpackConnectStepVrx2 =>
      'Åpne «WiFi Connectivity» i ExpressLRS Lua-skriptet på radioen, og velg deretter «Enable VRx WiFi».';

  @override
  String get backpackConnectStepVrx3 =>
      'Koble til WiFi-nettverket «ExpressLRS VRx Backpack» på telefonen din med passordet «expresslrs».';

  @override
  String get backpackConnectStepVrx4 =>
      'Gå tilbake til denne appen. Enheten (Backpack) oppdages automatisk.';

  @override
  String get backpackConnectStepTimer1 =>
      'Forsikre deg om at tidtakerelementet med Timer Backpack er slått på.';

  @override
  String get backpackConnectStepTimer2 =>
      'Åpne innstillingene for ExpressLRS Backpack-pluginen i RotorHazard, og velg «Start Backpack WiFi».';

  @override
  String get backpackConnectStepTimer3 =>
      'Koble til WiFi-nettverket «ExpressLRS Timer Backpack» på telefonen din med passordet «expresslrs».';

  @override
  String get backpackConnectStepTimer4 =>
      'Gå tilbake til denne appen. Enheten (Backpack) oppdages automatisk.';

  @override
  String get backpackConnectStepAat1 => 'Slå på antennetrackeren din.';

  @override
  String get backpackConnectStepAat2 =>
      'Trykk på knappen på AAT-ryggsekken én gang. Skjermen viser «Wifi mode».';

  @override
  String get backpackConnectStepAat3 =>
      'Koble til WiFi-nettverket «ExpressLRS AAT Backpack» på telefonen din med passordet «expresslrs».';

  @override
  String get backpackConnectStepAat4 =>
      'Gå tilbake til denne appen. Ryggsekken blir funnet automatisk.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Ryggsekken ble koblet fra før oppdateringen ble bekreftet, så det hændte kanskje ikke at den ble fullført. Koble til ryggsekkens WiFi-hotspot igjen og sjekk fastvareversjonen på dashbordet. Hvis den ikke har endret seg, oppdater på nytt.';

  @override
  String get targetUnverifiedTitle => 'Målet er ikke verifisert';

  @override
  String get targetUnverifiedMessage =>
      'Ryggsekken rapporterte ikke hvilken fastvare den kjører, så det valgte målet kan ikke sjekkes. Fortsett bare hvis du er sikker på at det er riktig mål.';

  @override
  String get flashAnywayLabel => 'Oppdater likevel';

  @override
  String get flashErrorOfflineFlash =>
      'Ingen internettilgang for å hente manglende filer. Koble fra ELRS-enheten, last ned denne fastvaren via Fastvarebehandler for å fullføre hurtigbufferminne, og prøv igjen.';

  @override
  String get flashErrorOfflineDownload =>
      'Ingen internettilgang. Du kan ikke laste ned fastvare mens du er koblet til ELRS-enhetens hotspot. Koble fra, last ned denne versjonen via Fastvarebehandler, og prøv igjen.';

  @override
  String get flashErrorFlashFailed => 'Firmvareoppdatering mislyktes.';

  @override
  String get flashErrorUnconfirmed =>
      'Enheten koblet fra før den bekreftet fastvareoppdateringen, så den er muligens ikke fullført. Dette skjer hvis den mister strømmen eller starter på nytt under oppdateringen, og av og til på en svak Wi-Fi-kobling etter en vellykket oppdatering. Sjekk fastvareversjonen i Enhetskonfigurasjon, og oppdater på nytt hvis den ikke har endret seg.';

  @override
  String get flashErrorDownloadFailed => 'Nedlasting av fastvare mislyktes.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'Mistet forbindelsen til enheten, slik at fastvaren ikke ble sendt. Vent til enheten viser at den er tilkoblet igjen, og prøv på nytt. Hvis den ikke kobler til igjen, må du koble til enhetens WiFi-hotspot på nytt eller sjekke at den er på WiFi-nettverket ditt.';

  @override
  String get flashErrorInvalidImage =>
      'Fastvarefila besto ikke en sikkerhetskontroll og ble ikke sendt til enheten. Slett denne versjonen i fastvarebehandling, last den ned igjen og prøv på nytt.';

  @override
  String get flashErrorWrongMagicByte =>
      'Enheten avviste denne fastvaren fordi den ikke er bygget for enhetens brikke. Ingenting ble skrevet, og enheten fungerer fremdeles. Sjekk at det valgte målet samsvarer nøyaktig med maskinvaren din, og prøv igjen.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Firmvaren er større enn plassen som er tilgjengelig på enheten, så enheten avviste den. Ingenting ble skrevet. Sjekk at det valgte målet samsvarer med maskinvaren din. Hvis det gjør det, kan du i stedet flashe denne enheten med ExpressLRS Configurator via USB eller EdgeTX-gjennomgang (passthrough).';

  @override
  String get flashErrorUploadInterrupted =>
      'Tilkoblingen brøt under opplastingen, så ingenting ble installert og enheten har fremdeles sin gamle firmvare. Enheten forblir fastlåst midt i oppdateringen til den starter på nytt: koble fra strømmen eller batteriet, koble det til igjen, koble til enheten på nytt, og flash deretter på nytt.';

  @override
  String get validationSsidTooLong => 'SSID må være 32 tegn eller mindre.';

  @override
  String get validationPasswordTooShort => 'Passordet må være minst 8 tegn.';

  @override
  String get validationPasswordTooLong =>
      'Passordet må være 63 tegn eller mindre.';

  @override
  String get targetMismatchTitle => 'Målavvik';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'Enheten rapporterer at den er en $deviceProduct, men du valgte $selectedProduct.\n\nDette kan være i orden: en enhet med fabrikkfirmvare eller eldre firmvare rapporterer av og til et tidligere navn for den samme maskinvaren, og noen produkter har blitt omdøpt.\n\nHvis du er sikker på at det valgte målet er maskinvaren din, vil «Tving flash» installere det uansett. Hvis det er feil mål, vil enheten kanskje ikke fungere ordentlig før den flashes igjen med riktig mål, noe som kan kreve en USB- eller gjennomkobling (passthrough).';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Firmvaremålet du har valgt er forskjellig fra det enheten rapporterer.\n\nDette kan være i orden: en enhet med fabrikkfirmvare eller eldre firmvare rapporterer av og til et tidligere navn for den samme maskinvaren, og noen produkter har blitt omdøpt.\n\nHvis du er sikker på at det valgte målet er maskinvaren din, vil «Tving flash» installere det uansett. Hvis det er feil mål, vil enheten kanskje ikke fungere ordentlig før den flashes igjen med riktig mål, noe som kan kreve en USB- eller gjennomkobling (passthrough).';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Baksekken (Backpack) kjører firmvaremålet $deviceTarget, men du valgte $selectedProduct. Flashing av feil mål kan gjøre Baksekken ubrukelig. Er du sikker på at du vil tvinge frem flashing?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Backpacken avviste denne fastvaren fordi den ikke samsvarer maskinvaren den kjører på. Du valgte $selectedProduct. Å installere feil mål kan gjøre Backpacken ubrukelig. Er du sikker på at du vil tvangsinstallere?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Denne Backpacken rapporterer fastvaremålet $deviceTarget, som appen ikke gjenkjenner. Backpacker som fremdeles har fabrikkfastvare rapporterer ofte et eget navn, så dette er vanlig ved første installasjon. Forsikre deg om at $selectedProduct er din maskinvare før du fortsetter.';
  }

  @override
  String get forceFlashLabel => 'TVANGSFLASH';

  @override
  String get useConnectedDeviceLabel => 'Bruk tilkoblet enhet';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Tilkoblet enhet: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Mål satt til $targetName for den tilkoblete enheten';
  }

  @override
  String get noBindPhraseTitle => 'Ingen bindingsfrase';

  @override
  String get noBindPhraseMessage =>
      'Ingen bindingsfrase er satt. Fortsette med standard (tom)?';

  @override
  String get flashSuccessSnackbar => 'Fastvareoppdatering fullført!';

  @override
  String get firmwareSavedSnackbar => 'Fastvare lagret!';

  @override
  String get flashSuccessMessage =>
      'Fastvareoppdatering fullført! Enheten starter på nytt.';

  @override
  String get stm32OtaWarning =>
      'STM32-mål valgt: OTA-oppdatering støttes ikke for denne maskinvaren. Du kan bygge og lagre denne fastvaren lokalt for å oppdatere manuelt via STLink eller Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'LAST NED BINÆR';

  @override
  String get waitingForDeviceLabel => 'VENTER PÅ ENHET...';

  @override
  String get otaUnavailableLabel => 'OTA UTILGJENGELIG';

  @override
  String get doneLabel => 'FERDIG';

  @override
  String get targetSelectionTitle => 'Velg maskinvaremål';

  @override
  String get deviceTypeLabel => 'Enhetstype';

  @override
  String get deviceVendorLabel => 'Enhetsprodusent';

  @override
  String get regulatoryFrequencyLabel => 'Regulering og Frekvens';

  @override
  String get deviceTargetLabel => 'Enhetsmål';

  @override
  String get noFirmwareDownloadedButton =>
      'Ingen fastvare lastet ned. Gå til Fastvarebehandler';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Maskinvaren krever v$version eller nyere.';
  }

  @override
  String get downloadCompatibleFirmwareButton => 'Last ned kompatibel fastvare';

  @override
  String get firmwareVersionLabel => 'Fastvareversjon';

  @override
  String get firmwareVersionHelper => 'Velg ELRS-versjon for flashing';

  @override
  String get cachedBadge => '(Bufret)';

  @override
  String errorLoadingVersions(String error) {
    return 'Feil ved lasting av versjoner: $error';
  }

  @override
  String get flashingProfileLabel => 'Flashingprofil';

  @override
  String get addProfileTooltip => 'Legg til profil';

  @override
  String get deleteProfileTooltip => 'Slett profil';

  @override
  String get bindingPhraseHelper => 'Din unike bindingsfrase';

  @override
  String get addProfileTitle => 'Legg til Flashingprofil';

  @override
  String get profileNameHint => 'Profilnavn (f.eks. Mine Quads)';

  @override
  String get addLabel => 'Legg til';

  @override
  String get deleteProfileTitle => 'Slett profil';

  @override
  String deleteProfileMessage(String name) {
    return 'Er du sikker på at du vil slette profilen «$name»?';
  }

  @override
  String get deleteLabel => 'Slett';

  @override
  String get settingsCategoryProfilesNetwork => 'Profiler og nettverk';

  @override
  String get settingsCategoryAppStorage => 'App og lagring';

  @override
  String get settingsCategoryAdvancedDebug => 'Avansert og feilsøking';

  @override
  String get settingsCategoryAboutLegal => 'Om og juridisk';

  @override
  String get settingsSectionRegulatoryDefaults => 'Standard regulering';

  @override
  String get settingsSectionPreferences => 'Innstillinger';

  @override
  String get settingsSectionPowerTools => 'Avanserte verktøy';

  @override
  String get settingsSectionDiagnostics => 'Diagnostikk';

  @override
  String get regDomainUnknown => 'Ukjent';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versjoner hver for RX/TX- og Backpack-fastvare',
      one: '1 versjon hver for RX/TX- og Backpack-fastvare',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Rediger $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Skriv inn $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua lagret på enheten!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Kunne ikke lagre skript: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Sendt! Hendelses-ID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Rapport sendt inn!';

  @override
  String debugReportFailed(String error) {
    return 'Kunne ikke sende inn: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Feil ved lasting av lisens: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Kunne ikke laste inn fastvareversjoner.';

  @override
  String get firmwareErrorOnHotspot =>
      'Kan ikke laste ned fastvare mens du er koblet direkte til mottakerens WiFi-hotspot. Koble fra eller bruk et hjemmenettverk.';

  @override
  String get firmwareErrorCacheFull =>
      'Bufringsgrensen er nådd. Vennligst slett en gammel versjon.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Kan ikke nå fastvareserveren. Vennligst sjekk internettilkoblingen din.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Nedlasting avbrutt: nettverksforbindelsen ble tapt. Vennligst sjekk tilkoblingen din og prøv igjen.';

  @override
  String get firmwareErrorDownloadFailed => 'Klarte ikke å laste ned fastvare.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Klarte ikke å slette denne fastvareversjonen.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Versjon $version';
  }

  @override
  String get readyForOfflineUse => 'Klar for bruk uten nett';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Lagring brukt: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit versjoner';
  }

  @override
  String get splashTagline => 'UAVHENGIG KONFIGURASJONSVERKTØY';

  @override
  String get splashDisclaimer =>
      'Ikke et offisielt ExpressLRS-produkt.\nKompatibel med 3.3.x/4.x fastvare.';

  @override
  String get unknownDeviceName => 'ELRS-enhet';

  @override
  String get unknownIpLabel => 'Ukjent IP';

  @override
  String get firmwareBinariesFileType => 'Fastvarebinærfiler';

  @override
  String helpContentLoadFailed(String error) {
    return 'Feil ved lasting av hjelpeinnhold: $error';
  }

  @override
  String get updateAvailableTitle => 'Oppdatering tilgjengelig';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Versjon $version er tilgjengelig. Du bruker versjon $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Last ned den nye APK-en og åpne den for å installere. Innstillingene og profilene dine blir beholdt.';

  @override
  String get updateDownloadButton => 'Last ned';

  @override
  String get updateSkipVersionButton => 'Hopp over denne versjonen';

  @override
  String get updateLaterButton => 'Senere';

  @override
  String get checkForUpdatesLabel => 'Sjekk etter oppdateringer';

  @override
  String get updateUpToDateMessage => 'Du bruker den nyeste versjonen.';

  @override
  String get updateCheckFailedMessage =>
      'Kunne ikke sjekke etter oppdateringer. Sjekk internettforbindelsen din og prøv igjen.';

  @override
  String get secureDataLostTitle => 'Lagrede innstillinger tilbakestilt';

  @override
  String get secureDataLostMessage =>
      'Dine lagrede flash-profiler, binding phrase og Wi-Fi-innstillinger kunne ikke overføres fra den eldre versjonen av appen du oppdaterte fra. Vennligst skriv dem inn på nytt under Innstillinger.';

  @override
  String get flashLocalFileLabel => 'Flash Local File';

  @override
  String get localFlashConfirmTitle => 'Flash This File?';

  @override
  String localFlashFileSummary(String fileName, int sizeKb, String chip) {
    return '$fileName\n$sizeKb KB · $chip';
  }

  @override
  String get localFlashChipUnknown => 'Chip not detected';

  @override
  String get localFlashConfirmMessage =>
      'The file is sent to the device exactly as it is. The app adds nothing to it: no binding phrase, Wi-Fi settings, regulatory domain or hardware layout, so anything the device needs must already be built into the file.\n\nOnly flash firmware you built or trust for this exact device. The wrong file can leave the device unusable until it is flashed again over USB or passthrough.';

  @override
  String get localFlashMismatchMessage =>
      'The device reports that this file is built for a different target.\n\nIf you\'re sure the file is right for this hardware, Force Flash installs it anyway. If it\'s the wrong file, the device may not work properly until it is flashed again with the right one, which can need a USB or passthrough connection.';

  @override
  String get localFirmwareUnreadable => 'Couldn\'t read the selected file.';

  @override
  String get localFirmwareEmpty => 'The selected file is empty.';

  @override
  String localFirmwareTooLarge(int maxMb) {
    return 'The selected file is too large to be a firmware image (over $maxMb MB).';
  }

  @override
  String get localFirmwareNotEspImage =>
      'The selected file isn\'t an ESP firmware image (.bin or .bin.gz). STM32 devices can\'t be updated over Wi-Fi.';

  @override
  String get localFirmwareMergedImage =>
      'This is a full flash image that includes the bootloader. Wi-Fi updates need just the firmware image: use the firmware.bin from your build.';

  @override
  String get localFirmwareGzipNotSupported =>
      'This device only accepts uncompressed firmware. Select the .bin file instead of the .gz file.';

  @override
  String localFirmwareChipMismatch(String imageChip, String deviceChip) {
    return 'Incompatible chip: this file is built for $imageChip, but the connected device is $deviceChip.';
  }
}
