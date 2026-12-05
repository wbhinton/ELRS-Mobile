# Guía paso a paso

## Fase 1: Almacenamiento en caché del firmware
1. **Conéctate a Internet:** Asegúrate de que tu teléfono esté conectado a internet (por ejemplo, a una red Wi-Fi doméstica o datos móviles).
2. **Abre el Administrador de Firmware:** Ve al Administrador de Firmware en la aplicación.
3. **Descargar versión:** Toca el icono de descarga junto a la versión de ExpressLRS deseada. Esto almacena de forma segura en caché los objetivos de firmware y las definiciones de hardware requeridas en tu teléfono para un uso 100% sin conexión.
4. **Firmware de Backpack:** Para flashear un Backpack, abre la pestaña **Backpack** en el Administrador de Firmware y descarga una versión de Backpack de la misma manera.

## Fase 2: Conexión a tu dispositivo
1. **Enciende el dispositivo:** Enciende tu Receptor (RX) o Transmisor (TX) ExpressLRS.
2. **Espera al punto de acceso:** Espera a que el dispositivo entre en modo de punto de acceso Wi-Fi (indicado por un LED parpadeando rápidamente).
3. **Conéctate al punto de acceso:** Conecta el Wi-Fi de tu teléfono a la red `ExpressLRS RX` o `ExpressLRS TX` usando la contraseña `expresslrs`.
* **Nota:** ELRS Mobile maneja de forma nativa el enrutamiento forzado, asegurando que tu teléfono no vuelva a cambiar silenciosamente a 5G/LTE.

## Fase 3: Flasheo del firmware
1. **Ir a Flashear Dispositivo:** Desde el Panel principal (Dashboard), selecciona **Flash Device**.
2. **Selección de objetivo:** Usa los menús desplegables en cascada para seleccionar el fabricante y el objetivo de hardware específico.
3. **Selección de versión:** Elige una versión de firmware disponible en tu repositorio sin conexión.
4. **Configuración y perfiles:** Elige o crea un **Perfil de Flasheo** (por ejemplo, "Mis Quads", "Race Spec") para cargar tus credenciales personalizadas. La aplicación guarda el SSID de Wi-Fi, la contraseña de Wi-Fi, la frase de vinculación (Binding Phrase), el dominio regulatorio y los intervalos de encendido automático en estos perfiles nombrados para que no tengas que volver a introducirlos al cambiar entre diferentes configuraciones.
5. **Compilar y Flashear:** Toca **FLASH**. El sistema parchea el binario con tus credenciales locales y lo sube.
* **Crucial:** ¡Espera siempre a que aparezca la confirmación de éxito y a que el LED del dispositivo vuelva a parpadear antes de desconectarlo!

## Flasheo de un Backpack
1. **Descargar el firmware del Backpack:** Mientras estés en línea, descarga una versión de Backpack (1.5.0 o posterior) desde la pestaña **Backpack** del Administrador de Firmware.
2. **Iniciar el Wi-Fi del Backpack:** Cada tipo de Backpack inicia su punto de acceso de manera diferente. En la pantalla de Flash, cambia a **Backpack**, elige tu **Tipo de Backpack** y toca **¿Cómo me conecto a mi Backpack?** para ver los pasos.
3. **Únete al punto de acceso del Backpack:** Conecta tu teléfono a la red propia del Backpack (por ejemplo, `ExpressLRS TX Backpack`) con la contraseña `expresslrs`. La aplicación encuentra el Backpack y cambia la pantalla de Flash al modo Backpack.
4. **Selecciona el objetivo y la versión:** Elige el fabricante y el producto de tu Backpack, y una versión de Backpack descargada.
5. **Flashear:** Toca **FLASH**. Tu frase de vinculación, la red Wi-Fi y su contraseña, y el intervalo de encendido automático de Wi-Fi del perfil activo se integran en el firmware del Backpack, tal como lo hace el Web Flasher de ExpressLRS.

---

# Preguntas frecuentes (FAQ)

