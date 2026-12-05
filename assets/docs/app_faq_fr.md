# Guide

## Phase 1 : Mise en cache du Firmware
1. **Connexion à Internet :** Assurez-vous que votre téléphone est connecté à Internet (par exemple, le Wi-Fi domestique ou un réseau mobile).
2. **Ouvrir le gestionnaire de firmware :** Accédez au gestionnaire de firmware (Firmware Manager) dans l'application.
3. **Télécharger la version :** Appuyez sur l'icône de téléchargement à côté de la version d'ExpressLRS souhaitée. Cela met en cache de manière sécurisée les cibles de firmware et les définitions matérielles nécessaires sur votre téléphone pour une utilisation 100 % hors ligne.
4. **Firmware du Backpack :** Pour flasher un Backpack, ouvrez l'onglet **Backpack** dans le gestionnaire de firmware et téléchargez une version de Backpack de la même manière.

## Phase 2 : Connexion à votre appareil
1. **Allumer l'appareil :** Allumez votre récepteur (RX) ou émetteur (TX) ExpressLRS.
2. **Attendre le point d'accès (Hotspot) :** Attendez que l'appareil entre en mode Point d'accès Wi-Fi (indiqué par une LED clignotant rapidement).
3. **Se connecter au Hotspot :** Connectez le Wi-Fi de votre téléphone au réseau `ExpressLRS RX` ou `ExpressLRS TX` en utilisant le mot de passe `expresslrs`.
* **Remarque :** ELRS Mobile gère nativement le routage forcé, garantissant que votre téléphone ne bascule pas silencieusement vers la 5G/LTE.

## Phase 3 : Flashent du Firmware
1. **Accéder au flashage de l'appareil :** Depuis le tableau de bord principal, sélectionnez **Flash Device**.
2. **Sélection de la cible :** Utilisez les menus déroulants en cascade pour sélectionner le fabricant et la cible matérielle spécifique.
3. **Sélection de la version :** Choisissez une version de firmware disponible dans votre référentiel hors ligne.
4. **Configuration et Profils :** Choisissez ou créez un **Profil de flashage** (par exemple, "Mes Quads", "Race Spec") pour charger vos identifiants personnalisés. L'application conserve le SSID Wi-Fi, le mot de passe Wi-Fi, la phrase de liaison (Binding Phrase), le domaine réglementaire et les intervalles d'activation automatique dans ces profils nommés, afin que vous n'ayez pas à les saisir à nouveau lorsque vous passez d'une configuration à une autre.
5. **Compilation et Flash :** Appuyez sur **FLASH**. Le système applique le binaire avec vos identifiants locaux et le télécharge.
* **Crucial :** Attendez toujours la confirmation de la réussite et que la LED de l'appareil reprenne son clignotement avant de débrancher !

## Flasher un Backpack
1. **Télécharger le firmware du Backpack :** Lorsque vous êtes en ligne, téléchargez une version de Backpack (1.5.0 ou plus récente) depuis l'onglet **Backpack** du gestionnaire de firmware.
2. **Démarrer le Wi-Fi du Backpack :** Chaque type de Backpack démarre son point d'accès différemment. Sur l'écran Flash, passez à **Backpack**, choisissez votre **Type de Backpack**, et appuyez sur **How do I connect to my Backpack?** pour suivre les étapes.
3. **Rejoindre le point d'accès du Backpack :** Connectez votre téléphone au réseau propre du Backpack (par exemple `ExpressLRS TX Backpack`) avec le mot de passe `expresslrs`. L'application trouve le Backpack et bascule l'écran Flash en mode Backpack.
4. **Sélectionner la cible et la version :** Choisissez le fabricant et le produit de votre Backpack, ainsi qu'une version de Backpack téléchargée.
5. **Flasher :** Appuyez sur **FLASH**. Votre phrase de liaison, votre réseau et mot de passe Wi-Fi, ainsi que l'intervalle d'activation automatique du Wi-Fi issus du profil actif sont intégrés dans le firmware du Backpack, tout comme le fait l'outil Web Flasher d'ExpressLRS.

---

# FAQ

