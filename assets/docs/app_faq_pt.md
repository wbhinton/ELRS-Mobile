# Passo a passo

## Fase 1: Armazenando o Firmware em Cache
1. **Conecte-se à Internet:** Certifique-se de que seu telefone está conectado à internet (por exemplo, Wi-Fi residencial ou rede móvel).
2. **Abra o Firmware Manager:** Navegue até o Firmware Manager no aplicativo.
3. **Baixe o Release:** Toque no ícone de download ao lado do release do ExpressLRS desejado. Isso armazena com segurança os targets de firmware necessários e as definições de hardware no seu telefone para uso 100% offline.
4. **Firmware do Backpack:** Para atualizar um Backpack, abra a aba **Backpack** no Firmware Manager e baixe um release do Backpack da mesma forma.

## Fase 2: Conectando-se ao Seu Dispositivo
1. **Ligue o Dispositivo:** Ligue seu Receiver (RX) ou Transmitter (TX) ExpressLRS.
2. **Aguarde o Hotspot:** Aguarde o dispositivo entrar no modo de Hotspot Wi-Fi (indicado por um LED piscando rapidamente).
3. **Conecte-se ao Hotspot:** Conecte o Wi-Fi do seu telefone à rede `ExpressLRS RX` ou `ExpressLRS TX` usando a senha `expresslrs`.
* **Nota:** O ELRS Mobile gerencia nativamente o roteamento forçado, garantindo que seu telefone não mude silenciosamente de volta para 5G/LTE.

## Fase 3: Gravando o Firmware
1. **Navegue até Flash Device:** No Dashboard principal, selecione **Flash Device**.
2. **Seleção de Target:** Use os menus suspensos em cascata para selecionar o fabricante e o target de hardware específico.
3. **Seleção de Versão:** Escolha uma versão de firmware disponível no seu repositório offline.
4. **Configuração e Perfis:** Escolha ou crie um **Flashing Profile** (por exemplo, "Meus Quads", "Race Spec") para carregar suas credenciais personalizadas. O aplicativo persiste o Wi-Fi SSID, a senha do Wi-Fi, a Binding Phrase, o Domínio Regulatório e os intervalos de ativação automática (Auto-On) nesses perfis nomeados para que você não precise redigitá-los ao alternar entre diferentes configurações.
5. **Compilar e Gravar (Build & Flash):** Toque em **FLASH**. O sistema aplica o patch no binário com suas credenciais locais e o envia.
* **Crucial:** Sempre aguarde a confirmação de sucesso e o LED do dispositivo voltar a piscar antes de desconectar!

## Gravando um Backpack
1. **Baixe o Firmware do Backpack:** Enquanto estiver online, baixe um release do Backpack (1.5.0 ou mais recente) na aba **Backpack** do Firmware Manager.
2. **Inicie o Wi-Fi do Backpack:** Cada tipo de Backpack inicia seu hotspot de maneira diferente. Na tela de Flash, alterne para **Backpack**, escolha seu **Backpack Type** e toque em **How do I connect to my Backpack?** para ver os passos.
3. **Entre no Hotspot do Backpack:** Conecte seu telefone à rede própria do Backpack (por exemplo, `ExpressLRS TX Backpack`) com a senha `expresslrs`. O aplicativo encontra o Backpack e muda a tela de Flash para o modo Backpack.
4. **Selecione Target e Versão:** Escolha o fabricante e o produto do seu Backpack, e uma versão baixada do Backpack.
5. **Gravar:** Toque em **FLASH**. Sua Binding Phrase, rede Wi-Fi, senha e o intervalo de Wi-Fi auto-on do perfil ativo são embutidos no firmware do Backpack, assim como o ExpressLRS Web Flasher faz.

---

# FAQ

## Preciso de conexão com a internet ou serviço de celular para gravar o firmware?
Não. O ELRS Mobile possui **Gravação 100% Offline** (**100% Offline Flashing**). Desde que você tenha baixado previamente a versão do firmware através do Firmware Manager enquanto estava no Wi-Fi de casa, o aplicativo pode montar e gravar dinamicamente o firmware completamente offline.

## Posso atualizar meu ExpressLRS Backpack com o ELRS Mobile?
Sim. O ELRS Mobile grava todos os quatro tipos de Backpack via Wi-Fi: **TX Backpacks** (embutidos em muitos rádios e módulos TX), **VRx Backpacks** (óculos e receptores de vídeo, como os óculos HDZero), **Timer Backpacks** (cronometristas de corrida RotorHazard) e **AAT Backpacks** (rastreadores de antena). Releases de Backpack a partir da versão 1.5.0 são suportados e, assim como o firmware de receptores, podem ser baixados em casa e gravados offline no campo.

