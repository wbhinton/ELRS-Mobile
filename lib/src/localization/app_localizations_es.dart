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
      'Conéctate al punto de acceso WiFi de tu dispositivo o a la misma red WiFi que él.';

  @override
  String get wifiSettingsLabel => 'Configuración WiFi';

  @override
  String get enterIpAddressLabel => 'Introducir dirección IP';

  @override
  String get connectHelpLink => 'Cómo conectar';

  @override
  String get connectHelpTitle => 'Conectar a tu dispositivo';

  @override
  String get connectHelpStep1 =>
      'Pon el dispositivo en modo WiFi. Un receptor inicia el WiFi por sí mismo unos 60 segundos después de encenderse si ningún transmisor se conecta a él. Para un transmisor, abre el script Lua de ExpressLRS en la emisora, selecciona WiFi Connectivity y luego Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'Si el dispositivo se flasheó con los datos de tu red WiFi doméstica, se conectará a ella. Mantén tu teléfono en la misma red y la aplicación encontrará el dispositivo automáticamente.';

  @override
  String get connectHelpStep3 =>
      'De lo contrario, conéctate al punto de acceso WiFi propio del dispositivo: \"ExpressLRS RX\" para un receptor o \"ExpressLRS TX\" para un transmisor, con la contraseña \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      '¿Sigues sin encontrarlo? Introduce la dirección IP del dispositivo. En su propio punto de acceso es 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'No se pudo abrir la configuración WiFi. Ábrela desde los ajustes de tu teléfono para unirte al punto de acceso del dispositivo.';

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
  String get regulatoryDomainSubGhzLabel =>
      'Dominio reglamentario (900/433 MHz)';

  @override
  String get regulatoryDomain2400Label => 'Dominio reglamentario (2,4 GHz)';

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
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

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
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Chip incompatible: este firmware está diseñado para $targetChip, pero el dispositivo conectado es $deviceChip. Seleccione un objetivo para el mismo chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'receptor o transmisor';

  @override
  String get deviceKindBackpack => 'Mochila (Backpack)';

  @override
  String get deviceKindTxBackpack => 'Mochila TX';

  @override
  String get deviceKindVrxBackpack => 'Mochila VRx';

  @override
  String get deviceKindTimerBackpack => 'Mochila de temporizador';

  @override
  String get deviceKindAatBackpack => 'Mochila AAT';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'El dispositivo conectado es un receptor o transmisor, no una mochila (Backpack). El firmware de la mochila es exclusivo para el chip Wi-Fi independiente y dejaría este dispositivo inutilizable. Conéctate al punto de acceso de la mochila o cambia al firmware de receptor/transmisor.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'El dispositivo conectado es un $kind, no un receptor o transmisor. La mochila es un chip Wi-Fi independiente con su propio firmware, y el firmware de receptor/transmisor la dejaría inutilizable. Cambia al firmware de la mochila o conéctate al punto de acceso de tu receptor o transmisor.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'El dispositivo conectado es un $found, pero este firmware es para un $expected. Cada tipo de mochila ejecuta únicamente su propio firmware. Selecciona el firmware que coincida con el dispositivo conectado.';
  }

  @override
  String get backpackTypeLabel => 'Tipo de mochila';

  @override
  String get backpackConnectHelpLink => '¿Cómo me conecto a mi mochila?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Conéctate a tu $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Enciende tu emisora con el módulo TX instalado.';

  @override
  String get backpackConnectStepTx2 =>
      'En el script Lua de ExpressLRS de la emisora, abre WiFi Connectivity (Conectividad Wi-Fi) y selecciona Enable Backpack WiFi (Habilitar Wi-Fi del Backpack).';

  @override
  String get backpackConnectStepTx3 =>
      'En tu teléfono, conéctate a la red Wi-Fi \"ExpressLRS TX Backpack\" con la contraseña \"expresslrs\". No te conectes a \"ExpressLRS TX\": no puede actualizar el Backpack.';

  @override
  String get backpackConnectStepTx4 =>
      'Vuelve a esta aplicación. El Backpack se detectará automáticamente.';

  @override
  String get backpackConnectStepVrx1 =>
      'Enciende tus gafas o receptor de vídeo, y tu emisora con el módulo TX instalado. El Backpack debe estar vinculado (bound) a ese TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'En el script Lua de ExpressLRS de la emisora, abre WiFi Connectivity (Conectividad Wi-Fi) y selecciona Enable VRx WiFi (Habilitar Wi-Fi del VRx).';

  @override
  String get backpackConnectStepVrx3 =>
      'En tu teléfono, conéctate a la red Wi-Fi \"ExpressLRS VRx Backpack\" con la contraseña \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Vuelve a esta aplicación. El Backpack se detectará automáticamente.';

  @override
  String get backpackConnectStepTimer1 =>
      'Asegúrate de que tu cronómetro de carreras con el Timer Backpack esté encendido.';

  @override
  String get backpackConnectStepTimer2 =>
      'En RotorHazard, abre la configuración del complemento ExpressLRS Backpack y selecciona Start Backpack WiFi (Iniciar Wi-Fi del Backpack).';

  @override
  String get backpackConnectStepTimer3 =>
      'En tu teléfono, conéctate a la red Wi-Fi \"ExpressLRS Timer Backpack\" con la contraseña \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Vuelve a esta aplicación. El Backpack se detectará automáticamente.';

  @override
  String get backpackConnectStepAat1 => 'Enciende tu rastreador de antena.';

  @override
  String get backpackConnectStepAat2 =>
      'Presiona el botón del AAT Backpack una vez. Su pantalla muestra \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'En tu teléfono, conéctate a la red WiFi \"ExpressLRS AAT Backpack\" con la contraseña \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Regresa a esta aplicación. El Backpack se detectará automáticamente.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'El Backpack se desconectó antes de confirmar la actualización, por lo que es posible que no se haya completado. Vuelve a conectar al punto de acceso WiFi del Backpack y verifica su versión de firmware en el panel de control. Si no ha cambiado, vuelve a actualizar.';

  @override
  String get targetUnverifiedTitle => 'Destino no verificado';

  @override
  String get targetUnverifiedMessage =>
      'El Backpack no informó qué firmware ejecuta, por lo que no se puede verificar el destino seleccionado. Continúa únicamente si estás seguro de que es el destino correcto.';

  @override
  String get flashAnywayLabel => 'Actualizar de todos modos';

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
      'Se perdió la conexión con el dispositivo, por lo que no se envió el firmware. Espera a que el dispositivo aparezca como conectado nuevamente e inténtalo de nuevo. Si no se reconecta, vuelve a unirte al punto de acceso WiFi del dispositivo o comprueba que esté en tu red WiFi.';

  @override
  String get flashErrorInvalidImage =>
      'El archivo de firmware no pasó una comprobación de seguridad y no se envió al dispositivo. Elimina esta versión en el Administrador de firmware, descárgala de nuevo e inténtalo otra vez.';

  @override
  String get flashErrorWrongMagicByte =>
      'El dispositivo rechazó este firmware porque no está diseñado para su chip. No se escribió nada y el dispositivo sigue funcionando. Comprueba que el destino seleccionado coincida exactamente con tu hardware y vuelve a intentarlo.';

  @override
  String get flashErrorNotEnoughSpace =>
      'El firmware es más grande que el espacio disponible en el dispositivo, por lo que este lo ha rechazado. No se ha escrito nada. Comprueba que el objetivo seleccionado coincide con tu hardware. Si es así, flashea este dispositivo con ExpressLRS Configurator mediante USB o EdgeTX passthrough.';

  @override
  String get flashErrorUploadInterrupted =>
      'La conexión se interrumpió durante la subida, por lo que no se ha instalado nada y el dispositivo sigue con su firmware anterior. El dispositivo se queda bloqueado a mitad de la actualización hasta que se reinicia: desconecta su alimentación o la batería, vuelve a conectarla, reconéctate a él y vuelve a flashear.';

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
    return 'El dispositivo informa de que es un $deviceProduct, pero has seleccionado $selectedProduct.\n\nEsto puede ser normal: un dispositivo con el firmware de fábrica o anterior a veces informa de un nombre anterior para el mismo hardware, y algunos productos han sido rebautizados.\n\nSi estás seguro de que el objetivo seleccionado es tu hardware, Forzar flasheo lo instalará de todos modos. Si es el objetivo incorrecto, es posible que el dispositivo no funcione correctamente hasta que se vuelva a flashear con el correcto, lo que puede requerir una conexión USB o passthrough.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'El objetivo de firmware que has seleccionado es diferente del que informa el dispositivo.\n\nEsto puede ser normal: un dispositivo con el firmware de fábrica o anterior a veces informa de un nombre anterior para el mismo hardware, y algunos productos han sido rebautizados.\n\nSi estás seguro de que el objetivo seleccionado es tu hardware, Forzar flasheo lo instalará de todos modos. Si es el objetivo incorrecto, es posible que el dispositivo no funcione correctamente hasta que se vuelva a flashear con el correcto, lo que puede requerir una conexión USB o passthrough.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'El Backpack está ejecutando el objetivo de firmware $deviceTarget, pero has seleccionado $selectedProduct. Flashear el objetivo incorrecto puede dejar el Backpack inutilizable. ¿Estás seguro de que quieres forzar el flasheo?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'El Backpack ha rechazado este firmware porque no coincide con el hardware en el que se está ejecutando. Has seleccionado $selectedProduct. Flashear el objetivo incorrecto puede dejar el Backpack inutilizable. ¿Estás seguro de que deseas forzar el flasheo?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Este Backpack informa del objetivo de firmware $deviceTarget, que la aplicación no reconoce. Los Backpacks que aún tienen su firmware de fábrica a menudo informan de un nombre propio, por lo que esto es común en el primer flasheo. Asegúrate de que $selectedProduct es tu hardware antes de flashear.';
  }

  @override
  String get forceFlashLabel => 'FORZAR ACTUALIZACIÓN';

  @override
  String get useConnectedDeviceLabel => 'Usar dispositivo conectado';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Dispositivo conectado: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Objetivo establecido en $targetName para el dispositivo conectado';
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
      other: '$count versiones de cada para firmware de RX/TX y Backpack',
      one: '1 versión de cada para firmware de RX/TX y Backpack',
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
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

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