## Ai-je besoin d'une connexion Internet ou d'un service cellulaire pour flasher le firmware ?
Non. ELRS Mobile propose le **flashage 100 % hors ligne**. Tant que vous avez préalablement téléchargé la version du firmware via le gestionnaire de firmware alors que vous étiez connecté au Wi-Fi domestique, l'application peut assembler et flasher dynamiquement le firmware entièrement hors ligne.

## Puis-je flasher mon ExpressLRS Backpack avec ELRS Mobile ?
Oui. ELRS Mobile flashe les quatre types de Backpacks via Wi-Fi : les **TX Backpacks** (intégrés à de nombreuses radiocommandes et modules TX), les **VRx Backpacks** (lunettes et récepteurs vidéo, tels que les lunettes HDZero), les **Timer Backpacks** (chronomètres de course RotorHazard) et les **AAT Backpacks** (suiveurs d'antenne). Les versions de Backpack à partir de la 1.5.0 sont prises en charge et, tout comme le firmware du récepteur, elles peuvent être téléchargées à la maison et flashées hors ligne sur le terrain.

## Comment mettre mon Backpack en mode Wi-Fi ?
Chaque Backpack rejoint son propre point d'accès avec le mot de passe `expresslrs` :
* **TX Backpack :** Dans le script Lua ExpressLRS de votre radiocommande, ouvrez **WiFi Connectivity** et choisissez **Enable Backpack WiFi**. Rejoignez `ExpressLRS TX Backpack`.
* **VRx Backpack :** Les lunettes ou le récepteur vidéo étant allumés et liés à votre TX, ouvrez **WiFi Connectivity** dans le script Lua et choisissez **Enable VRx WiFi**. Rejoignez `ExpressLRS VRx Backpack`.
* **Timer Backpack :** Dans RotorHazard, ouvrez les paramètres du plugin ExpressLRS Backpack et choisissez **Start Backpack WiFi**. Rejoignez `ExpressLRS Timer Backpack`.
* **AAT Backpack :** Appuyez une fois sur le bouton de l'AAT Backpack, jusqu'à ce que son écran affiche "Wifi mode". Rejoignez `ExpressLRS AAT Backpack`.

**Remarque :** Pour un TX Backpack, ne rejoignez pas `ExpressLRS TX`. Ce réseau appartient à l'émetteur lui-même et il ne peut pas mettre à jour le Backpack.

## L'application indique que mon appareil n'est pas un Backpack (ou n'est pas un récepteur/émetteur).
Un Backpack est une puce Wi-Fi séparée avec son propre firmware. Le firmware d'un Backpack rendrait un récepteur ou un émetteur inutilisable, et le firmware d'un récepteur/émetteur ferait de même pour un Backpack, c'est pourquoi l'application refuse d'envoyer l'un ou l'autre au mauvais appareil. Elle vérifie également que le firmware correspond au type de Backpack connecté. Assurez-vous que votre téléphone est connecté au bon point d'accès et que le commutateur **RX/TX | Backpack** ainsi que le type de Backpack correspondent à l'appareil que vous flashez.

## Mon Backpack indique un nom de cible que l'application ne reconnait pas.
De nombreux Backpacks utilisant encore leur firmware d'usine indiquent leur propre nom de cible, c'est donc courant lors du premier flash. L'application vous demande de confirmer au lieu de bloquer le flash. Vérifiez que le fabricant et le produit que vous avez sélectionnés correspondent à votre matériel réel, puis continuez.

## Que sont les profils de flashage et comment les utiliser ?
Les profils de flashage vous permettent d'enregistrer et de basculer entre plusieurs configurations de flash (par exemple, "Mes Quads", "Stock / Réinitialisation d'usine", "Race Spec"). Chaque profil stocke en toute sécurité sa propre phrase de liaison, son SSID Wi-Fi, son mot de passe Wi-Fi, ses domaines réglementaires et son intervalle d'activation automatique du Wi-Fi.

Pour les utiliser :
1. Appuyez sur l'icône **+** (Ajouter) à côté du menu déroulant "Flashing Profile" dans la carte **Configuration Options**.
2. Nommez votre nouveau profil et personnalisez les paramètres. Les modifications sont enregistrées automatiquement et instantanément.
3. Sélectionnez n'importe quel profil dans le menu déroulant pour échanger automatiquement tous les paramètres.
4. Pour supprimer un profil, sélectionnez-le et appuyez sur l'icône corbeille/suppression (vous devez avoir au moins deux profils pour en supprimer un).

## J'obtiens une erreur "Pas assez d'espace" lors du flashage de mon récepteur ESP8285.
Les puces ESP8285 (comme celles que l'on trouve sur de nombreuses cartes AIO) ne disposent que d'1 Mo de stockage physique total. Mettre à jour directement vers une version majeure (comme de la 3.x à la 4.x) via Wi-Fi peut saturer l'espace de la double partition car le fichier entrant est trop volumineux pour être décompressé en même temps que le firmware actuellement en cours d'exécution.

**Comment résoudre le problème :** Tout d'abord, flashez votre récepteur vers une version intermédiaire (comme la **3.6.3**). Une fois qu'il exécute le firmware plus léger 3.6.3, vous disposerez de suffisamment d'espace de partition pour flasher avec succès votre cible 4.0 souhaitée. Alternativement, activez le **Mode Expert** dans les paramètres, enregistrez le binaire compilé localement et flashez-le manuellement via une connexion filaire Betaflight Passthrough.

## Où puis-je trouver le script Lua ExpressLRS pour ma radiocommande ?
ELRS Mobile intègre directement le script Lua universel et indépendant de la version ! Pour l'obtenir :
1. Allez dans **Settings** et activez le **Mode Expert**.
2. Appuyez sur **Export ELRS Lua Script**.
3. Cela enregistre `elrs.lua` directement sur le stockage local de votre téléphone. Allumez votre radiocommande et connectez-la à votre téléphone via USB, assurez-vous de sélectionner le mode "Stockage USB" sur votre radiocommande et transférez le fichier dans votre dossier `SCRIPTS/TOOLS` à l'aide du gestionnaire de fichiers de votre téléphone.

**Remarque :** Vous devez supprimer toutes les versions précédentes du script elrs.lua (par ex. elrs_v2.lua, elrs_v3.lua, etc.) de la carte SD de votre radiocommande avant d'utiliser le nouveau script.

## Que se passe-t-il si un flash échoue et que mon appareil ne répond plus ?
Si votre appareil ne répond plus après un échec de flash, vous pouvez facilement le récupérer :
1. Maintenez enfoncé le bouton BOOT de l'appareil tout en le branchant via USB pour entrer en mode chargeur de démarrage (bootloader).
2. Utilisez un ordinateur et l'outil ELRS Web Flasher pour reflasher l'appareil via une connexion filaire USB/UART.
3. Pour les appareils compatibles Wi-Fi, vous pouvez également maintenir le bouton BOOT 

**Remarque :** Il y a un lien vidéo sur l'onglet Ressources qui montre comment procéder.

## Puis-je enregistrer le fichier du firmware sur mon téléphone sans le flasher ?
Oui. En allant dans **Settings** et en activant le **Mode Expert**, vous débloquez la possibilité d'enregistrer le binaire du firmware assemblé directement sur le stockage local de votre appareil mobile au lieu de le flasher immédiatement par les airs (OTA).

C'est particulièrement utile si vous souhaitez flasher l'appareil manuellement à l'aide d'un programmateur matériel dédié (comme un adaptateur STLink ou FTDI).

## J'obtiens une erreur "Target Mismatch" (Inadéquation de cible). Que dois-je faire ?
Une erreur d'inadéquation de cible se produit lorsque la cible matérielle que vous avez sélectionnée dans l'application ne correspond pas à la cible du firmware actuellement exécuté sur l'appareil.

Pour éviter des dommages accidentels, l'application vous avertira si une inadéquation est détectée. Cependant, si vous êtes sûr que la cible sélectionnée est correcte (par exemple, si vous convertissez un appareil vers une variante de firmware différente ou si vous corrigez un précédent flash incorrect), vous pouvez appuyer sur **FORCE FLASH** dans la boîte de dialogue d'inadéquation pour ignorer la vérification et procéder au flash.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->