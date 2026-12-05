// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Frase de Vinculación';

  @override
  String get networkSsidLabel => 'SSID de WiFi';

  @override
  String get flashingButtonLabel => 'Flashear';

  @override
  String get flashingStatusLocating => 'Localizando Firmware';

  @override
  String get flashingStatusUnpacking => 'Desempaquetando Firmware';

  @override
  String get flashingStatusDownloading => 'Descargando Firmware';

  @override
  String get flashingStatusBuilding => 'Generando Firmware';

  @override
  String get flashingStatusUploading => 'Subiendo al Dispositivo';

  @override
  String get flashingStatusFinalizing =>
      'Escribiendo en el Dispositivo — Por favor, espere';

  @override
  String get flashDeviceLabel => 'Flashear Dispositivo';

  @override
  String get deviceConfigLabel => 'Configuración del Dispositivo';

  @override
  String get firmwareManagerLabel => 'Administrador de Firmware';

  @override
  String get settingsLabel => 'Ajustes';

  @override
  String get helpSupportLabel => 'Ayuda y Soporte';

  @override
  String get noDeviceFoundLabel => 'No se encontró ningún dispositivo';

  @override
  String get retryLabel => 'Reintentar';

  @override
  String get noDeviceFoundHint =>
      'Join your device\'s WiFi hotspot, or the same WiFi as it.';

  @override
  String get wifiSettingsLabel => 'WiFi Settings';

  @override
  String get enterIpAddressLabel => 'Enter IP Address';

  @override
  String get connectHelpLink => 'How to connect';

  @override
  String get connectHelpTitle => 'Connect to Your Device';

  @override
  String get connectHelpStep1 =>
      'Put the device in WiFi mode. A receiver starts WiFi by itself about 60 seconds after power-up if no transmitter connects to it. For a transmitter, open the ExpressLRS Lua script on the radio, then choose WiFi Connectivity, then Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'If the device was flashed with your home WiFi details, it joins your home WiFi. Keep your phone on the same network and the app finds the device by itself.';

  @override
  String get connectHelpStep3 =>
      'Otherwise, join the device\'s own WiFi hotspot: \"ExpressLRS RX\" for a receiver or \"ExpressLRS TX\" for a transmitter, with the password \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Still not found? Enter the device\'s IP address. On the device\'s own hotspot it is 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Couldn\'t open WiFi settings. Open them from your phone\'s settings to join the device\'s hotspot.';

  @override
  String get manualConnectionLabel => 'Conexión Manual';

  @override
  String get manualIpOverrideLabel => 'Anulación Manual de IP';

  @override
  String get connectLabel => 'Conectar';

  @override
  String get cancelLabel => 'Cancelar';

  @override
  String get matchedLabel => 'Coincide';

  @override
  String get mismatchLabel => 'No Coincide';

  @override
  String connectedLabel(String ip) {
    return 'Conectado: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Dominio Predeterminado 2.4 GHz';

  @override
  String get defaultSubGHzDomainLabel => 'Dominio Predeterminado Sub-GHz';

  @override
  String get globalBindingPhraseLabel => 'Frase de Enlace Global';

  @override
  String get homeWifiSsidLabel => 'SSID de Wi-Fi Doméstico';

  @override
  String get homeWifiPasswordLabel => 'Contraseña de Wi-Fi Doméstico';

  @override
  String get manageCachedFirmwareLabel => 'Gestionar Firmware en Caché';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Descargar o eliminar firmware sin conexión';

  @override
  String get maxCachedVersionsLabel => 'Versiones Máx. en Caché';

  @override
  String get clearFirmwareCacheLabel => 'Borrar Caché de Firmware';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Eliminar todos los archivos de firmware descargados';

  @override
  String get clearLabel => 'BORRAR';

  @override
  String get appVersionLabel => 'Versión de la Aplicación';

  @override
  String get legalLicenseLabel => 'Legal y Licencia';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Descargo de responsabilidad estándar y Licencia GPLv3';

  @override
  String get supportDevelopmentLabel => 'Apoyar el desarrollo';

  @override
  String get supportDevelopmentSubtitle =>
      'Apoya al desarrollador a través de Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Compartir Análisis';

  @override
  String get shareAnalyticsSubtitle =>
      'Ayuda a mejorar la aplicación compartiendo datos de uso anónimos';

  @override
  String get expertModeLabel => 'Modo Experto';

  @override
  String get expertModeSubtitle =>
      'Habilitar la gestión y descargas avanzadas de firmware';

  @override
  String get exportElrsLuaScriptLabel => 'Exportar Script Lua ELRS';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'Guardar elrs.lua para radios EdgeTX/OpenTX';

  @override
  String get submitDebugReportLabel => 'Enviar Informe de Depuración a Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Ayúdanos a corregir errores compartiendo registros del sistema anónimos';

  @override
  String get clearFirmwareCacheTitle => '¿Borrar Caché de Firmware?';

  @override
  String get clearFirmwareCacheMessage =>
      'Esto eliminará todos los archivos zip de firmware descargados. Tendrás que volver a descargarlos si quieres flashear sin conexión.';

  @override
  String get clearAllLabel => 'BORRAR TODO';

  @override
  String get submitDebugReportTitle => 'Enviar Informe de Depuración';

  @override
  String get submitDebugReportMessage =>
      'Esto enviará la información de tu dispositivo y los registros de la aplicación a Sentry para depuración. No se incluirá información personal como frases de enlace o contraseñas de Wi-Fi.';

  @override
  String get describeIssueHint =>
      'Por favor, describe el problema que estás experimentando...';

  @override
  String get proceedLabel => 'Continuar';

  @override
  String get submittingReportProgress => 'Enviando informe…';

  @override
  String get saveLabel => 'Guardar';

  @override
  String get notSetLabel => 'No configurado';

  @override
  String get languageOverrideLabel => 'Idioma';

  @override
  String get languageOverrideSystemDefault => 'Predeterminado del sistema';

  @override
  String get legalNoticeSectionTitle => 'Aviso Legal';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile es un proyecto de código abierto (FOSS) y gratuito desarrollado de forma independiente por Weston Hinton. Este proyecto no es un producto oficial de ExpressLRS LLC y no está oficialmente soportado, respaldado ni certificado por el equipo de desarrollo de ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle => 'Aviso de Marca Registrada';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS y el logotipo de ExpressLRS son marcas registradas de ExpressLRS LLC. El uso de estas marcas es únicamente para fines descriptivos y de compatibilidad. Para el configurador y la documentación oficial de ExpressLRS, por favor visite expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Soporte Oficial';

  @override
  String get officialSupportSectionText =>
      'Apoye el proyecto oficial de ExpressLRS: ';

  @override
  String get donateOpenCollectiveLabel => 'Donar a través de Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Licencia de Software';

  @override
  String get gplv3NoticeText =>
      'Este proyecto está licenciado bajo la Licencia Pública General GNU v3.0.';

  @override
  String get tabFlashingGuide => 'Guía de Flasheo';

  @override
  String get tabFaq => 'Preguntas Frecuentes';

  @override
  String get tabResources => 'Recursos';

  @override
  String get resourceCommunitySupport => 'Comunidad y Soporte';

  @override
  String get resourceDiscordCommunity => 'Comunidad de Discord';

  @override
  String get resourceJoinDiscord => 'Únase al Discord de ELRS';

  @override
  String get resourceGithubRepo => 'Repositorio de GitHub';

  @override
  String get resourceFlashRecovery => 'Recuperación de Flasheo';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Si su dispositivo no responde después de un flasheo fallido:';

  @override
  String get resourceRecoveryStep1 =>
      'Mantenga pulsado el botón BOOT mientras conecta el dispositivo por USB para entrar en modo bootloader.';

  @override
  String get resourceRecoveryStep2 =>
      'Utilice el flasheador web de ELRS en expresslrs.org/flasher para volver a flashear a través de USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Para dispositivos con capacidad WiFi, mantenga pulsado BOOT durante 60 segundos para activar el modo de recuperación de punto de acceso WiFi.';

  @override
  String get resourceRecoveryStep4 =>
      'Únase a #help en el Discord de ELRS — la comunidad suele poder recuperar cualquier dispositivo.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Se recomienda encarecidamente la guía de Joshua Bardwell para \'desbrickear\':';

  @override
  String get resourceWebFlasherButton => 'Flasheador Web';

  @override
  String get resourceRecoveryVideoButton => 'Video de Recuperación';

  @override
  String get resourceLegalLiability => 'Aspectos Legales y Responsabilidad';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile se proporciona \'tal cual\', sin garantía de ningún tipo. Los desarrolladores no son responsables de ningún daño, pérdida de datos o hardware no funcional que resulte del uso de esta aplicación, incluyendo, entre otros, receptores, transmisores o controladores de vuelo \'brickeados\'.\n\nAl usar esta aplicación, usted acepta la plena responsabilidad de su hardware.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Ver Descargo de Responsabilidad Completo';

  @override
  String get disclaimerTitle => 'Uso Bajo Su Propio Riesgo';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile se proporciona tal cual, sin garantía de ningún tipo.';

  @override
  String get disclaimerLiability =>
      'Los desarrolladores no se hacen responsables de ningún daño, pérdida de datos o hardware que deje de funcionar como resultado del uso de esta aplicación, incluyendo, entre otros, receptores, transmisores o controladores de vuelo inutilizados.';

  @override
  String get disclaimerAgreement =>
      'Al usar esta aplicación, usted confirma que entiende los riesgos de flashear firmware personalizado y acepta la responsabilidad total por su hardware.';

  @override
  String get disclaimerVerification =>
      'Verifique siempre el objetivo y la versión del firmware antes de flashear. Conserve un registro de su firmware original si es posible.';

  @override
  String get disclaimerUnderstand => 'Entiendo';

  @override
  String get optionsTitle => 'Opciones de Firmware';

  @override
  String get optionsSubtitle =>
      'Configure la vinculación y las credenciales de red.';

  @override
  String get wifiPasswordLabel => 'Contraseña de WiFi';

  @override
  String get wifiOnIntervalLabel =>
      'Intervalo de activación automática de WiFi';

  @override
  String get regulatoryDomainLabel => 'Dominio Regulatorio';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regulatory Domain (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulatory Domain (2.4GHz)';

  @override
  String get regDomainIsm => 'ISM (2.4GHz)';

  @override
  String get regDomainEuLbt => 'UE CE (2.4GHz LBT)';

  @override
  String get regDomainAu915 => 'AU (915MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915MHz)';

  @override
  String get regDomainEu868 => 'UE (868MHz)';

  @override
  String get regDomainIn866 => 'IN (866MHz)';

  @override
  String get regDomainAu433 => 'AU (433MHz)';

  @override
  String get regDomainEu433 => 'UE (433MHz)';

  @override
  String get regDomainUs433 => 'EE. UU. (433MHz)';

  @override
  String get flashingStatusSaved => 'Firmware Guardado';

  @override
  String get flashErrorNoTarget =>
      'Por favor, seleccione un dispositivo objetivo.';

  @override
  String get flashErrorNoVersion =>
      'Por favor, seleccione una versión de firmware.';

  @override
  String get flashErrorNoDevice =>
      'No se puede flashear: ningún dispositivo ELRS conectado.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Chip incompatible: este firmware está diseñado para $targetChip, pero el dispositivo conectado es $deviceChip. Seleccione un objetivo para el mismo chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'receiver or transmitter';

  @override
  String get deviceKindBackpack => 'Backpack';

  @override
  String get deviceKindTxBackpack => 'TX Backpack';

  @override
  String get deviceKindVrxBackpack => 'VRx Backpack';

  @override
  String get deviceKindTimerBackpack => 'Timer Backpack';

  @override
  String get deviceKindAatBackpack => 'AAT Backpack';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'The connected device is a receiver or transmitter, not a Backpack. Backpack firmware is only for the separate Backpack WiFi chip and would leave this device unusable. Join the Backpack\'s own hotspot, or switch to receiver/transmitter firmware.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'The connected device is a $kind, not a receiver or transmitter. A Backpack is a separate WiFi chip with its own firmware, and receiver/transmitter firmware would leave it unusable. Switch to Backpack firmware, or join your receiver\'s or transmitter\'s own hotspot.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'The connected device is a $found, but this firmware is for a $expected. Each Backpack type runs only its own firmware. Select the firmware that matches the connected device.';
  }

  @override
  String get backpackTypeLabel => 'Backpack Type';

  @override
  String get backpackConnectHelpLink => 'How do I connect to my Backpack?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Connect to your $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Turn on your radio with the TX module installed.';

  @override
  String get backpackConnectStepTx2 =>
      'In the ExpressLRS Lua script on the radio, open WiFi Connectivity, then choose Enable Backpack WiFi.';

  @override
  String get backpackConnectStepTx3 =>
      'On your phone, join the WiFi network \"ExpressLRS TX Backpack\" with the password \"expresslrs\". Do not join \"ExpressLRS TX\": it cannot update the Backpack.';

  @override
  String get backpackConnectStepTx4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackConnectStepVrx1 =>
      'Turn on your goggles or video receiver, and your radio with the TX module installed. The Backpack must be bound to that TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'In the ExpressLRS Lua script on the radio, open WiFi Connectivity, then choose Enable VRx WiFi.';

  @override
  String get backpackConnectStepVrx3 =>
      'On your phone, join the WiFi network \"ExpressLRS VRx Backpack\" with the password \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackConnectStepTimer1 =>
      'Make sure your race timer with the Timer Backpack is powered on.';

  @override
  String get backpackConnectStepTimer2 =>
      'In RotorHazard, open the ExpressLRS Backpack plugin settings and choose Start Backpack WiFi.';

  @override
  String get backpackConnectStepTimer3 =>
      'On your phone, join the WiFi network \"ExpressLRS Timer Backpack\" with the password \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackConnectStepAat1 => 'Power on your antenna tracker.';

  @override
  String get backpackConnectStepAat2 =>
      'Press the button on the AAT Backpack once. Its screen shows \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'On your phone, join the WiFi network \"ExpressLRS AAT Backpack\" with the password \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'The Backpack disconnected before confirming the flash, so it may not have completed. Reconnect to the Backpack\'s WiFi hotspot and check its firmware version on the dashboard. If it hasn\'t changed, flash again.';

  @override
  String get targetUnverifiedTitle => 'Target Not Verified';

  @override
  String get targetUnverifiedMessage =>
      'The Backpack did not report which firmware it runs, so the selected target cannot be checked. Only continue if you are sure it is the right target.';

  @override
  String get flashAnywayLabel => 'Flash Anyway';

  @override
  String get flashErrorOfflineFlash =>
      'Sin acceso a internet para obtener los archivos faltantes. Por favor, desconéctese del dispositivo ELRS, descargue este firmware a través del Administrador de Firmware para completar su caché e inténtelo de nuevo.';

  @override
  String get flashErrorOfflineDownload =>
      'Sin acceso a internet. No puede descargar firmware mientras esté conectado al punto de acceso del dispositivo ELRS. Por favor, desconéctese, descargue esta versión a través del Administrador de Firmware e inténtelo de nuevo.';

  @override
  String get flashErrorFlashFailed => 'Falló la actualización.';

  @override
  String get flashErrorUnconfirmed =>
      'El dispositivo se desconectó antes de confirmar la actualización, por lo que puede que no se haya completado. Esto ocurre si pierde alimentación o se reinicia durante la actualización, y ocasionalmente con una conexión WiFi débil después de una actualización exitosa. Verifica la versión del firmware en \'Configuración del Dispositivo\' y actualiza de nuevo si no ha cambiado.';

  @override
  String get flashErrorDownloadFailed => 'No se pudo descargar el firmware.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'Lost the connection to the device, so the firmware was not sent. Wait until the device shows as connected again, then retry. If it doesn\'t reconnect, rejoin the device\'s WiFi hotspot or check that it is on your WiFi network.';

  @override
  String get flashErrorInvalidImage =>
      'The firmware file failed a safety check and was not sent to the device. Delete this version in the Firmware Manager, download it again, and retry.';

  @override
  String get flashErrorWrongMagicByte =>
      'The device rejected this firmware because it isn\'t built for the device\'s chip. Nothing was written, and the device still works. Check that the selected target matches your hardware exactly, then try again.';

  @override
  String get flashErrorNotEnoughSpace =>
      'The firmware is larger than the space available on the device, so the device refused it. Nothing was written. Check that the selected target matches your hardware. If it does, flash this device with the ExpressLRS Configurator over USB or EdgeTX passthrough instead.';

  @override
  String get flashErrorUploadInterrupted =>
      'The connection dropped during the upload, so nothing was installed and the device still has its old firmware. The device stays stuck partway through the update until it restarts: unplug its power or the battery, plug it back in, reconnect to it, then flash again.';

  @override
  String get validationSsidTooLong =>
      'El SSID debe tener 32 caracteres o menos.';

  @override
  String get validationPasswordTooShort =>
      'La contraseña debe tener al menos 8 caracteres.';

  @override
  String get validationPasswordTooLong =>
      'La contraseña debe tener 63 caracteres o menos.';

  @override
  String get targetMismatchTitle => 'Incompatibilidad de Objetivo';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'The device reports that it is a $deviceProduct, but you selected $selectedProduct.\n\nThis can be fine: a device on factory or older firmware sometimes reports an earlier name for the same hardware, and some products have been renamed.\n\nIf you\'re sure the selected target is your hardware, Force Flash installs it anyway. If it\'s the wrong target, the device may not work properly until it is flashed again with the right one, which can need a USB or passthrough connection.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'The firmware target you selected is different from the one the device reports.\n\nThis can be fine: a device on factory or older firmware sometimes reports an earlier name for the same hardware, and some products have been renamed.\n\nIf you\'re sure the selected target is your hardware, Force Flash installs it anyway. If it\'s the wrong target, the device may not work properly until it is flashed again with the right one, which can need a USB or passthrough connection.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'The Backpack is running the $deviceTarget firmware target, but you selected $selectedProduct. Flashing the wrong target can leave the Backpack unusable. Are you sure you want to force flash?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'The Backpack refused this firmware because it does not match the hardware it is running. You selected $selectedProduct. Flashing the wrong target can leave the Backpack unusable. Are you sure you want to force flash?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'This Backpack reports the firmware target $deviceTarget, which the app doesn\'t recognise. Backpacks still on their factory firmware often report a name of their own, so this is common on the first flash. Make sure $selectedProduct is your hardware before flashing.';
  }

  @override
  String get forceFlashLabel => 'FORZAR ACTUALIZACIÓN';

  @override
  String get useConnectedDeviceLabel => 'Use Connected Device';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Connected device: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Target set to $targetName for the connected device';
  }

  @override
  String get noBindPhraseTitle => 'Sin Frase de Enlace';

  @override
  String get noBindPhraseMessage =>
      'No hay frase de enlace configurada. ¿Continuar con la predeterminada (vacía)?';

  @override
  String get flashSuccessSnackbar => '¡Actualización completada con éxito!';

  @override
  String get firmwareSavedSnackbar => '¡Firmware guardado con éxito!';

  @override
  String get flashSuccessMessage =>
      '¡Actualización exitosa! El dispositivo se está reiniciando.';

  @override
  String get stm32OtaWarning =>
      'Objetivo STM32 seleccionado: la actualización OTA no es compatible con este hardware. Puedes compilar y guardar este firmware localmente para actualizarlo manualmente a través de STLink o Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'DESCARGAR BINARIO';

  @override
  String get waitingForDeviceLabel => 'ESPERANDO DISPOSITIVO...';

  @override
  String get otaUnavailableLabel => 'OTA NO DISPONIBLE';

  @override
  String get doneLabel => 'HECHO';

  @override
  String get targetSelectionTitle => 'Selección de Objetivo';

  @override
  String get deviceTypeLabel => 'Tipo de Dispositivo';

  @override
  String get deviceVendorLabel => 'Fabricante del Dispositivo';

  @override
  String get regulatoryFrequencyLabel => 'Regulación y Frecuencia';

  @override
  String get deviceTargetLabel => 'Objetivo del Dispositivo';

  @override
  String get noFirmwareDownloadedButton =>
      'No hay firmware descargado. Ir al Gestor de Firmware';

  @override
  String hardwareRequiresVersion(String version) {
    return 'El hardware requiere la v$version o superior.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Descargar Firmware Compatible';

  @override
  String get firmwareVersionLabel => 'Versión de Firmware';

  @override
  String get firmwareVersionHelper =>
      'Selecciona la versión de ELRS a flashear';

  @override
  String get cachedBadge => '(En caché)';

  @override
  String errorLoadingVersions(String error) {
    return 'Error al cargar versiones: $error';
  }

  @override
  String get flashingProfileLabel => 'Perfil de Flasheo';

  @override
  String get addProfileTooltip => 'Añadir Perfil';

  @override
  String get deleteProfileTooltip => 'Eliminar Perfil';

  @override
  String get bindingPhraseHelper => 'Tu frase de enlace única';

  @override
  String get addProfileTitle => 'Añadir Perfil de Flasheo';

  @override
  String get profileNameHint => 'Nombre del Perfil (ej., Mis Quads)';

  @override
  String get addLabel => 'Añadir';

  @override
  String get deleteProfileTitle => 'Eliminar Perfil';

  @override
  String deleteProfileMessage(String name) {
    return '¿Estás seguro de que quieres eliminar el perfil \"$name\"?';
  }

  @override
  String get deleteLabel => 'Eliminar';

  @override
  String get settingsCategoryProfilesNetwork => 'Perfiles y Red';

  @override
  String get settingsCategoryAppStorage => 'Aplicación y Almacenamiento';

  @override
  String get settingsCategoryAdvancedDebug => 'Avanzado y Depuración';

  @override
  String get settingsCategoryAboutLegal => 'Acerca de y Legal';

  @override
  String get settingsSectionRegulatoryDefaults =>
      'Valores Predeterminados de Regulación';

  @override
  String get settingsSectionPreferences => 'Preferencias';

  @override
  String get settingsSectionPowerTools => 'Herramientas Avanzadas';

  @override
  String get settingsSectionDiagnostics => 'Diagnósticos';

  @override
  String get regDomainUnknown => 'Desconocido';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versiones',
      one: '1 versión',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Editar $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Introducir $field';
  }

  @override
  String get luaScriptSavedSnackbar => '¡elrs.lua guardado en el dispositivo!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Error al guardar script: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return '¡Enviado! ID de Evento: $eventId…';
  }

  @override
  String get debugReportSubmitted => '¡Informe enviado con éxito!';

  @override
  String debugReportFailed(String error) {
    return 'Error al enviar: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Error al cargar licencia: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'No se pudieron cargar las versiones del firmware.';

  @override
  String get firmwareErrorOnHotspot =>
      'No se puede descargar el firmware mientras está conectado directamente al punto de acceso WiFi del receptor. Desconéctese o use una red doméstica.';

  @override
  String get firmwareErrorCacheFull =>
      'Límite de caché alcanzado. Elimine una versión antigua.';

  @override
  String get firmwareErrorServerUnreachable =>
      'No se puede conectar con el servidor de firmware. Compruebe su conexión a internet.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Descarga interrumpida: la conexión de red se perdió. Compruebe su conexión e inténtelo de nuevo.';

  @override
  String get firmwareErrorDownloadFailed => 'Error al descargar el firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'No se pudo eliminar esta versión de firmware.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Versión $version';
  }

  @override
  String get readyForOfflineUse => 'Listo para uso sin conexión';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Almacenamiento usado: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count / $limit Versiones',
      one: '$count / $limit Versión',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Herramienta de Configuración Independiente';

  @override
  String get splashDisclaimer =>
      'No es un producto oficial de ExpressLRS.\nCompatible con firmware 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Dispositivo ELRS';

  @override
  String get unknownIpLabel => 'IP desconocida';

  @override
  String get firmwareBinariesFileType => 'Binarios de Firmware';

  @override
  String helpContentLoadFailed(String error) {
    return 'Error al cargar el contenido de ayuda: $error';
  }

  @override
  String get updateAvailableTitle => 'Actualización disponible';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'La versión $version está disponible. Estás usando la versión $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Descarga el nuevo APK y ábrelo para instalar. Tus ajustes y perfiles se mantendrán.';

  @override
  String get updateDownloadButton => 'Descargar';

  @override
  String get updateSkipVersionButton => 'Omitir esta versión';

  @override
  String get updateLaterButton => 'Más tarde';

  @override
  String get checkForUpdatesLabel => 'Buscar actualizaciones';

  @override
  String get updateUpToDateMessage => 'Estás usando la última versión.';

  @override
  String get updateCheckFailedMessage =>
      'No se pudieron buscar actualizaciones. Verifica tu conexión a internet e inténtalo de nuevo.';

  @override
  String get secureDataLostTitle => 'Ajustes guardados restablecidos';

  @override
  String get secureDataLostMessage =>
      'Tus perfiles de flasheo guardados, frase de enlace y ajustes de Wi-Fi no pudieron transferirse desde la versión anterior de la aplicación. Vuelve a introducirlos en Ajustes.';
}