## Como coloco meu Backpack no modo Wi-Fi?
Cada Backpack inicia seu próprio hotspot com a senha `expresslrs`:
* **TX Backpack:** No script Lua do ExpressLRS no seu rádio, abra **WiFi Connectivity** e escolha **Enable Backpack WiFi**. Conecte-se a `ExpressLRS TX Backpack`.
* **VRx Backpack:** Com os óculos ou receptor de vídeo ligados e vinculados (bound) ao seu TX, abra **WiFi Connectivity** no script Lua e escolha **Enable VRx WiFi**. Conecte-se a `ExpressLRS VRx Backpack`.
* **Timer Backpack:** No RotorHazard, abra as configurações do plugin ExpressLRS Backpack e escolha **Start Backpack WiFi**. Conecte-se a `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Pressione o botão no AAT Backpack uma vez, até que sua tela mostre "Wifi mode". Conecte-se a `ExpressLRS AAT Backpack`.

**Nota:** Para um TX Backpack, não se conecte a `ExpressLRS TX`. Essa rede pertence ao próprio transmissor e ela não pode atualizar o Backpack.

## O aplicativo diz que meu dispositivo não é um Backpack (ou não é um receptor/transmissor).
Um Backpack é um chip Wi-Fi separado com seu próprio firmware. O firmware do Backpack deixaria um receptor ou transmissor inutilizável, e o firmware de receptor/transmissor faria o mesmo com um Backpack, então o aplicativo recusa-se a enviar qualquer um deles para o dispositivo errado. Ele também verifica se o firmware é para o tipo de Backpack conectado. Certifique-se de que seu telefone está conectado ao hotspot correto e que a chave **RX/TX | Backpack** e o Backpack Type correspondem ao dispositivo que você está gravando.

## Meu Backpack relata um nome de target que o aplicativo não reconhece.
Muitos Backpacks ainda com seu firmware de fábrica relatam um nome de target próprio, então isso é comum no primeiro flash. O aplicativo pede para você confirmar em vez de bloquear a gravação. Verifique se o fabricante e o produto que você selecionou são o seu hardware real e continue.

## O que são Flashing Profiles e como eu os uso?
Os Flashing Profiles permitem que você salve e alterne entre várias configurações de gravação (por exemplo, "Meus Quads", "Padrão / Reset de Fábrica", "Race Spec"). Cada perfil armazena com segurança sua própria Binding Phrase, Wi-Fi SSID, senha do Wi-Fi, domínios regulatórios e intervalo de Wi-Fi auto-on.

Para usá-los:
1. Toque no ícone **+** (Adicionar) ao lado do menu suspenso "Flashing Profile" no card **Configuration Options**.
2. Dê um nome ao seu novo perfil e personalize as configurações. As edições são salvas automaticamente instantaneamente.
3. Selecione qualquer perfil no menu suspenso para trocar automaticamente todos os parâmetros.
4. Para excluir um perfil, selecione-o e toque no ícone de lixeira/excluir (você deve ter pelo menos dois perfis para excluir um).

## Recebo um erro de "Espaço insuficiente" ("Not enough space") ao gravar meu receptor ESP8285.
Os chips ESP8285 (como os encontrados em muitas placas AIO) possuem apenas 1MB de armazenamento físico total. Atualizar diretamente para um release principal (como de 3.x para 4.x) via Wi-Fi pode esgotar o espaço de partição dupla porque o arquivo entrante é muito grande para ser descompactado junto com o firmware atualmente em execução.

**Como corrigir:** Primeiro, grave no seu receptor uma versão intermediária (como **3.6.3**). Assim que ele estiver rodando o firmware mais leve 3.6.3, você terá espaço de partição suficiente para gravar com sucesso no target 4.0 desejado. Como alternativa, habilite o **Expert Mode** nas Configurações, salve o binário compilado localmente e grave-o manualmente via uma conexão com fio Betaflight Passthrough.

## Onde encontro o script Lua do ExpressLRS para o meu rádio?
O ELRS Mobile vem com o script Lua universal e agnóstico de versão integrado! Para obtê-lo:
1. Vá em **Settings** e ative o **Expert Mode**.
2. Toque em **Export ELRS Lua Script**.
3. Isso salva o arquivo `elrs.lua` diretamente no armazenamento local do seu telefone. Ligue seu rádio e conecte-o ao seu telefone via USB, certifique-se de selecionar o modo "USB Storage" no seu rádio e transfira o arquivo para a sua pasta `SCRIPTS/TOOLS` usando o gerenciador de arquivos do seu telefone.

**Nota:** Você precisa excluir quaisquer versões anteriores do script elrs.lua (por exemplo, elrs_v2.lua, elrs_v3.lua, etc.) do cartão SD do seu rádio antes de usar o novo script.

## E se uma gravação falhar e meu dispositivo parar de responder?
Se o seu dispositivo não estiver respondendo após uma gravação falha, você pode recuperá-lo facilmente:
1. Segure o botão BOOT no dispositivo enquanto o conecta via USB para entrar no modo bootloader.
2. Use um computador e o ELRS Web Flasher para regravar o dispositivo através de uma conexão com fio USB/UART.
3. Para dispositivos com capacidade Wi-Fi, você também pode segurar o BOOT...

**Nota:** Há um link de vídeo na aba Resources que mostra como fazer isso.

## Posso salvar o arquivo de firmware no meu telefone sem gravá-lo?
Sim. Ao ir em **Settings** e habilitar o **Expert Mode**, você desbloqueia a capacidade de salvar o binário de firmware montado diretamente no armazenamento local do seu dispositivo móvel, em vez de gravá-lo imediatamente Over-The-Air (OTA).

Isso é especialmente útil se você quiser gravar o dispositivo manualmente usando um programador de hardware dedicado (como um adaptador STLink ou FTDI).

## Estou recebendo um erro "Target Mismatch". O que devo fazer?
Um erro de incompatibilidade de target ocorre quando o target de hardware que você selecionou no aplicativo não corresponde ao target do firmware atualmente em execução no dispositivo.

Para evitar danos acidentais, o aplicativo o avisará se uma incompatibilidade for detectada. No entanto, se você tiver certeza de que o target selecionado está correto (por exemplo, se você estiver convertendo um dispositivo para uma variante de firmware diferente ou corrigindo uma gravação incorreta anterior), você pode tocar em **FORCE FLASH** no diálogo de incompatibilidade para ignorar a verificação e prosseguir com a gravação.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->