## ¿Necesito conexión a internet o servicio celular para flashear el firmware?
No. ELRS Mobile cuenta con **Flasheo 100% sin conexión**. Siempre que hayas descargado previamente la versión de firmware a través del Administrador de Firmware mientras estabas conectado a una red Wi-Fi doméstica, la aplicación puede ensamblar y flashear dinámicamente el firmware completamente sin conexión.

## ¿Puedo flashear mi ExpressLRS Backpack con ELRS Mobile?
Sí. ELRS Mobile flashea los cuatro tipos de Backpack a través de Wi-Fi: **TX Backpacks** (integrados en muchas emisoras y módulos TX), **VRx Backpacks** (gafas y receptores de video, como las gafas HDZero), **Timer Backpacks** (temporizadores de carreras RotorHazard) y **AAT Backpacks** (rastreadores de antena). Las versiones de Backpack a partir de la 1.5.0 son compatibles y, al igual que el firmware del receptor, se pueden descargar en casa y flashear sin conexión en el campo de vuelo.

## ¿Cómo pongo mi Backpack en modo Wi-Fi?
Cada Backpack se une a su propio punto de acceso con la contraseña `expresslrs`:
* **TX Backpack:** En el script Lua de ExpressLRS en tu emisora, abre **WiFi Connectivity** y selecciona **Enable Backpack WiFi**. Únete a `ExpressLRS TX Backpack`.
* **VRx Backpack:** Con las gafas o el receptor de video encendidos y vinculados a tu TX, abre **WiFi Connectivity** en el script Lua y selecciona **Enable VRx WiFi**. Únete a `ExpressLRS VRx Backpack`.
* **Timer Backpack:** En RotorHazard, abre la configuración del complemento ExpressLRS Backpack y selecciona **Start Backpack WiFi**. Únete a `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Presiona el botón del AAT Backpack una vez, hasta que su pantalla muestre "Wifi mode". Únete a `ExpressLRS AAT Backpack`.

**Nota:** Para un TX Backpack, no te unas a `ExpressLRS TX`. Esa red pertenece al transmisor en sí y no puede actualizar el Backpack.

## La aplicación dice que mi dispositivo no es un Backpack (o no es un receptor/transmisor).
Un Backpack es un chip Wi-Fi independiente con su propio firmware. El firmware de un Backpack dejaría inutilizable un receptor o transmisor, y el firmware de un receptor/transmisor haría lo mismo con un Backpack, por lo que la aplicación se niega a enviar cualquiera de los dos al dispositivo incorrecto. También comprueba que el firmware corresponda al tipo de Backpack conectado. Asegúrate de que tu teléfono esté conectado al punto de acceso correcto y de que el interruptor **RX/TX | Backpack** y el Tipo de Backpack coincidan con el dispositivo que estás flasheando.

## Mi Backpack informa un nombre de objetivo que la aplicación no reconoce.
Muchos Backpacks que aún tienen su firmware de fábrica informan su propio nombre de objetivo, por lo que esto es común en el primer flasheo. La aplicación te pide que confirmes en lugar de bloquear el flasheo. Comprueba que el fabricante y el producto que seleccionaste sean tu hardware real y luego continúa.

## ¿Qué son los perfiles de flasheo y cómo los uso?
Los perfiles de flasheo te permiten guardar y alternar entre múltiples configuraciones de flasheo (por ejemplo, "Mis Quads", "Stock / Restablecer de fábrica", "Race Spec"). Cada perfil almacena de forma segura su propia frase de vinculación, SSID de Wi-Fi, contraseña de Wi-Fi, dominios regulatorios e intervalo de encendido automático de Wi-Fi.

Para usarlos:
1. Toca el icono **+** (Añadir) junto al menú desplegable de "Perfil de Flasheo" en la tarjeta de **Opciones de Configuración**.
2. Ponle un nombre a tu nuevo perfil y personaliza los ajustes. Los cambios se guardan automáticamente al instante.
3. Selecciona cualquier perfil del menú desplegable para cambiar automáticamente todos los parámetros.
4. Para eliminar un perfil, selecciónalo y toca el icono de la papelera/eliminar (debes tener al menos dos perfiles para poder eliminar uno).

## Obtengo un error de "Espacio insuficiente" al flashear mi receptor ESP8285.
Los chips ESP8285 (como los que se encuentran en muchas placas AIO) solo tienen 1 MB de almacenamiento físico total. Actualizar directamente a una versión principal (como de la 3.x a la 4.x) a través de Wi-Fi puede agotar el espacio de partición dual porque el archivo entrante es demasiado grande para descomprimirse junto con el firmware que se está ejecutando actualmente. 

**Cómo solucionarlo:** Primero, flashea tu receptor a una versión intermedia (como la **3.6.3**). Una vez que esté ejecutando el firmware más ligero 3.6.3, tendrás suficiente espacio de partición para flashear con éxito al objetivo 4.0 deseado. Alternativamente, habilita el **Modo Experto** en Configuración, guarda el binario compilado localmente y flashealo manualmente a través de una conexión por cable Betaflight Passthrough.

## ¿Dónde encuentro el script Lua de ExpressLRS para mi emisora?
¡ELRS Mobile viene con el script Lua universal e independiente de la versión integrado! Para obtenerlo:
1. Ve a **Settings** y activa el **Modo Experto** (Expert Mode).
2. Toca **Export ELRS Lua Script**.
3. Esto guarda `elrs.lua` directamente en el almacenamiento local de tu teléfono. Enciende tu emisora y conéctala a tu teléfono mediante USB, asegúrate de seleccionar el modo "USB Storage" (Almacenamiento USB) en tu emisora y transfiere el archivo a tu carpeta `SCRIPTS/TOOLS` usando el administrador de archivos de tu teléfono. 

**Nota:** Debes eliminar cualquier versión anterior del script elrs.lua (por ejemplo, elrs_v2.lua, elrs_v3.lua, etc.) de la tarjeta SD de tu emisora antes de usar el nuevo script.

## ¿Qué pasa si un flasheo falla و mi dispositivo deja de responder?
Si tu dispositivo no responde después de un flasheo fallido, puedes recuperarlo fácilmente:
1. Mantén presionado el botón BOOT del dispositivo mientras lo conectas por USB para entrar en el modo gestor de arranque (bootloader).
2. Usa una computadora y el Web Flasher de ExpressLRS para volver a flashear el dispositivo a través de una conexión por cable USB/UART.
3. Para dispositivos con capacidad Wi-Fi, también puedes mantener presionado el botón BOOT.

**Nota:** Hay un enlace de video en la pestaña Recursos (Resources Tab) que muestra cómo hacer esto.

## ¿Puedo guardar el archivo de firmware en mi teléfono sin flashearlo?
Sí. Al ir a **Settings** y habilitar el **Modo Experto** (Expert Mode), desbloqueas la capacidad de guardar el binario de firmware ensamblado directamente en el almacenamiento local de tu dispositivo móvil en lugar de flashearlo inmediatamente de forma inalámbrica (OTA).

Esto es especialmente útil si deseas flashear el dispositivo manualmente usando un programador de hardware dedicado (como un adaptador STLink o FTDI).

## Me aparece un error de "Incompatibilidad de objetivo" (Target Mismatch). ¿Qué debo hacer?
Un error de incompatibilidad de objetivo ocurre cuando el objetivo de hardware que seleccionaste en la aplicación no coincide con el objetivo del firmware que se está ejecutando actualmente en el dispositivo.

Para evitar daños accidentales, la aplicación te advertirá si se detecta una incompatibilidad. Sin embargo, si estás seguro de que el objetivo seleccionado es correcto (por ejemplo, si estás convirtiendo un dispositivo a una variante de firmware diferente o corrigiendo un flasheo incorrecto anterior), puedes tocar **FORCE FLASH** en el cuadro de diálogo de incompatibilidad para omitir la comprobación y continuar con el flasheo.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->