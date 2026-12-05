---
title: "Guide de l'utilisateur"
slug: fr/user_guide
sidebar:
  order: 1
---

ELRS Mobile permet de flasher et de configurer les récepteurs (RX) et les émetteurs (TX) ExpressLRS directement depuis votre téléphone, via Wi-Fi, sans ordinateur portable et sans connexion Internet sur le terrain. L'application fonctionne avec le matériel basé sur des puces ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) ainsi que les firmwares ExpressLRS 3.3.x et 4.x. Elle permet également de flasher les Backpacks ExpressLRS : TX, VRx, Timer et AAT. Consultez la section [Matériel pris en charge](/supported_hardware) pour voir tous les appareils compatibles.

Le processus se déroule en deux étapes : téléchargez le firmware lorsque vous avez accès à Internet, puis flashez n'importe où.

---

## Installation

| Plateforme | Où l'obtenir |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone et iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, sans Google Play | [Téléchargement direct de l'APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [Versions GitHub](https://github.com/wbhinton/ELRS-Mobile/releases), ou [Boutique GitHub](https://github.com/OpenHub-Store/Github-Store) |

Les versions des boutiques d'applications se mettent à jour via Google Play et l'App Store. L'APK téléchargé directement vérifie l'existence d'une nouvelle version une fois par jour et propose de la télécharger ; vous pouvez également vérifier à tout moment dans **Paramètres → À propos et mentions légales → Vérifier les mises à jour**, ignorer une version ou demander un rappel ultérieur. Vos paramètres et profils sont conservés lors de l'installation d'une mise à jour.

Vous souhaitez tester les nouvelles fonctionnalités en avant-première ? Rejoignez la [bêta Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) ou la [bêta TestFlight](https://testflight.apple.com/join/jwU1WrpX).

Lors du premier lancement, l'application affiche un bref avertissement. Le flashage d'un firmware comporte toujours des risques pour votre matériel ; acceptez-le pour continuer.

---

## Guide de démarrage rapide : flasher votre premier appareil

### Étape 1 : Télécharger le firmware (à la maison)

1. Sur le tableau de bord, ouvrez le **Gestionnaire de firmware**.
2. Appuyez sur l'icône de téléchargement à côté de la version d'ExpressLRS souhaitée. Seules les versions 3.3.0 et ultérieures sont répertoriées : ce sont les premières à intégrer le firmware unifié sur lequel s'appuie ELRS Mobile.
3. Une fois le téléchargement terminé, la version affiche **Prêt pour une utilisation hors ligne**. Le firmware et les définitions matérielles nécessaires sont désormais stockés sur votre téléphone.

Téléchargez le firmware en étant connecté au Wi-Fi de votre maison ou à vos données mobiles. Vous ne pouvez pas télécharger de firmware lorsque votre téléphone est connecté au point d'accès Wi-Fi d'un récepteur ou d'un émetteur, car ce réseau ne dispose pas d'Internet.

Le Gestionnaire de firmware comporte deux onglets : **RX/TX** pour le firmware des récepteurs et des émetteurs, et **Backpack** pour le [firmware des Backpacks](#flasher-un-backpack). L'en-tête indique le nombre de versions stockées par rapport à votre limite. Cette limite s'applique séparément à chaque onglet, de sorte que le téléchargement d'une version de Backpack ne supprime jamais le firmware des récepteurs. Vous pouvez modifier cette limite dans **Paramètres → Application et stockage → Nombre max. de versions en cache** et supprimer les versions dont vous n'avez plus besoin.

### Étape 2 : Se connecter à votre appareil

1. Allumez votre récepteur ou votre émetteur et attendez qu'il active son point d'accès Wi-Fi. Par défaut, cela se produit 60 secondes après la mise sous tension s'il ne s'est pas connecté à son appareil associé. Les émetteurs peuvent également activer le Wi-Fi à partir du script Lua ExpressLRS de votre radiocommande.
2. Sur votre téléphone, rejoignez le réseau **ExpressLRS RX** ou **ExpressLRS TX**. Le mot de passe est `expresslrs`.
3. Ouvrez ELRS Mobile. Le tableau de bord détecte automatiquement l'appareil et affiche son nom de produit, sa version de firmware, sa cible et son domaine réglementaire.

Si le tableau de bord affiche **Aucun appareil trouvé**, appuyez sur **Réessayer**. Si votre appareil se trouve sur un autre réseau (par exemple, s'il est connecté au Wi-Fi de votre maison), appuyez sur l'icône d'engrenage sur la carte de l'appareil et entrez son adresse IP.

Les appareils exécutant un firmware antérieur à 3.1 sont également détectés, ce qui vous permet de les mettre à niveau vers une version récente.

### Étape 3 : Flasher

1. Sur le tableau de bord, appuyez sur **Flasher l'appareil**.
2. Vérifiez la cible. L'application pré-sélectionne automatiquement la cible correspondant à l'appareil connecté si possible ; sinon, choisissez le type d'appareil, le fabricant, le domaine réglementaire et la fréquence, ainsi que la cible de l'appareil.
3. Choisissez la version du firmware. Les versions que vous avez téléchargées sont marquées **(En cache)**. Si le matériel nécessite une version plus récente que celle dont vous disposez, l'application vous en informe et vous propose d'en télécharger une compatible.
4. Vérifiez les options du firmware : profil de flashage, phrase de liaison (binding phrase), réseau Wi-Fi et mot de passe, domaine réglementaire et intervalle d'activation automatique du Wi-Fi.
5. Appuyez sur **Flasher**.

La barre de progression suit chaque étape : recherche et extraction du firmware téléchargé, compilation avec vos paramètres, téléchargement, puis **Écriture sur l'appareil — Veuillez patienter** pendant que l'appareil l'installe et redémarre. Lorsque l'appareil confirme l'opération, vous verrez le message **Flashage réussi ! L'appareil redémarre**, et le tableau de bord se reconnectera une fois l'appareil de nouveau opérationnel.

---

## Flasher un Backpack

Un Backpack ExpressLRS est une puce Wi-Fi séparée qui accompagne un émetteur, des lunettes FPV, un chronomètre de course ou un système de suivi d'antenne (antenna tracker), avec son propre firmware. ELRS Mobile permet de flasher ces quatre types de Backpacks via leur propre point d'accès Wi-Fi, hors ligne, de la même manière que pour les récepteurs :

| Type de Backpack | Où le trouve-t-on ? |
| :--- | :--- |
| Backpack TX | Radiocommandes et modules TX |
| Backpack VRx | Lunettes FPV et récepteurs vidéo, tels que les lunettes HDZero |
| Backpack Timer | Chronomètres de course RotorHazard |
| Backpack AAT | Systèmes de suivi d'antenne (Antenna Trackers) |

Les versions de Backpack à partir de la 1.5.0 sont prises en charge.

### Étape 1 : Télécharger le firmware du Backpack (à la maison)

Dans le **Gestionnaire de firmware**, ouvrez l'onglet **Backpack** et appuyez sur l'icône de téléchargement à côté de la version de Backpack souhaitée.

### Étape 2 : Activer le Wi-Fi du Backpack

Chaque type de Backpack active son point d'accès différemment. L'application indique également ces étapes : sur l'écran de flashage, passez à l'onglet **Backpack**, choisissez votre **Type de Backpack**, et appuyez sur **Comment se connecter à mon Backpack ?**

- **Backpack TX :** Allumez votre radiocommande avec le module TX installé. Dans le script Lua ExpressLRS, ouvrez **WiFi Connectivity** et choisissez **Enable Backpack WiFi**. Rejoignez le réseau **ExpressLRS TX Backpack**.
- **Backpack VRx :** Allumez les lunettes ou le récepteur vidéo, ainsi que la radiocommande à laquelle le TX est lié. Dans le script Lua, ouvrez **WiFi Connectivity** et choisissez **Enable VRx WiFi**. Rejoignez le réseau **ExpressLRS VRx Backpack**.
- **Backpack Timer :** Le chronomètre étant sous tension, ouvrez les paramètres du plugin Backpack ExpressLRS dans RotorHazard et choisissez **Start Backpack WiFi**. Rejoignez le réseau **ExpressLRS Timer Backpack**.
- **Backpack AAT :** Mettez le tracker sous tension et appuyez une fois sur le bouton du Backpack AAT. Son écran affiche "Wifi mode". Rejoignez le réseau **ExpressLRS AAT Backpack**.

Le mot de passe est `expresslrs`. Retournez dans ELRS Mobile : l'application détecte automatiquement le Backpack, et le tableau de bord indique qu'un Backpack est connecté.

:::caution[Backpack TX : rejoignez le réseau du Backpack]
Un émetteur peut lancer deux points d'accès. **ExpressLRS TX** appartient à l'émetteur lui-même et ne permet pas de mettre à jour le Backpack ; veillez à rejoindre **ExpressLRS TX Backpack**.
:::

### Étape 3 : Flasher

1. Sur le tableau de bord, appuyez sur **Flasher l'appareil**. Le sélecteur **RX/TX | Backpack** en haut est réglé sur **Backpack** lorsqu'un Backpack est connecté.
2. Choisissez le type de Backpack, le fabricant et le produit. Si l'application peut identifier le Backpack connecté, elle remplit ces champs pour vous.
3. Choisissez une version de Backpack téléchargée.
4. Vérifiez les options. Votre phrase de liaison, votre réseau Wi-Fi et votre mot de passe, ainsi que l'intervalle d'activation automatique du Wi-Fi issus du profil de flashage actif sont intégrés dans le firmware du Backpack, tout comme le fait l'outil Web Flasher d'ExpressLRS.
5. Appuyez sur **Flasher** et attendez la confirmation avant de couper l'alimentation.

---

## Contrôles de sécurité

L'application vérifie vos choix avant le flashage et s'arrête si une anomalie est détectée.

:::danger[Puce incompatible]
Le firmware d'une puce ne peut jamais s'exécuter sur une autre (par exemple, un firmware ESP32 sur un récepteur ESP8285). L'application bloque le flashage et vous indique à quelle puce correspond chaque élément. Choisissez une cible adaptée à la puce de votre appareil.
:::

:::caution[Inadéquation de la cible]
Si la cible sélectionnée ne correspond pas au produit signalé par l'appareil, le message **Inadéquation de la cible** s'affiche. Vérifiez d'abord votre sélection. Si vous êtes sûr qu'elle est correcte (par exemple, lors de la récupération après un mauvais flash ou du passage à une définition de cible plus récente), appuyez sur **Forcer le flash**.
:::

:::danger[Firmware de Backpack ou de récepteur sur le mauvais appareil]
Le firmware d'un Backpack rendrait un récepteur ou un émetteur inutilisable, et inversement pour un Backpack avec un firmware de récepteur ou d'émetteur. L'application reconnaît le type d'appareil connecté ainsi que le type de Backpack, et bloque tout firmware destiné à un autre matériel. Rejoignez le point d'accès du bon appareil ou modifiez le paramètre **RX/TX | Backpack**.
:::

:::note[Backpack sous firmware d'usine]
De nombreux Backpacks encore dotés de leur firmware d'usine indiquent leur propre nom de cible (par exemple, celui d'un RadioMaster Pocket indique `DUPLETX_TX_BACKPACK`). Lorsque l'application ne reconnaît pas le nom, elle l'explique au lieu d'émettre un avertissement d'inadéquation, et vous demande de confirmer votre matériel avant de flasher.
:::

:::note[Absence de phrase de liaison]
Il est possible de flasher sans phrase de liaison, mais l'appareil ne se liera qu'en utilisant la phrase par défaut (vide). L'application demandera une confirmation avant de continuer.
:::

:::caution[Flash non confirmé]
Si l'appareil se déconnecte avant d'avoir confirmé le flash (coupure de courant, redémarrage ou perte de la liaison Wi-Fi), l'application ne peut pas déterminer si la mise à jour s'est terminée. Elle affiche alors un avertissement orange au lieu de signaler un succès. Reconnectez-vous et vérifiez la version du firmware sur le tableau de bord ; si elle n'a pas changé, relancez le flash.
:::

---

## Profils de flashage

Un profil de flashage enregistre sous un même nom une phrase de liaison, un réseau Wi-Fi domestique et son mot de passe, des domaines réglementaires par défaut et un intervalle d'activation automatique du Wi-Fi. Utilisez un profil par flotte ou par configuration de radiocommande, et passez de l'un à l'autre en un seul geste.

Gérez vos profils dans **Paramètres → Profils et réseau** :

- **Ajouter :** appuyez sur **+**, saisissez un nom, puis appuyez sur **Ajouter**.
- **Changer :** choisissez un profil dans la liste **Profil de flashage**. Cette option est également disponible sur l'écran de flashage.
- **Modifier :** modifiez n'importe quel champ ; le profil actif est enregistré automatiquement.
- **Supprimer :** sélectionnez le profil et appuyez sur l'icône de suppression. Vous devez toujours conserver au moins un profil.

Les phrases de liaison et les mots de passe Wi-Fi sont stockés dans le stockage sécurisé et chiffré de votre téléphone.

---

## Configuration de l'appareil

Sur le tableau de bord, appuyez sur **Config. appareil** pour ouvrir la page de paramètres ExpressLRS de l'appareil connecté directement dans l'application. Utilisez-la pour modifier les paramètres Wi-Fi et de liaison, la correspondance de modèle (model match), le protocole série, le mappage des sorties PWM et d'autres options de l'appareil. L'application maintient la page verrouillée sur votre appareil.

---

## Paramètres

| Section | Description |
| :--- | :--- |
| Profils et réseau | Profils de flashage, phrase de liaison, réseau Wi-Fi domestique et mot de passe, domaines réglementaires par défaut 2,4 GHz et sub-GHz |
| Application et stockage | Nombre maximal de versions en cache (compté séparément pour les firmwares RX/TX et Backpack), Gestionnaire de firmware, effacement du cache du firmware, langue de l'application, statistiques d'utilisation anonymes (activées par défaut ; désactivez-les via **Partager les analyses**) |
| Avancé et débogage | Mode expert et ses outils (ci-dessous) |
| À propos et mentions légales | Version de l'application, mentions légales et licence, soutenir le développement, et **Vérifier les mises à jour** (pour l'APK téléchargé directement) |

Modifiez la langue de l'application depuis les paramètres ou via le bouton de langue dans la barre supérieure. ELRS Mobile est disponible en 18 langues.

---

## Mode expert

Activez **Paramètres → Avancé et débogage → Mode expert** pour débloquer :

- **Cibles STM32.** L'ancien matériel basé sur STMz32 ne peut pas être flashé par Wi-Fi, et seule la version ExpressLRS 3.3.x le prend en charge. L'application compile le firmware avec vos paramètres afin que vous puissiez le flasher depuis un PC à l'aide d'un STLink ou d'une liaison passthrough Betaflight.
- **Télécharger le fichier binaire.** Enregistrez le fichier de firmware compilé au lieu de le flasher, pour un flashage manuel ou une vérification.
- **Exporter le script Lua ELRS.** Enregistrez le fichier `elrs.lua` pour les radiocommandes sous EdgeTX et OpenTX.
- **Envoyer un rapport de débogage.** Envoyez des informations sur l'appareil et les journaux de l'application pour aider à corriger un bug. Les phrases de liaison et les mots de passe Wi-Fi ne sont jamais inclus.

---

## Dépannage

**Le tableau de bord ne trouve pas mon appareil.** Assurez-vous que votre téléphone est toujours connecté au réseau Wi-Fi de l'appareil ; certains téléphones quittent les réseaux qui ne disposent pas d'Internet. Sur Android, ELRS Mobile maintient son trafic sur ce réseau Wi-Fi même en l'absence d'Internet. Appuyez sur **Réessayer**, ou entrez l'adresse IP indiquée par l'icône d'engrenage (`10.0.0.1` sur le point d'accès propre de l'appareil).

**Mon Backpack est introuvable.** Vérifiez que votre téléphone s'est bien connecté au réseau du Backpack (par exemple **ExpressLRS TX Backpack**, et non **ExpressLRS TX**) et que le Wi-Fi du Backpack est toujours actif. S'il s'est désactivé par temporisation, redémarrez le Wi-Fi comme décrit dans la section [Flasher un Backpack](#flasher-un-backpack).

**Je ne peux pas télécharger le firmware.** Déconnectez-vous du point d'accès de l'appareil et utilisez un réseau disposant d'une connexion Internet.

**Mon appareil ne répond plus après un flash raté.** Maintenez le bouton BOOT enfoncé tout en le branchant via USB pour passer en mode chargeur de démarrage (bootloader), puis reflashez-le à l'aide de l'[outil Web Flasher d'ExpressLRS](https://expresslrs.org/flasher). Les appareils compatibles Wi-Fi peuvent également être récupérés en maintenants le bouton BOOT enfoncé pendant 60 secondes pour activer le point d'accès Wi-Fi. L'écran **Aide et support** de l'application propose ces étapes, une FAQ ainsi que des liens vers le serveur Discord d'ExpressLRS.

**Mes profils ont disparu après une mise à jour.** Une mise à jour effectuée directement de la v1.0.43 (ou version antérieure) vers la v1.0.45 (ou version ultérieure) ne peut pas transférer les profils enregistrés, les phrases de liaison et les paramètres Wi-Fi lors de la mise à niveau du stockage. L'application vous en informera une fois ; veuillez les saisir à nouveau dans les paramètres.

---

Les développeurs peuvent vérifier le firmware généré par ELRS Mobile à l'aide des [outils de validation de firmware](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->