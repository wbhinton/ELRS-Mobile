// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Phrase d\'appairage';

  @override
  String get networkSsidLabel => 'SSID Wi-Fi';

  @override
  String get flashingButtonLabel => 'Flasher';

  @override
  String get flashingStatusLocating => 'Localisation du firmware';

  @override
  String get flashingStatusUnpacking => 'Décompression du firmware';

  @override
  String get flashingStatusDownloading => 'Téléchargement du firmware';

  @override
  String get flashingStatusBuilding => 'Construction du firmware';

  @override
  String get flashingStatusUploading => 'Transfert vers l\'appareil';

  @override
  String get flashingStatusFinalizing =>
      'Écriture sur l\'appareil — Veuillez patienter';

  @override
  String get flashDeviceLabel => 'Flasher le dispositif';

  @override
  String get deviceConfigLabel => 'Configuration de l\'appareil';

  @override
  String get firmwareManagerLabel => 'Gestionnaire de micrologiciels';

  @override
  String get settingsLabel => 'Paramètres';

  @override
  String get helpSupportLabel => 'Aide et support';

  @override
  String get noDeviceFoundLabel => 'Aucun appareil trouvé';

  @override
  String get retryLabel => 'Réessayer';

  @override
  String get noDeviceFoundHint =>
      'Rejoignez le point d\'accès WiFi de votre appareil ou le même réseau WiFi que lui.';

  @override
  String get wifiSettingsLabel => 'Paramètres WiFi';

  @override
  String get enterIpAddressLabel => 'Entrer l\'adresse IP';

  @override
  String get connectHelpLink => 'Comment se connecter';

  @override
  String get connectHelpTitle => 'Se connecter à votre appareil';

  @override
  String get connectHelpStep1 =>
      'Mettez l\'appareil en mode WiFi. Un récepteur active automatiquement le WiFi environ 60 secondes après sa mise sous tension si aucun émetteur ne s\'y connecte. Pour un émetteur, ouvrez le script Lua ExpressLRS sur la radio, puis choisissez WiFi Connectivity (Connexion WiFi) et enfin Enable WiFi (Activer le WiFi).';

  @override
  String get connectHelpStep2 =>
      'Si l\'appareil a été flasché avec les identifiants de votre WiFi domestique, il s\'y connectera. Gardez votre téléphone sur le même réseau et l\'application trouvera l\'appareil d\'elle-même.';

  @override
  String get connectHelpStep3 =>
      'Sinon, rejoignez le point d\'accès WiFi de l\'appareil : \"ExpressLRS RX\" pour un récepteur ou \"ExpressLRS TX\" pour un émetteur, avec le mot de passe \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Toujours introuvable ? Entrez l\'adresse IP de l\'appareil. Sur son propre point d\'accès, il s\'agit de 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Impossible d\'ouvrir les paramètres WiFi. Ouvrez-les depuis les paramètres de votre téléphone pour rejoindre le point d\'accès de l\'appareil.';

  @override
  String get manualConnectionLabel => 'Connexion manuelle';

  @override
  String get manualIpOverrideLabel => 'Remplacement manuel de l\'IP';

  @override
  String get connectLabel => 'Connecter';

  @override
  String get cancelLabel => 'Annuler';

  @override
  String get matchedLabel => 'Correspondant';

  @override
  String get mismatchLabel => 'Non-concordance';

  @override
  String connectedLabel(String ip) {
    return 'Connecté : $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Domaine 2.4 GHz par défaut';

  @override
  String get defaultSubGHzDomainLabel => 'Domaine Sub-GHz par défaut';

  @override
  String get globalBindingPhraseLabel => 'Phrase de liaison globale';

  @override
  String get homeWifiSsidLabel => 'SSID Wi-Fi domestique';

  @override
  String get homeWifiPasswordLabel => 'Mot de passe Wi-Fi domestique';

  @override
  String get manageCachedFirmwareLabel =>
      'Gérer les micrologiciels mis en cache';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Télécharger ou supprimer les micrologiciels hors ligne';

  @override
  String get maxCachedVersionsLabel => 'Versions max. en cache';

  @override
  String get clearFirmwareCacheLabel => 'Vider le cache des micrologiciels';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Supprimer tous les fichiers de micrologiciels téléchargés';

  @override
  String get clearLabel => 'EFFACER';

  @override
  String get appVersionLabel => 'Version de l\'application';

  @override
  String get legalLicenseLabel => 'Mentions légales et licence';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Exclusion de responsabilité standard et licence GPLv3';

  @override
  String get supportDevelopmentLabel => 'Soutenir le développement';

  @override
  String get supportDevelopmentSubtitle => 'Soutenez le développeur via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Partager les analyses';

  @override
  String get shareAnalyticsSubtitle =>
      'Aidez à améliorer l\'application en partageant des données d\'utilisation anonymes';

  @override
  String get expertModeLabel => 'Mode expert';

  @override
  String get expertModeSubtitle =>
      'Activer la gestion et les téléchargements avancés de micrologiciels';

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
      'Envoyer un rapport de débogage à Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Aidez-nous à corriger les bugs en partageant des journaux système anonymes';

  @override
  String get clearFirmwareCacheTitle => 'Vider le cache des micrologiciels ?';

  @override
  String get clearFirmwareCacheMessage =>
      'Cela supprimera tous les fichiers zip de micrologiciels téléchargés. Vous devrez les retélécharger si vous souhaitez flasher hors ligne.';

  @override
  String get clearAllLabel => 'TOUT EFFACER';

  @override
  String get submitDebugReportTitle => 'Envoyer un rapport de débogage';

  @override
  String get submitDebugReportMessage =>
      'Cela enverra les informations de votre appareil et les journaux de l\'application à Sentry pour le débogage. Aucune information personnelle comme les phrases de liaison ou les mots de passe Wi-Fi ne sera incluse.';

  @override
  String get describeIssueHint =>
      'Veuillez décrire le problème que vous rencontrez...';

  @override
  String get proceedLabel => 'Continuer';

  @override
  String get submittingReportProgress => 'Envoi du rapport…';

  @override
  String get saveLabel => 'Enregistrer';

  @override
  String get notSetLabel => 'Non défini';

  @override
  String get languageOverrideLabel => 'Langue';

  @override
  String get languageOverrideSystemDefault => 'Par défaut du système';

  @override
  String get legalNoticeSectionTitle => 'Mentions Légales';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile est un projet libre et open-source (FOSS) développé indépendamment par Weston Hinton. Ce projet n\'est pas un produit officiel d\'ExpressLRS LLC et n\'est pas officiellement pris en charge, approuvé ou certifié par l\'équipe de développement ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle => 'Avis de Marque Déposée';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS et le logo ExpressLRS sont des marques déposées d\'ExpressLRS LLC. L\'utilisation de ces marques est uniquement à des fins descriptives et de compatibilité. Pour le configurateur et la documentation officiels d\'ExpressLRS, veuillez visiter expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Support Officiel';

  @override
  String get officialSupportSectionText =>
      'Soutenez le projet officiel ExpressLRS :';

  @override
  String get donateOpenCollectiveLabel => 'Faire un don via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Licence Logicielle';

  @override
  String get gplv3NoticeText =>
      'Ce projet est sous licence GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Guide de Flashage';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Ressources';

  @override
  String get resourceCommunitySupport => 'Communauté et Support';

  @override
  String get resourceDiscordCommunity => 'Communauté Discord';

  @override
  String get resourceJoinDiscord => 'Rejoindre le Discord ELRS';

  @override
  String get resourceGithubRepo => 'Dépôt GitHub';

  @override
  String get resourceFlashRecovery => 'Récupération après Flashage';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Si votre appareil ne répond plus après un flashage échoué :';

  @override
  String get resourceRecoveryStep1 =>
      'Maintenez le bouton BOOT enfoncé tout en branchant l\'appareil via USB pour entrer en mode bootloader.';

  @override
  String get resourceRecoveryStep2 =>
      'Utilisez le Flasheur Web ELRS sur expresslrs.org/flasher pour re-flasher via USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Pour les appareils compatibles Wi-Fi, maintenez le bouton BOOT enfoncé pendant 60 secondes pour déclencher le mode de récupération Hotspot Wi-Fi.';

  @override
  String get resourceRecoveryStep4 =>
      'Rejoignez #help sur le Discord ELRS — la communauté peut généralement récupérer n\'importe quel appareil.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Le guide de déblocage de Joshua Bardwell est vivement recommandé :';

  @override
  String get resourceWebFlasherButton => 'Flasheur Web';

  @override
  String get resourceRecoveryVideoButton => 'Vidéo de Récupération';

  @override
  String get resourceLegalLiability => 'Aspects Légaux et Responsabilité';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile est fourni tel quel, sans aucune garantie. Les développeurs ne sont pas responsables de tout dommage, perte de données ou matériel non fonctionnel résultant de l\'utilisation de cette application, y compris, mais sans s\'y limiter, les récepteurs, émetteurs ou contrôleurs de vol rendus inutilisables.\n\nEn utilisant cette application, vous acceptez l\'entière responsabilité de votre matériel.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Voir la Décharge de Responsabilité Complète';

  @override
  String get disclaimerTitle => 'À utiliser à vos risques et périls';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile est fourni tel quel, sans garantie d\'aucune sorte.';

  @override
  String get disclaimerLiability =>
      'Les développeurs ne sont pas responsables des dommages, pertes de données ou de tout matériel non fonctionnel résultant de l\'utilisation de cette application, y compris, mais sans s\'y limiter, les récepteurs, émetteurs ou contrôleurs de vol bloqués.';

  @override
  String get disclaimerAgreement =>
      'En utilisant cette application, vous confirmez que vous comprenez les risques liés au flashage de firmware personnalisé et acceptez l\'entière responsabilité de votre matériel.';

  @override
  String get disclaimerVerification =>
      'Vérifiez toujours la cible et la version du firmware avant de flasher. Conservez une copie de votre firmware original si possible.';

  @override
  String get disclaimerUnderstand => 'Je comprends';

  @override
  String get optionsTitle => 'Options du micrologiciel';

  @override
  String get optionsSubtitle =>
      'Configurez la liaison et les identifiants réseau.';

  @override
  String get wifiPasswordLabel => 'Mot de passe Wi-Fi';

  @override
  String get wifiOnIntervalLabel =>
      'Intervalle d\'activation automatique du Wi-Fi';

  @override
  String get regulatoryDomainLabel => 'Domaine réglementaire';

  @override
  String get regulatoryDomainSubGhzLabel =>
      'Domaine réglementaire (900/433 MHz)';

  @override
  String get regulatoryDomain2400Label => 'Domaine réglementaire (2,4 GHz)';

  @override
  String get regDomainIsm => 'ISM (2,4 GHz)';

  @override
  String get regDomainEuLbt => 'UE CE (2,4 GHz LBT)';

  @override
  String get regDomainAu915 => 'AU (915 MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915 MHz)';

  @override
  String get regDomainEu868 => 'UE (868 MHz)';

  @override
  String get regDomainIn866 => 'IN (866 MHz)';

  @override
  String get regDomainAu433 => 'AU (433 MHz)';

  @override
  String get regDomainEu433 => 'UE (433 MHz)';

  @override
  String get regDomainUs433 => 'US (433 MHz)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Firmware enregistré';

  @override
  String get flashErrorNoTarget => 'Veuillez sélectionner un appareil cible.';

  @override
  String get flashErrorNoVersion =>
      'Veuillez sélectionner une version de firmware.';

  @override
  String get flashErrorNoDevice =>
      'Impossible de flasher : aucun appareil ELRS n\'est connecté.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Puce incompatible : ce firmware est conçu pour $targetChip, mais l\'appareil connecté est $deviceChip. Sélectionnez une cible pour la même puce.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'récepteur ou émetteur';

  @override
  String get deviceKindBackpack => 'Backpack';

  @override
  String get deviceKindTxBackpack => 'Backpack TX';

  @override
  String get deviceKindVrxBackpack => 'Backpack VRx';

  @override
  String get deviceKindTimerBackpack => 'Backpack Minuteur';

  @override
  String get deviceKindAatBackpack => 'Backpack AAT';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'L\'appareil connecté est un récepteur ou un émetteur, pas un Backpack. Le micrologiciel du Backpack est réservé à la puce Wi-Fi séparée du Backpack et rendrait cet appareil inutilisable. Connectez-vous au point d\'accès Wi-Fi du Backpack, ou passez au micrologiciel pour récepteur ou émetteur.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'L\'appareil connecté est un $kind, pas un récepteur ou un émetteur. Un Backpack est une puce Wi-Fi séparée dotée de son propre micrologiciel, et le micrologiciel pour récepteur ou émetteur le rendrait inutilisable. Passez au micrologiciel pour Backpack, ou connectez-vous au point d\'accès de votre récepteur ou émetteur.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'L\'appareil connecté est un $found, mais ce micrologiciel est destiné à un $expected. Chaque type de Backpack n\'exécute que son propre micrologiciel. Sélectionnez le micrologiciel qui correspond à l\'appareil connecté.';
  }

  @override
  String get backpackTypeLabel => 'Type de Backpack';

  @override
  String get backpackConnectHelpLink => 'Comment me connecter à mon Backpack ?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Connexion à votre $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Allumez votre radiocommande avec le module TX installé.';

  @override
  String get backpackConnectStepTx2 =>
      'Dans le script Lua ExpressLRS de la radio, ouvrez WiFi Connectivity (Connectivité WiFi), puis choisissez Enable Backpack WiFi (Activer le WiFi du Backpack).';

  @override
  String get backpackConnectStepTx3 =>
      'Sur votre téléphone, rejoignez le réseau WiFi \"ExpressLRS TX Backpack\" avec le mot de passe \"expresslrs\". Ne rejoignez pas \"ExpressLRS TX\" : il ne peut pas mettre à jour le Backpack.';

  @override
  String get backpackConnectStepTx4 =>
      'Revenez dans cette application. Le Backpack est détecté automatiquement.';

  @override
  String get backpackConnectStepVrx1 =>
      'Allumez vos lunettes ou votre récepteur vidéo, ainsi que votre radio avec le module TX installé. Le Backpack doit être lié (bound) à ce TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'Dans le script Lua ExpressLRS de la radio, ouvrez WiFi Connectivity (Connectivité WiFi), puis choisissez Enable VRx WiFi (Activer le WiFi VRx).';

  @override
  String get backpackConnectStepVrx3 =>
      'Sur votre téléphone, rejoignez le réseau WiFi \"ExpressLRS VRx Backpack\" avec le mot de passe \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Revenez dans cette application. Le Backpack est détecté automatiquement.';

  @override
  String get backpackConnectStepTimer1 =>
      'Assurez-vous que votre chronomètre de course équipé du Timer Backpack est allumé.';

  @override
  String get backpackConnectStepTimer2 =>
      'Dans RotorHazard, ouvrez les paramètres du plugin ExpressLRS Backpack et choisissez Start Backpack WiFi (Démarrer le WiFi du Backpack).';

  @override
  String get backpackConnectStepTimer3 =>
      'Sur votre téléphone, rejoignez le réseau WiFi \"ExpressLRS Timer Backpack\" avec le mot de passe \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Revenez dans cette application. Le Backpack est détecté automatiquement.';

  @override
  String get backpackConnectStepAat1 =>
      'Allumez votre radiogoniomètre (tracker d\'antenne).';

  @override
  String get backpackConnectStepAat2 =>
      'Appuyez une fois sur le bouton du module AAT Backpack. Son écran affiche « Wifi mode ».';

  @override
  String get backpackConnectStepAat3 =>
      'Sur votre téléphone, connectez-vous au réseau Wi-Fi « ExpressLRS AAT Backpack » avec le mot de passe « expresslrs ».';

  @override
  String get backpackConnectStepAat4 =>
      'Revenez dans cette application. Le Backpack est détecté automatiquement.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Le Backpack s\'est déconnecté avant de confirmer la mise à jour, il est donc possible qu\'elle n\'ait pas abouti. Reconnectez-vous au point d\'accès Wi-Fi du Backpack et vérifiez sa version de micrologiciel sur le tableau de bord. Si elle n\'a pas changé, relancez la mise à jour.';

  @override
  String get targetUnverifiedTitle => 'Cible non vérifiée';

  @override
  String get targetUnverifiedMessage =>
      'Le Backpack n\'a pas indiqué quel micrologiciel il exécute, impossible donc de vérifier la cible sélectionnée. Ne continuez que si vous êtes sûr qu\'il s\'agit de la bonne cible.';

  @override
  String get flashAnywayLabel => 'Mettre à jour quand même';

  @override
  String get flashErrorOfflineFlash =>
      'Pas d\'accès internet pour récupérer les fichiers manquants. Veuillez vous déconnecter de l\'appareil ELRS, télécharger ce firmware via le Gestionnaire de micrologiciels pour compléter votre cache, puis réessayez.';

  @override
  String get flashErrorOfflineDownload =>
      'Pas d\'accès internet. Vous ne pouvez pas télécharger de firmware lorsque vous êtes connecté au point d\'accès de l\'appareil ELRS. Veuillez vous déconnecter, télécharger cette version via le Gestionnaire de micrologiciels, puis réessayez.';

  @override
  String get flashErrorFlashFailed => 'Échec du flash.';

  @override
  String get flashErrorUnconfirmed =>
      'L\'appareil s\'est déconnecté avant de confirmer le flash, il est donc possible qu\'il n\'ait pas été terminé. Cela se produit s\'il perd de l\'énergie ou redémarre pendant le flash, et occasionnellement sur une liaison Wi-Fi faible après un flash réussi. Vérifiez la version du micrologiciel dans la configuration de l\'appareil (Device Config) et flashez à nouveau si elle n\'a pas changé.';

  @override
  String get flashErrorDownloadFailed =>
      'Échec du téléchargement du micrologiciel.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'La connexion à l\'appareil a été perdue, le micrologiciel n\'a donc pas été envoyé. Attendez que l\'appareil indique à nouveau qu\'il est connecté, puis réessayez. S\'il ne se reconnecte pas, rejoignez le point d\'accès Wi-Fi de l\'appareil ou vérifiez qu\'il est bien sur votre réseau Wi-Fi.';

  @override
  String get flashErrorInvalidImage =>
      'Le fichier du micrologiciel a échoué au contrôle de sécurité et n\'a pas été envoyé à l\'appareil. Supprimez cette version dans le Gestionnaire de micrologiciels, téléchargez-la à nouveau et réessayez.';

  @override
  String get flashErrorWrongMagicByte =>
      'L\'appareil a rejeté ce micrologiciel car il n\'est pas conçu pour sa puce. Aucune écriture n\'a été effectuée et l\'appareil fonctionne toujours. Vérifiez que la cible sélectionnée correspond exactement à votre matériel, puis réessayez.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Le micrologiciel est plus grand que l\'espace disponible sur l\'appareil, qui l\'a donc refusé. Rien n\'a été écrit. Vérifiez que la cible sélectionnée correspond bien à votre matériel. Si c\'est le cas, flashez plutôt cet appareil avec l\'ExpressLRS Configurator via USB ou par passthrough EdgeTX.';

  @override
  String get flashErrorUploadInterrupted =>
      'La connexion a été perdue pendant le téléversement, donc rien n\'a été installé et l\'appareil conserve son ancien micrologiciel. L\'appareil reste bloqué en cours de mise à jour jusqu\'à son redémarrage : débranchez son alimentation ou la batterie, rebranchez-la, reconnectez-vous à l\'appareil, puis relancez le flash.';

  @override
  String get validationSsidTooLong =>
      'Le SSID doit contenir 32 caractères ou moins.';

  @override
  String get validationPasswordTooShort =>
      'Le mot de passe doit contenir au moins 8 caractères.';

  @override
  String get validationPasswordTooLong =>
      'Le mot de passe doit contenir 63 caractères ou moins.';

  @override
  String get targetMismatchTitle => 'Cible Incompatible';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'L\'appareil indique qu\'il s\'agit d\'un $deviceProduct, mais vous avez sélectionné $selectedProduct.\n\nC\'est parfois normal : un appareil avec son micrologiciel d\'usine ou plus ancien rapporte parfois un ancien nom pour le même matériel, et certains produits ont été renommés.\n\nSi vous êtes sûr que la cible sélectionnée correspond à votre matériel, l\'option Forcer le flash l\'installera quand même. S\'il s\'agit de la mauvaise cible, l\'appareil risque de ne pas fonctionner correctement jusqu\'à ce qu\'il soit de nouveau flashé avec la bonne, ce qui peut nécessiter une connexion USB ou par passthrough.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'La cible de micrologiciel que vous avez sélectionnée est différente de celle rapportée par l\'appareil.\n\nC\'est parfois normal : un appareil avec son micrologiciel d\'usine ou plus ancien rapporte parfois un ancien nom pour le même matériel, et certains produits ont été renommés.\n\nSi vous êtes sûr que la cible sélectionnée correspond à votre matériel, l\'option Forcer le flash l\'installera quand même. S\'il s\'agit de la mauvaise cible, l\'appareil risque de ne pas fonctionner correctement jusqu\'à ce qu\'il soit de nouveau flashé avec la bonne, ce qui peut nécessiter une connexion USB ou par passthrough.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Le Backpack exécute la cible de micrologiciel $deviceTarget, mais vous avez sélectionné $selectedProduct. Flasher la mauvaise cible peut rendre le Backpack inutilisable. Voulez-vous vraiment forcer le flash ?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Le Backpack a refusé ce micrologiciel car il ne correspond pas au matériel sur lequel il s\'exécute. Vous avez sélectionné $selectedProduct. Flasher la mauvaise cible peut rendre le Backpack inutilisable. Voulez-vous vraiment forcer le flash ?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Ce Backpack signale la cible de micrologiciel $deviceTarget, que l\'application ne reconnaît pas. Les Backpacks encore dotés de leur micrologiciel d\'usine signalent souvent leur propre nom, c\'est donc fréquent lors du premier flash. Assurez-vous que $selectedProduct correspond bien à votre matériel avant de flasher.';
  }

  @override
  String get forceFlashLabel => 'FORCER LE FLASH';

  @override
  String get useConnectedDeviceLabel => 'Utiliser l\'appareil connecté';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Appareil connecté : $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Cible définie sur $targetName pour l\'appareil connecté';
  }

  @override
  String get noBindPhraseTitle => 'Aucune Phrase de Liaison';

  @override
  String get noBindPhraseMessage =>
      'Aucune phrase de liaison définie. Voulez-vous continuer avec la valeur par défaut (vide) ?';

  @override
  String get flashSuccessSnackbar => 'Flash terminé avec succès !';

  @override
  String get firmwareSavedSnackbar => 'Micrologiciel enregistré avec succès !';

  @override
  String get flashSuccessMessage => 'Flash réussi ! L\'appareil redémarre.';

  @override
  String get stm32OtaWarning =>
      'Cible STM32 sélectionnée : Le flash OTA n\'est pas pris en charge pour ce matériel. Vous pouvez construire et enregistrer ce micrologiciel localement pour le flasher manuellement via STLink ou Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'TÉLÉCHARGER LE BINAIRE';

  @override
  String get waitingForDeviceLabel => 'ATTENTE DE L\'APPAREIL...';

  @override
  String get otaUnavailableLabel => 'OTA Indisponible';

  @override
  String get doneLabel => 'TERMINÉ';

  @override
  String get targetSelectionTitle => 'Sélection de la cible';

  @override
  String get deviceTypeLabel => 'Type d\'appareil';

  @override
  String get deviceVendorLabel => 'Fabricant de l\'appareil';

  @override
  String get regulatoryFrequencyLabel => 'Réglementation et Fréquence';

  @override
  String get deviceTargetLabel => 'Cible de l\'appareil';

  @override
  String get noFirmwareDownloadedButton =>
      'Aucun firmware téléchargé. Aller au gestionnaire de firmware';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Le matériel nécessite la v$version ou une version plus récente.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Télécharger le firmware compatible';

  @override
  String get firmwareVersionLabel => 'Version du firmware';

  @override
  String get firmwareVersionHelper => 'Sélectionnez la version ELRS à flasher';

  @override
  String get cachedBadge => '(Mis en cache)';

  @override
  String errorLoadingVersions(String error) {
    return 'Erreur lors du chargement des versions : $error';
  }

  @override
  String get flashingProfileLabel => 'Profil de flashage';

  @override
  String get addProfileTooltip => 'Ajouter un profil';

  @override
  String get deleteProfileTooltip => 'Supprimer le profil';

  @override
  String get bindingPhraseHelper => 'Votre phrase de liaison unique';

  @override
  String get addProfileTitle => 'Ajouter un profil de flashage';

  @override
  String get profileNameHint => 'Nom du profil (ex: Mes Quads)';

  @override
  String get addLabel => 'Ajouter';

  @override
  String get deleteProfileTitle => 'Supprimer le profil';

  @override
  String deleteProfileMessage(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le profil \"$name\" ?';
  }

  @override
  String get deleteLabel => 'Supprimer';

  @override
  String get settingsCategoryProfilesNetwork => 'Profils et réseau';

  @override
  String get settingsCategoryAppStorage => 'Application et stockage';

  @override
  String get settingsCategoryAdvancedDebug => 'Avancé et débogage';

  @override
  String get settingsCategoryAboutLegal => 'À propos et mentions légales';

  @override
  String get settingsSectionRegulatoryDefaults =>
      'Paramètres réglementaires par défaut';

  @override
  String get settingsSectionPreferences => 'Préférences';

  @override
  String get settingsSectionPowerTools => 'Outils avancés';

  @override
  String get settingsSectionDiagnostics => 'Diagnostics';

  @override
  String get regDomainUnknown => 'Inconnu';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versions pour chacun des micrologiciels RX/TX et Backpack',
      one: '1 version pour le micrologiciel RX/TX et Backpack',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Modifier $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Saisir $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua enregistré sur l\'appareil !';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Échec de l\'enregistrement du script : $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Soumis ! ID d\'événement : $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Rapport soumis avec succès !';

  @override
  String debugReportFailed(String error) {
    return 'Échec de la soumission : $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Erreur lors du chargement de la licence : $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Impossible de charger les versions du firmware.';

  @override
  String get firmwareErrorOnHotspot =>
      'Impossible de télécharger le firmware lorsque vous êtes directement connecté au point d\'accès Wi-Fi du récepteur. Veuillez vous déconnecter ou utiliser un réseau domestique.';

  @override
  String get firmwareErrorCacheFull =>
      'Limite du cache atteinte. Veuillez supprimer une ancienne version.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Impossible d\'atteindre le serveur de firmware. Veuillez vérifier votre connexion internet.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Téléchargement interrompu : la connexion réseau a été perdue. Veuillez vérifier votre connexion et réessayer.';

  @override
  String get firmwareErrorDownloadFailed =>
      'Échec du téléchargement du firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Impossible de supprimer cette version du firmware.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Version $version';
  }

  @override
  String get readyForOfflineUse => 'Prêt pour une utilisation hors ligne';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Stockage utilisé : $sizeString Mo';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit versions';
  }

  @override
  String get splashTagline => 'OUTIL DE CONFIGURATION INDÉPENDANT';

  @override
  String get splashDisclaimer =>
      'Ceci n\'est pas un produit officiel ExpressLRS.\nCompatible avec les firmwares 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Appareil ELRS';

  @override
  String get unknownIpLabel => 'IP Inconnue';

  @override
  String get firmwareBinariesFileType => 'Binaires de Firmware';

  @override
  String helpContentLoadFailed(String error) {
    return 'Erreur lors du chargement du contenu d\'aide : $error';
  }

  @override
  String get updateAvailableTitle => 'Mise à jour disponible';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'La version $version est disponible. Vous utilisez la version $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Téléchargez le nouveau fichier APK et ouvrez-le pour l\'installer. Vos paramètres et profils seront conservés.';

  @override
  String get updateDownloadButton => 'Télécharger';

  @override
  String get updateSkipVersionButton => 'Ignorer cette version';

  @override
  String get updateLaterButton => 'Plus tard';

  @override
  String get checkForUpdatesLabel => 'Vérifier les mises à jour';

  @override
  String get updateUpToDateMessage => 'Vous utilisez la dernière version.';

  @override
  String get updateCheckFailedMessage =>
      'Impossible de vérifier les mises à jour. Vérifiez votre connexion internet et réessayez.';

  @override
  String get secureDataLostTitle => 'Paramètres enregistrés réinitialisés';

  @override
  String get secureDataLostMessage =>
      'Vos profils de flashage enregistrés, votre phrase de liaison et vos paramètres Wi-Fi n\'ont pas pu être transférés depuis l\'ancienne version de l\'application. Veuillez les saisir à nouveau dans les paramètres.';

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
