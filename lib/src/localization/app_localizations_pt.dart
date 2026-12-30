// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Frase de Ligação';

  @override
  String get networkSsidLabel => 'SSID do WiFi';

  @override
  String get flashingButtonLabel => 'Gravar Firmware';

  @override
  String get flashingStatusLocating => 'Localizando Firmware';

  @override
  String get flashingStatusUnpacking => 'Desempacotando Firmware';

  @override
  String get flashingStatusDownloading => 'A Transferir Firmware';

  @override
  String get flashingStatusBuilding => 'Compilando Firmware';

  @override
  String get flashingStatusUploading => 'A Carregar para o Dispositivo';

  @override
  String get flashingStatusFinalizing =>
      'A Escrever no Dispositivo — Por favor, Aguarde';

  @override
  String get flashDeviceLabel => 'Gravar Dispositivo';

  @override
  String get deviceConfigLabel => 'Configuração do Dispositivo';

  @override
  String get firmwareManagerLabel => 'Gestor de Firmware';

  @override
  String get settingsLabel => 'Definições';

  @override
  String get helpSupportLabel => 'Ajuda e Suporte';

  @override
  String get noDeviceFoundLabel => 'Nenhum Dispositivo Encontrado';

  @override
  String get retryLabel => 'Tentar Novamente';

  @override
  String get noDeviceFoundHint =>
      'Conecte-se ao ponto de acesso WiFi do seu dispositivo ou à mesma rede WiFi que ele.';

  @override
  String get wifiSettingsLabel => 'Configurações de WiFi';

  @override
  String get enterIpAddressLabel => 'Digitar endereço IP';

  @override
  String get connectHelpLink => 'Como conectar';

  @override
  String get connectHelpTitle => 'Conecte-se ao seu dispositivo';

  @override
  String get connectHelpStep1 =>
      'Coloque o dispositivo no modo WiFi. Um receptor inicia o WiFi sozinho cerca de 60 segundos após ser ligado, caso nenhum transmissor se conecte a ele. Para um transmissor, abra o script Lua do ExpressLRS no rádio, escolha \"WiFi Connectivity\" (Conectividade WiFi) e depois \"Enable WiFi\" (Ativar WiFi).';

  @override
  String get connectHelpStep2 =>
      'Se o dispositivo foi gravado com os dados da sua rede WiFi residencial, ele se conectará a ela. Mantenha seu telefone na mesma rede e o aplicativo encontrará o dispositivo automaticamente.';

  @override
  String get connectHelpStep3 =>
      'Caso contrário, conecte-se ao ponto de acesso WiFi próprio do dispositivo: \"ExpressLRS RX\" para um receptor ou \"ExpressLRS TX\" para um transmissor, com a senha \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Ainda não o encontrou? Digite o endereço IP do dispositivo. No ponto de acesso próprio do dispositivo, ele é 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Não foi possível abrir as configurações de WiFi. Abra-as nas configurações do seu telefone para se conectar ao ponto de acesso do dispositivo.';

  @override
  String get manualConnectionLabel => 'Conexão Manual';

  @override
  String get manualIpOverrideLabel => 'Sobrescrita Manual de IP';

  @override
  String get connectLabel => 'Conectar';

  @override
  String get cancelLabel => 'Cancelar';

  @override
  String get matchedLabel => 'Coincidente';

  @override
  String get mismatchLabel => 'Incompatibilidade';

  @override
  String connectedLabel(String ip) {
    return 'Conectado: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Domínio Padrão 2.4GHz';

  @override
  String get defaultSubGHzDomainLabel => 'Domínio Padrão Sub-GHz';

  @override
  String get globalBindingPhraseLabel => 'Frase de Ligação Global';

  @override
  String get homeWifiSsidLabel => 'SSID do WiFi Doméstico';

  @override
  String get homeWifiPasswordLabel => 'Palavra-passe do WiFi Doméstico';

  @override
  String get manageCachedFirmwareLabel => 'Gerir Firmware em Cache';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Descarregar ou apagar firmware offline';

  @override
  String get maxCachedVersionsLabel => 'Máximo de Versões em Cache';

  @override
  String get clearFirmwareCacheLabel => 'Limpar Cache de Firmware';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Apagar todos os ficheiros de firmware descarregados';

  @override
  String get clearLabel => 'LIMPAR';

  @override
  String get appVersionLabel => 'Versão da Aplicação';

  @override
  String get legalLicenseLabel => 'Informação Legal e Licença';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Aviso legal padrão e Licença GPLv3';

  @override
  String get supportDevelopmentLabel => 'Apoiar o Desenvolvimento';

  @override
  String get supportDevelopmentSubtitle => 'Apoie o desenvolvedor via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Partilhar Análises';

  @override
  String get shareAnalyticsSubtitle =>
      'Ajude a melhorar a aplicação ao partilhar dados de utilização anónimos';

  @override
  String get expertModeLabel => 'Modo Especialista';

  @override
  String get expertModeSubtitle =>
      'Ativar gestão avançada de firmware e descargas';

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
  String get submitDebugReportLabel =>
      'Enviar Relatório de Depuração para Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Ajude-nos a corrigir erros partilhando registos de sistema anónimos';

  @override
  String get clearFirmwareCacheTitle => 'Limpar Cache de Firmware?';

  @override
  String get clearFirmwareCacheMessage =>
      'Isto irá apagar todos os ficheiros zip de firmware descarregados. Terá de os descarregar novamente se quiser gravar offline.';

  @override
  String get clearAllLabel => 'LIMPAR TUDO';

  @override
  String get submitDebugReportTitle => 'Enviar Relatório de Depuração';

  @override
  String get submitDebugReportMessage =>
      'Isto irá enviar as informações do seu dispositivo e os registos da aplicação para o Sentry para depuração. Não serão incluídas informações pessoais, como Frases de Ligação ou palavras-passe de WiFi.';

  @override
  String get describeIssueHint =>
      'Por favor, descreva o problema que está a experienciar...';

  @override
  String get proceedLabel => 'Continuar';

  @override
  String get submittingReportProgress => 'A enviar relatório…';

  @override
  String get saveLabel => 'Guardar';

  @override
  String get notSetLabel => 'Não definido';

  @override
  String get languageOverrideLabel => 'Idioma';

  @override
  String get languageOverrideSystemDefault => 'Padrão do Sistema';

  @override
  String get legalNoticeSectionTitle => 'Aviso Legal';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile é um projeto de código aberto e gratuito (FOSS) desenvolvido independentemente por Weston Hinton. Este projeto não é um produto oficial da ExpressLRS LLC e não é oficialmente suportado, endossado ou certificado pela equipa de desenvolvimento do ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle => 'Aviso de Marca Registrada';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS e o logótipo ExpressLRS são marcas registradas da ExpressLRS LLC. O uso dessas marcas destina-se apenas a fins descritivos e de compatibilidade. Para o configurador e documentação oficiais do ExpressLRS, visite expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Suporte Oficial';

  @override
  String get officialSupportSectionText =>
      'Apoie o projeto oficial ExpressLRS: ';

  @override
  String get donateOpenCollectiveLabel => 'Doar via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Licença de Software';

  @override
  String get gplv3NoticeText =>
      'Este projeto está licenciado sob a GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Guia de Flashing';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Recursos';

  @override
  String get resourceCommunitySupport => 'Comunidade e Suporte';

  @override
  String get resourceDiscordCommunity => 'Comunidade Discord';

  @override
  String get resourceJoinDiscord => 'Entre no Discord do ELRS';

  @override
  String get resourceGithubRepo => 'Repositório GitHub';

  @override
  String get resourceFlashRecovery => 'Recuperação de Flash';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Se o seu dispositivo parecer não responder após um flash falhado:';

  @override
  String get resourceRecoveryStep1 =>
      'Mantenha o botão BOOT pressionado enquanto liga via USB para entrar no modo bootloader.';

  @override
  String get resourceRecoveryStep2 =>
      'Use o ELRS Web Flasher em expresslrs.org/flasher para regravar (re-flash) via USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Para dispositivos com capacidade WiFi, mantenha o botão BOOT pressionado por 60 segundos para ativar o modo de recuperação do Hotspot WiFi.';

  @override
  String get resourceRecoveryStep4 =>
      'Junte-se ao canal #help no Discord do ELRS — a comunidade geralmente consegue recuperar qualquer dispositivo.';

  @override
  String get resourceBardwellGuideRecommended =>
      'O guia de recuperação (unbricking) de Joshua Bardwell é altamente recomendado:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Vídeo de Recuperação';

  @override
  String get resourceLegalLiability => 'Questões Legais e Responsabilidade';

  @override
  String get resourceLiabilityDisclaimerText =>
      'O ELRS Mobile é fornecido como está, sem garantia de qualquer tipo. Os desenvolvedores não são responsáveis por quaisquer danos, perda de dados ou hardware não funcional resultantes do uso desta aplicação, incluindo, entre outros, recetores, transmissores ou controladores de voo \'brickados\'.\n\nAo usar esta aplicação, aceita total responsabilidade pelo seu hardware.';

  @override
  String get resourceViewFullDisclaimerButton => 'Ver Aviso Legal Completo';

  @override
  String get disclaimerTitle => 'Uso por Sua Conta e Risco';

  @override
  String get disclaimerHeader =>
      'O ELRS Mobile é fornecido como está, sem garantia de qualquer tipo.';

  @override
  String get disclaimerLiability =>
      'Os desenvolvedores não são responsáveis por quaisquer danos, perda de dados ou hardware não funcional resultantes do uso desta aplicação, incluindo, mas não se limitando a, receptores, transmissores ou controladores de voo danificados (bricked).';

  @override
  String get disclaimerAgreement =>
      'Ao usar este aplicativo, você confirma que entende os riscos de flashar firmware personalizado e aceita total responsabilidade pelo seu hardware.';

  @override
  String get disclaimerVerification =>
      'Sempre verifique o alvo e a versão do firmware antes de flashar. Mantenha um registro do seu firmware original, se possível.';

  @override
  String get disclaimerUnderstand => 'Compreendo';

  @override
  String get optionsTitle => 'Opções de Firmware';

  @override
  String get optionsSubtitle =>
      'Configure a ligação (binding) e as credenciais de rede.';

  @override
  String get wifiPasswordLabel => 'Senha do Wi-Fi';

  @override
  String get wifiOnIntervalLabel => 'Intervalo de Ativação Automática do Wi-Fi';

  @override
  String get regulatoryDomainLabel => 'Domínio Regulatório';

  @override
  String get regulatoryDomainSubGhzLabel => 'Domínio Regulatório (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Domínio Regulatório (2.4GHz)';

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
  String get regDomainUs433 => 'EUA (433MHz)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Firmware Guardado';

  @override
  String get flashErrorNoTarget => 'Por favor, selecione um dispositivo alvo.';

  @override
  String get flashErrorNoVersion =>
      'Por favor, selecione uma versão de firmware.';

  @override
  String get flashErrorNoDevice =>
      'Não é possível fazer flash: nenhum dispositivo ELRS conectado.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Chip incompatível: este firmware foi criado para $targetChip, mas o dispositivo conectado é $deviceChip. Selecione um alvo para o mesmo chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'receptor ou transmissor';

  @override
  String get deviceKindBackpack => 'Mochila (Backpack)';

  @override
  String get deviceKindTxBackpack => 'Mochila TX';

  @override
  String get deviceKindVrxBackpack => 'Mochila VRx';

  @override
  String get deviceKindTimerBackpack => 'Mochila de Timer';

  @override
  String get deviceKindAatBackpack => 'Mochila AAT';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'O dispositivo conectado é um receptor ou transmissor, não uma Mochila (Backpack). O firmware de Mochila é apenas para o chip WiFi separado da Mochila e deixaria este dispositivo inutilizável. Conecte-se ao hotspot da própria Mochila ou mude para o firmware de receptor/transmissor.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'O dispositivo conectado é um(a) $kind, não um receptor ou transmissor. Uma Mochila é um chip WiFi separado com seu próprio firmware, e o firmware de receptor/transmissor o deixará inutilizável. Mude para o firmware de Mochila ou conecte-se ao hotspot do seu receptor ou transmissor.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'O dispositivo conectado é um(a) $found, mas este firmware é para um(a) $expected. Cada tipo de Mochila executa apenas seu próprio firmware. Selecione o firmware compatível com o dispositivo conectado.';
  }

  @override
  String get backpackTypeLabel => 'Tipo de Mochila';

  @override
  String get backpackConnectHelpLink => 'Como me conecto à minha Mochila?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Conecte-se à sua $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Ligue seu rádio com o módulo TX instalado.';

  @override
  String get backpackConnectStepTx2 =>
      'No script Lua do ExpressLRS no rádio, abra o menu WiFi Connectivity (Conectividade Wi-Fi) e escolha Enable Backpack WiFi (Ativar Wi-Fi do Backpack).';

  @override
  String get backpackConnectStepTx3 =>
      'No seu telemóvel/celular, ligue-se à rede Wi-Fi \"ExpressLRS TX Backpack\" com a palavra-passe/senha \"expresslrs\". Não se ligue a \"ExpressLRS TX\": esta não consegue atualizar o Backpack.';

  @override
  String get backpackConnectStepTx4 =>
      'Regresse a esta aplicação. O Backpack será encontrado automaticamente.';

  @override
  String get backpackConnectStepVrx1 =>
      'Ligue os seus óculos (goggles) ou recetor de vídeo, e o seu rádio com o módulo TX instalado. O Backpack deve estar emparelhado com esse TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'No script Lua do ExpressLRS no rádio, abra o menu WiFi Connectivity (Conectividade Wi-Fi) e escolha Enable VRx WiFi (Ativar Wi-Fi do VRx).';

  @override
  String get backpackConnectStepVrx3 =>
      'No seu telemóvel/celular, ligue-se à rede Wi-Fi \"ExpressLRS VRx Backpack\" com a palavra-passe/senha \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Regresse a esta aplicação. O Backpack será encontrado automaticamente.';

  @override
  String get backpackConnectStepTimer1 =>
      'Certifique-se de que o seu cronómetro de corridas com o Timer Backpack está ligado.';

  @override
  String get backpackConnectStepTimer2 =>
      'No RotorHazard, abra as definições/configurações do plugin do ExpressLRS Backpack e escolha Start Backpack WiFi (Iniciar Wi-Fi do Backpack).';

  @override
  String get backpackConnectStepTimer3 =>
      'No seu telemóvel/celular, ligue-se à rede Wi-Fi \"ExpressLRS Timer Backpack\" com a palavra-passe/senha \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Regresse a esta aplicação. O Backpack será encontrado automaticamente.';

  @override
  String get backpackConnectStepAat1 => 'Ligue o seu rastreador de antena.';

  @override
  String get backpackConnectStepAat2 =>
      'Pressione o botão no AAT Backpack uma vez. A tela dele exibirá \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'No seu telefone, conecte-se à rede Wi-Fi \"ExpressLRS AAT Backpack\" usando a senha \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Retorne a este aplicativo. O Backpack será encontrado automaticamente.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'O Backpack desconectou antes de confirmar a atualização, portanto pode não ter sido concluída. Reconecte-se ao ponto de acesso Wi-Fi do Backpack e verifique a versão do firmware no painel. Se não tiver alterado, atualize novamente.';

  @override
  String get targetUnverifiedTitle => 'Alvo Não Verificado';

  @override
  String get targetUnverifiedMessage =>
      'O Backpack não informou qual firmware está executando, portanto o alvo selecionado não pôde ser verificado. Continue apenas se tiver certeza de que é o alvo correto.';

  @override
  String get flashAnywayLabel => 'Atualizar Mesmo Assim';

  @override
  String get flashErrorOfflineFlash =>
      'Sem acesso à internet para obter os ficheiros em falta. Por favor, desconecte-se do dispositivo ELRS, transfira este firmware através do Gestor de Firmware para completar a sua cache, e tente novamente.';

  @override
  String get flashErrorOfflineDownload =>
      'Sem acesso à internet. Não pode transferir firmware enquanto estiver conectado ao hotspot do dispositivo ELRS. Por favor, desconecte-se, transfira esta versão através do Gestor de Firmware, e tente novamente.';

  @override
  String get flashErrorFlashFailed => 'Falha na gravação.';

  @override
  String get flashErrorUnconfirmed =>
      'O dispositivo foi desconectado antes de confirmar a gravação, por isso pode não ter sido concluída. Isso acontece se ele perder energia ou reiniciar no meio da gravação, e ocasionalmente em uma conexão Wi-Fi fraca após uma gravação bem-sucedida. Verifique a versão do firmware em Configurações do Dispositivo e grave novamente se não tiver sido alterada.';

  @override
  String get flashErrorDownloadFailed => 'Falha ao baixar o firmware.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'A conexão com o dispositivo foi perdida, portanto o firmware não foi enviado. Aguarde até que o dispositivo seja exibido como conectado novamente e tente outra vez. Se ele não reconectar, reconecte-se ao ponto de acesso Wi-Fi do dispositivo ou verifique se ele está na sua rede Wi-Fi.';

  @override
  String get flashErrorInvalidImage =>
      'O arquivo de firmware falhou em uma verificação de segurança e não foi enviado para o dispositivo. Exclua esta versão no Gerenciador de Firmware, baixe-a novamente e tente outra vez.';

  @override
  String get flashErrorWrongMagicByte =>
      'O dispositivo rejeitou este firmware porque ele não foi compilado para o chip do dispositivo. Nada foi gravado e o dispositivo continua funcionando. Verifique se o alvo selecionado corresponde exatamente ao seu hardware e tente novamente.';

  @override
  String get flashErrorNotEnoughSpace =>
      'O firmware é maior do que o espaço disponível no dispositivo, portanto o dispositivo o recusou. Nada foi gravado. Verifique se o alvo selecionado corresponde ao seu hardware. Se corresponder, grave este dispositivo usando o ExpressLRS Configurator via USB ou EdgeTX passthrough.';

  @override
  String get flashErrorUploadInterrupted =>
      'A conexão caiu durante o envio, portanto nada foi instalado e o dispositivo ainda está com o firmware antigo. O dispositivo fica travado no meio da atualização até ser reiniciado: desconecte a alimentação ou a bateria, conecte-a novamente, reconecte-se a ele e tente gravar novamente.';

  @override
  String get validationSsidTooLong => 'O SSID deve ter 32 caracteres ou menos';

  @override
  String get validationPasswordTooShort =>
      'A senha deve ter pelo menos 8 caracteres';

  @override
  String get validationPasswordTooLong =>
      'A senha deve ter 63 caracteres ou menos';

  @override
  String get targetMismatchTitle => 'Incompatibilidade de Alvo';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'O dispositivo relata que é um $deviceProduct, mas você selecionou $selectedProduct.\n\nIsso pode não ser um problema: um dispositivo com firmware de fábrica ou mais antigo às vezes relata um nome anterior para o mesmo hardware, e alguns produtos foram renomeados.\n\nSe você tiver certeza de que o alvo selecionado é o seu hardware, o Forçar Gravação o instalará mesmo assim. Se for o alvo errado, o dispositivo pode não funcionar corretamente até que seja gravado novamente com o correto, o que pode exigir uma conexão USB ou passthrough.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'O alvo de firmware selecionado é diferente do relatado pelo dispositivo.\n\nIsso pode não ser um problema: um dispositivo com firmware de fábrica ou mais antigo às vezes relata um nome anterior para o mesmo hardware, e alguns produtos foram renomeados.\n\nSe você tiver certeza de que o alvo selecionado é o seu hardware, o Forçar Gravação o instalará mesmo assim. Se for o alvo errado, o dispositivo pode não funcionar corretamente até que seja gravado novamente com o correto, o que pode exigir uma conexão USB ou passthrough.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'O Backpack está executando o alvo de firmware $deviceTarget, mas você selecionou $selectedProduct. Gravar o alvo incorreto pode deixar o Backpack inutilizável. Tem certeza de que deseja forçar a gravação?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'O Backpack recusou este firmware porque ele não corresponde ao hardware em execução. Você selecionou $selectedProduct. Gravar o alvo errado pode deixar o Backpack inutilizável. Tem certeza de que deseja forçar a gravação?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Este Backpack relata o alvo de firmware $deviceTarget, que o aplicativo não reconhece. Backpacks ainda com o firmware de fábrica geralmente relatam um nome próprio, portanto, isso é comum na primeira gravação. Certifique-se de que $selectedProduct seja o seu hardware antes de gravar.';
  }

  @override
  String get forceFlashLabel => 'FORÇAR GRAVAÇÃO';

  @override
  String get useConnectedDeviceLabel => 'Usar Dispositivo Conectado';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Dispositivo conectado: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Alvo definido como $targetName para o dispositivo conectado';
  }

  @override
  String get noBindPhraseTitle => 'Sem Frase de Vinculação';

  @override
  String get noBindPhraseMessage =>
      'Nenhuma frase de vinculação definida. Continuar com a padrão (vazia)?';

  @override
  String get flashSuccessSnackbar => 'Gravação concluída com sucesso!';

  @override
  String get firmwareSavedSnackbar => 'Firmware salvo com sucesso!';

  @override
  String get flashSuccessMessage =>
      'Gravação bem-sucedida! O dispositivo está reiniciando.';

  @override
  String get stm32OtaWarning =>
      'Alvo STM32 selecionado: Gravação OTA não é suportada para este hardware. Você pode compilar e salvar este firmware localmente para gravar manualmente via STLink ou Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'BAIXAR BINÁRIO';

  @override
  String get waitingForDeviceLabel => 'AGUARDANDO DISPOSITIVO...';

  @override
  String get otaUnavailableLabel => 'OTA Indisponível';

  @override
  String get doneLabel => 'PRONTO';

  @override
  String get targetSelectionTitle => 'Seleção do Alvo';

  @override
  String get deviceTypeLabel => 'Tipo de Dispositivo';

  @override
  String get deviceVendorLabel => 'Fabricante do Dispositivo';

  @override
  String get regulatoryFrequencyLabel => 'Regulamentação e Frequência';

  @override
  String get deviceTargetLabel => 'Alvo do Dispositivo';

  @override
  String get noFirmwareDownloadedButton =>
      'Nenhum firmware baixado. Ir para o Gerenciador de Firmware';

  @override
  String hardwareRequiresVersion(String version) {
    return 'O hardware requer v$version ou mais recente.';
  }

  @override
  String get downloadCompatibleFirmwareButton => 'Baixar Firmware Compatível';

  @override
  String get firmwareVersionLabel => 'Versão do Firmware';

  @override
  String get firmwareVersionHelper => 'Selecione a versão ELRS para flashar';

  @override
  String get cachedBadge => '(Em cache)';

  @override
  String errorLoadingVersions(String error) {
    return 'Erro ao carregar versões: $error';
  }

  @override
  String get flashingProfileLabel => 'Perfil de Flashing';

  @override
  String get addProfileTooltip => 'Adicionar Perfil';

  @override
  String get deleteProfileTooltip => 'Excluir Perfil';

  @override
  String get bindingPhraseHelper => 'Sua frase de ligação única';

  @override
  String get addProfileTitle => 'Adicionar Perfil de Flashing';

  @override
  String get profileNameHint => 'Nome do Perfil (ex.: Meus Quads)';

  @override
  String get addLabel => 'Adicionar';

  @override
  String get deleteProfileTitle => 'Excluir Perfil';

  @override
  String deleteProfileMessage(String name) {
    return 'Tem certeza de que deseja excluir o perfil \"$name\"?';
  }

  @override
  String get deleteLabel => 'Excluir';

  @override
  String get settingsCategoryProfilesNetwork => 'Perfis e Rede';

  @override
  String get settingsCategoryAppStorage => 'App e Armazenamento';

  @override
  String get settingsCategoryAdvancedDebug => 'Avançado e Depuração';

  @override
  String get settingsCategoryAboutLegal => 'Sobre e Legal';

  @override
  String get settingsSectionRegulatoryDefaults => 'Predefinições Regulatórias';

  @override
  String get settingsSectionPreferences => 'Preferências';

  @override
  String get settingsSectionPowerTools => 'Ferramentas Avançadas';

  @override
  String get settingsSectionDiagnostics => 'Diagnósticos';

  @override
  String get regDomainUnknown => 'Desconhecido';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versões para cada firmware de RX/TX e Backpack',
      one: '1 versão para cada firmware de RX/TX e Backpack',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Editar $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Introduza $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua guardado no dispositivo!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Falha ao guardar o script: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Enviado! ID do Evento: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Relatório enviado com sucesso!';

  @override
  String debugReportFailed(String error) {
    return 'Falha ao enviar: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Erro ao carregar licença: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Não foi possível carregar as versões de firmware.';

  @override
  String get firmwareErrorOnHotspot =>
      'Não é possível baixar o firmware enquanto conectado diretamente ao hotspot Wi-Fi do receptor. Desconecte-se ou use uma rede doméstica.';

  @override
  String get firmwareErrorCacheFull =>
      'Limite de cache atingido. Exclua uma versão antiga.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Não foi possível conectar ao servidor de firmware. Verifique sua conexão com a internet.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Download interrompido: a conexão de rede foi perdida. Verifique sua conexão e tente novamente.';

  @override
  String get firmwareErrorDownloadFailed => 'Falha ao baixar o firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Não foi possível excluir esta versão do firmware.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Versão $version';
  }

  @override
  String get readyForOfflineUse => 'Pronto para uso offline';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Armazenamento Usado: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count / $limit Versões',
      one: '$count / $limit Versão',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Ferramenta de Configuração Independente';

  @override
  String get splashDisclaimer =>
      'Não é um produto oficial ExpressLRS.\nCompatível com firmware 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Dispositivo ELRS';

  @override
  String get unknownIpLabel => 'IP Desconhecido';

  @override
  String get firmwareBinariesFileType => 'Binários de Firmware';

  @override
  String helpContentLoadFailed(String error) {
    return 'Erro ao carregar conteúdo de ajuda: $error';
  }

  @override
  String get updateAvailableTitle => 'Atualização Disponível';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'A versão $version está disponível. Você está usando a versão $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Baixe o novo APK e abra-o para instalar. Suas configurações e perfis serão mantidos.';

  @override
  String get updateDownloadButton => 'Baixar';

  @override
  String get updateSkipVersionButton => 'Ignorar Esta Versão';

  @override
  String get updateLaterButton => 'Mais Tarde';

  @override
  String get checkForUpdatesLabel => 'Verificar Atualizações';

  @override
  String get updateUpToDateMessage => 'Você está usando a versão mais recente.';

  @override
  String get updateCheckFailedMessage =>
      'Não foi possível verificar atualizações. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get secureDataLostTitle => 'Configurações Salvas Redefinidas';

  @override
  String get secureDataLostMessage =>
      'Seus perfis de flashing salvos, frase de binding e configurações de Wi-Fi não puderam ser transferidos da versão anterior do aplicativo que você atualizou. Por favor, insira-os novamente em Configurações.';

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
