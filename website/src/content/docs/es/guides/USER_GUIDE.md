---
title: "Guía de usuario"
slug: es/user_guide
sidebar:
  order: 1
---

ELRS Mobile flashea y configura receptores (RX) y transmisores (TX) de ExpressLRS desde tu teléfono, a través de Wi-Fi, sin una laptop y sin conexión a internet en el campo. Funciona con hardware basado en ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) y con el firmware de ExpressLRS 3.3.x y 4.x. También flashea ExpressLRS Backpacks: TX, VRx, Timer y AAT. Consulta [Hardware compatible](/supported_hardware) para ver todos los dispositivos compatibles.

El flujo de trabajo consta de dos mitades: descarga el firmware mientras tengas internet y luego flashea en cualquier lugar.

---

## Instalación

| Plataforma | Dónde obtenerlo |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone y iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, sin Google Play | [Descarga directa de APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [Lanzamientos de GitHub](https://github.com/wbhinton/ELRS-Mobile/releases) o [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Las versiones de las tiendas se actualizan a través de Google Play y el App Store. El APK de descarga directa busca una nueva versión una vez al día y ofrece descargarla; también puedes buscar en cualquier momento desde **Configuración → Acerca de y legal → Buscar actualizaciones**, omitir una versión o recibir un recordatorio más tarde. Tus configuraciones y perfiles se conservan al instalar una actualización.

¿Quieres nuevas funciones antes? Únete a la [beta de Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) o a la [beta de TestFlight](https://testflight.apple.com/join/jwU1WrpX).

En el primer inicio, la aplicación muestra un aviso breve. Flashear el firmware siempre conlleva cierto riesgo para tu hardware; acéptalo para continuar.

---

## Inicio rápido: flasheando tu primer dispositivo

### Paso 1: Descargar el firmware (en casa)

1. En el Panel (Dashboard), abre **Gestor de firmware** (Firmware Manager).
2. Toca el icono de descarga junto a la versión de ExpressLRS que desees. Solo se muestran las versiones 3.3.0 y posteriores: son las primeras con el firmware unificado sobre el cual se basa ELRS Mobile.
3. Cuando finalice la descarga, la versión mostrará **Listo para uso sin conexión** (Ready for offline use). El firmware y las definiciones de hardware que necesita ahora están almacenados en tu teléfono.

Descarga el firmware con tu red Wi-Fi doméstica o datos móviles. No puedes descargarlo mientras tu teléfono esté conectado al punto de acceso Wi-Fi de un receptor o transmisor, porque esa red no tiene internet.

El Gestor de firmware tiene dos pestañas: **RX/TX** para el firmware de receptores y transmisores, y **Backpack** para el [firmware de Backpack](#flashear-un-backpack). El encabezado muestra cuántas versiones has almacenado en comparación con tu límite. El límite se aplica a cada pestaña por separado, por lo que descargar una versión de Backpack nunca elimina el firmware del receptor. Cámbialo en **Configuración → Aplicación y almacenamiento → Máx. de versiones en caché** (Settings → App & Storage → Max Cached Versions), y elimina las versiones que ya no necesites.

### Paso 2: Conectarte a tu dispositivo

1. Enciende tu receptor o transmisor y espera a que inicie su punto de acceso Wi-Fi. Por defecto, esto ocurre 60 segundos después del encendido si no se ha conectado a su dispositivo emparejado. Los transmisores también pueden iniciar el Wi-Fi desde el script de Lua de ExpressLRS en tu radio.
2. En tu teléfono, únete a la red **ExpressLRS RX** o **ExpressLRS TX**. La contraseña es `expresslrs`.
3. Abre ELRS Mobile. El Panel encuentra el dispositivo automáticamente y muestra su nombre de producto, versión de firmware, target y dominio regulatorio.

Si el Panel muestra **No se encontró ningún dispositivo** (No Device Found), toca **Reintentar** (Retry). Si tu dispositivo está en una red diferente (por ejemplo, conectado a tu Wi-Fi doméstico), toca el icono de engranaje en la tarjeta del dispositivo e introduce su dirección IP.

Los dispositivos que ejecutan firmware anterior a la versión 3.1 también se detectan, por lo que puedes actualizarlos a una versión actual.

### Paso 3: Flashear

1. En el Panel, toca **Flashear dispositivo** (Flash Device).
2. Comprueba el target. La aplicación preselecciona el target que coincide con el dispositivo conectado cuando es posible; de lo contrario, elige Tipo de dispositivo (Device Type), Proveedor de dispositivo (Device Vendor), Regulación y frecuencia (Regulatory & Frequency) y Target de dispositivo (Device Target).
3. Elige la versión del firmware. Las versiones que hayas descargado estarán marcadas como **(En caché)** [(Cached)]. Si el hardware necesita una versión más nueva de la que tienes, la aplicación te lo indicará y te ofrecerá descargar una compatible.
4. Comprueba las opciones del firmware: perfil de flasheo, frase de vinculación (binding phrase), red Wi-Fi y contraseña, dominio regulatorio y intervalo de encendido automático de Wi-Fi.
5. Toca **Flashear** (Flash).

La barra de progreso sigue cada paso: localizar y descomprimir el firmware descargado, compilarlo con tus configuraciones, subirlo y **Escribiendo en el dispositivo — Por favor, espera** (Writing to Device — Please Wait) mientras el dispositivo lo instala y se reinicia. Cuando el dispositivo lo confirme, verás **¡Faseado exitoso! El dispositivo se está reiniciando** (Flashing Successful! Device is rebooting), y el Panel se reconectará una vez que vuelva a estar en línea.

---

## Flashear un Backpack

Un ExpressLRS Backpack es un chip Wi-Fi independiente que se encuentra junto a un transmisor, gafas (goggles), un temporizador de carreras (race timer) o un rastreador de antena (antenna tracker), con su propio firmware. ELRS Mobile flashea los cuatro tipos a través del propio punto de acceso Wi-Fi del Backpack, sin conexión, de la misma manera que flashea los receptores:

| Tipo de Backpack | Se encuentra en |
| :--- | :--- |
| TX Backpack | Radios y módulos TX |
| VRx Backpack | Gafas FPV y receptores de video, como las Gafas HDZero |
| Timer Backpack | Temporizadores de carreras RotorHazard |
| AAT Backpack | Rastreadores de antena |

Se admiten versiones de Backpack desde la 1.5.0 en adelante.

### Paso 1: Descargar el firmware del Backpack (en casa)

En el **Gestor de firmware**, abre la pestaña **Backpack** y toca el icono de descarga junto a la versión de Backpack que desees.

### Paso 2: Iniciar el Wi-Fi del Backpack

Cada tipo de Backpack inicia su punto de acceso de manera diferente. La aplicación también muestra estos pasos: en la pantalla de flasheo, cambia a **Backpack**, elige tu **Tipo de Backpack** (Backpack Type) y toca **¿Cómo me conecto a mi Backpack?** (How do I connect to my Backpack?)

- **TX Backpack:** Enciende tu radio con el módulo TX instalado. En el script de Lua de ExpressLRS, abre **Conectividad Wi-Fi** (WiFi Connectivity) y elige **Habilitar Wi-Fi del Backpack** (Enable Backpack WiFi). Únete a **ExpressLRS TX Backpack**.
- **VRx Backpack:** Enciende las gafas o el receptor de video, y la radio a cuyo TX está vinculado. En el script de Lua, abre **Conectividad Wi-Fi** y elige **Habilitar Wi-Fi del VRx** (Enable VRx WiFi). Únete a **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Con el temporizador encendido, abre la configuración del complemento ExpressLRS Backpack en RotorHazard y elige **Iniciar Wi-Fi del Backpack** (Start Backpack WiFi). Únete a **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Enciende el rastreador y presiona el botón del AAT Backpack una vez. Su pantalla muestra "Modo Wi-Fi" (Wifi mode). Únete a **ExpressLRS AAT Backpack**.

La contraseña es `expresslrs`. Regresa a ELRS Mobile: encontrará el Backpack automáticamente y el Panel mostrará que hay un Backpack conectado.

:::caution[TX Backpack: únete a la red del Backpack]
Un transmisor puede iniciar dos puntos de acceso. **ExpressLRS TX** pertenece al propio transmisor y no puede actualizar el Backpack; únete a **ExpressLRS TX Backpack**.
:::

### Paso 3: Flashear

1. En el Panel, toca **Flashear dispositivo**. El interruptor **RX/TX | Backpack** en la parte superior se establece en **Backpack** cuando hay un Backpack conectado.
2. Elige el tipo de Backpack, el fabricante y el producto. Si la aplicación puede determinar qué Backpack está conectado, completará estos campos por ti.
3. Elige una versión de Backpack descargada.
4. Comprueba las opciones. Tu frase de vinculación, red Wi-Fi y contraseña, y el intervalo de encendido automático de Wi-Fi del perfil de flasheo activo se integran en el firmware del Backpack, al igual que lo hace el Flashear Web de ExpressLRS (ExpressLRS Web Flasher).
5. Toca **Flashear** y espera la confirmación antes de apagar.

---

## Verificaciones de seguridad

La aplicación comprueba tus elecciones antes de flashear y se detiene si algo parece incorrecto.

:::danger[Chip incompatible]
El firmware de un chip nunca puede ejecutarse en otro (por ejemplo, el firmware de ESP32 en un receptor ESP8285). La aplicación bloquea el flasheo y te indica a qué chip pertenece cada uno. Elige un target para el chip de tu dispositivo.
:::

:::caution[Desajuste de target]
Si el target seleccionado no coincideกับ con el producto que informa el dispositivo, verás **Desajuste de target** (Target Mismatch). Comprueba primero tu selección. Si estás seguro de que es correcta (por ejemplo, recuperándote de un mal flasheo o cambiando a una definición de target más nueva), toca **Forzar flasheo** (Force Flash).
:::

:::danger[Firmware de Backpack o receptor en el dispositivo incorrecto]
El firmware de Backpack dejaría un receptor o transmisor inutilizable, y el firmware de receptor o transmisor haría lo mismo con un Backpack. La aplicación reconoce qué tipo de dispositivo está conectado y qué tipo de Backpack es, y bloquea el firmware destinado a cualquier otra cosa. Únete al punto de acceso del dispositivo correcto o cambia la configuración **RX/TX | Backpack**.
:::

:::note[Backpack con firmware de fábrica]
Muchos Backpacks que aún tienen su firmware de fábrica informan un nombre de target propio (el de un RadioMaster Pocket informa `DUPLETX_TX_BACKPACK`). Cuando la aplicación no reconoce el nombre, explica esto en lugar de advertir sobre una discrepancia y te pide que confirmes tu hardware antes de flashear.
:::

:::note[Sin frase de vinculación]
Flashear sin una frase de vinculación funciona, pero el dispositivo solo se vinculará usando la frase predeterminada (vacía). La aplicación pregunta antes de continuar.
:::

:::caution[Flasheo no confirmado]
Si el dispositivo se desconecta antes de confirmar el flasheo (perdió energía, se reinició o se cortó el enlace Wi-Fi), la aplicación no puede saber si la actualización terminó. Muestra una advertencia ámbar en lugar de informar éxito. Vuelve a conectarte y comprueba la versión del firmware en el Panel; si no ha cambiado, vuelve a flashear.
:::

---

## Perfiles de flasheo

Un perfil de flasheo guarda una frase de vinculación, una red Wi-Fi doméstica y su contraseña, dominios regulatorios predeterminados y el intervalo de encendido automático de Wi-Fi bajo un nombre. Usa uno por flota o configuración de radio, y cambia entre ellos con un solo toque.

Gestiona los perfiles en **Configuración → Perfiles y red** (Settings → Profiles & Network):

- **Añadir:** toca **+**, escribe un nombre y toca **Añadir**.
- **Cambiar:** elige un perfil de la lista **Perfil de flasheo** (Flashing Profile). También está disponible en la pantalla de flasheo.
- **Editar:** cambia cualquier campo; el perfil activo se guarda automáticamente.
- **Eliminar:** selecciona el perfil y toca el icono de eliminar. Siempre conservarás al menos un perfil.

Las frases de vinculación y las contraseñas de Wi-Fi se almacenan en el almacenamiento seguro cifrado de tu teléfono.

---

## Configuración del dispositivo

En el Panel, toca **Configuración del dispositivo** (Device Config) para abrir la propia página de configuración de ExpressLRS del dispositivo conectado dentro de la aplicación. Úsala para cambiar la configuración de Wi-Fi y vinculación, coincidencia de modelo (model match), protocolo serial, mapeo de salida PWM y otras opciones del dispositivo. La aplicación mantiene la página bloqueada en tu dispositivo.

---

## Configuración

| Sección | Qué hay ahí |
| :--- | :--- |
| Perfiles y red | Perfiles de flasheo, frase de vinculación, red Wi-Fi doméstica y contraseña, dominios regulatorios predeterminados de 2.4 GHz y sub-GHz |
| Aplicación y almacenamiento | Máximo de versiones en caché (contadas por separado para el firmware de RX/TX y Backpack), Gestor de firmware, borrar la caché de firmware, idioma de la aplicación, análisis de uso anónimo (activado por defecto; desactívalo con **Compartir análisis** [Share Analytics]) |
| Avanzado y depuración | Modo experto y sus herramientas (abajo) |
| Acerca de y legal | Versión de la aplicación, aviso legal y licencia, apoyar el desarrollo y **Buscar actualizaciones** en el APK de descarga directa |

Cambia el idioma de la aplicación desde Configuración o desde el botón de idioma en la barra superior. ELRS Mobile está disponible en 18 idiomas.

---

## Modo experto

Activa **Configuración → Avanzado y depuración → Modo experto** (Settings → Advanced & Debug → Expert Mode) para desbloquear:

- **Targets STM32.** El hardware antiguo basado en STM32 no se puede flashear por Wi-Fi, y solo ExpressLRS 3.3.x lo admite. La aplicación compila el firmware con tus configuraciones para que puedas flashearlo desde una PC con un STLink o pass-through de Betaflight.
- **Descargar binario** (Download Binary). Guarda el archivo de firmware compilado en lugar de flashearlo, para flasheo manual o auditoría.
- **Exportar script Lua de ELRS** (Export ELRS Lua Script). Guarda `elrs.lua` para radios EdgeTX y OpenTX.
- **Enviar informe de depuración** (Submit Debug Report). Envía información del dispositivo y registros de la aplicación para ayudar a corregir un error. Las frases de vinculación y las contraseñas de Wi-Fi nunca se incluyen.

---

## Solución de problemas

**El Panel no puede encontrar mi dispositivo.** Asegúrate de que tu teléfono siga conectado a la red Wi-Fi del dispositivo; algunos teléfonos abandonan las redes que no tienen internet. En Android, ELRS Mobile mantiene su tráfico en esa red Wi-Fi incluso sin internet. Toca **Reintentar** o introduce la dirección IP del icono de engranaje (`10.0.0.1` en el propio punto de acceso del dispositivo).

**Mi Backpack no se encuentra.** Comprueba que tu teléfono se haya unido a la propia red del Backpack (por ejemplo, **ExpressLRS TX Backpack**, no **ExpressLRS TX**) y que el Wi-Fi del Backpack siga encendido. Si se agotó el tiempo de espera, vuelve a encender el Wi-Fi como se describe en [Flashear un Backpack](#flashear-un-backpack).

**No puedo descargar el firmware.** Desconéctate del punto de acceso del dispositivo y utiliza una red con internet.

**Mi dispositivo no responde después de un flasheo fallido.** Mantén presionado el botón BOOT mientras lo enchufas por USB para entrar al modo gestor de arranque (bootloader), luego vuelve a flashear con el [Flasheador Web de ExpressLRS](https://expresslrs.org/flasher). Los dispositivos compatibles con Wi-Fi también se pueden recuperar manteniendo presionado BOOT durante 60 segundos para iniciar el punto de acceso Wi-Fi. La pantalla de **Ayuda y soporte** (Help & Support) dentro de la aplicación tiene estos pasos, una sección de preguntas frecuentes (FAQ) y enlaces al Discord de ExpressLRS.

**Mis perfiles desaparecieron después de actualizar.** Actualizar directamente desde la versión v1.0.43 o anterior a la v1.0.45 o posterior no puede transferir perfiles guardados, frases de vinculación y configuraciones de Wi-Fi a través de una actualización de almacenamiento. La aplicación te avisa una vez; vuelve a introducirlos en Configuración.

---

Los desarrolladores pueden verificar el firmware que compila ELRS Mobile con las [Herramientas de validación de firmware](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->