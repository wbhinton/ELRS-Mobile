---
title: "Guia do Usuário"
slug: pt/user_guide
sidebar:
  order: 1
---

O ELRS Mobile flasheia e configura receptores (RX) e transmissores (TX) ExpressLRS a partir do seu celular, via Wi-Fi, sem precisar de um notebook e sem conexão com a internet no campo. Ele funciona com hardware baseado em ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) e firmware ExpressLRS 3.3.x e 4.x. Ele também flasheia Backpacks ExpressLRS: TX, VRx, Timer e AAT. Veja [Hardware Suportado](/supported_hardware) para cada dispositivo compatível.

O fluxo de trabalho tem duas partes: baixe o firmware enquanto tiver internet e, em seguida, faça o flasheamento em qualquer lugar.

---

## Instalação

| Plataforma | Onde obter |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone e iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, sem o Google Play | [Download direto do APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [Lançamentos no GitHub](https://github.com/wbhinton/ELRS-Mobile/releases) ou [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

As versões da loja são atualizadas através do Google Play e da App Store. O APK de download direto verifica se há uma nova versão uma vez por dia e oferece o download; você também pode verificar a qualquer momento em **Configurações → Sobre e Jurídico → Verificar Atualizações**, ignorar uma versão ou ser lembrado mais tarde. Suas configurações e perfis são mantidos quando você instala uma atualização.

Quer novos recursos antecipadamente? Participe da [beta do Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) ou da [beta do TestFlight](https://testflight.apple.com/join/jwU1WrpX).

Na primeira inicialização, o aplicativo exibe um breve aviso de isenção de responsabilidade. O flasheamento de firmware sempre apresenta algum risco ao seu hardware; aceite-o para continuar.

---

## Início rápido: flasheando seu primeiro dispositivo

### Etapa 1: Baixar o firmware (em casa)

1. No Painel (Dashboard), abra o **Gerenciador de Firmware**.
2. Toque no ícone de download ao lado da versão do ExpressLRS desejada. Apenas as versões 3.3.0 e mais recentes são listadas: elas são as primeiras com o firmware unificado no qual o ELRS Mobile se baseia.
3. Quando o download terminar, a versão exibirá **Pronto para uso offline**. O firmware e as definições de hardware necessárias agora estão armazenadas no seu celular.

Baixe o firmware usando o Wi-Fi da sua casa ou dados móveis. Você não pode fazer o download enquanto seu celular estiver conectado ao ponto de acesso (hotspot) Wi-Fi de um receptor ou transmissor, pois essa rede não possui internet.

O Gerenciador de Firmware possui duas abas: **RX/TX** para firmware de receptor e transmissor, e **Backpack** para [firmware de Backpack](#flasheando-um-backpack). O cabeçalho mostra quantas versões você armazenou em relação ao seu limite. O limite se aplica a cada aba separadamente, portanto, baixar uma versão de Backpack nunca remove o firmware do receptor. Altere isso em **Configurações → Aplicativo e Armazenamento → Máx. de Versões em Cache**, e exclua as versões que você não precisa mais.

### Etapa 2: Conectar ao seu dispositivo

1. Ligue o seu receptor ou transmissor e aguarde até que ele inicie o seu hotspot Wi-Fi. Por padrão, isso acontece 60 segundos após a inicialização, caso ele não tenha se conectado ao seu par. Os transmissores também podem iniciar o Wi-Fi a partir do script Lua do ExpressLRS no seu rádio.
2. No seu celular, conecte-se à rede **ExpressLRS RX** ou **ExpressLRS TX**. A senha é `expresslrs`.
3. Abra o ELRS Mobile. O Painel encontra o dispositivo automaticamente e mostra seu nome de produto, versão de firmware, alvo (target) e domínio regulatório.

Se o Painel exibir **Nenhum Dispositivo Encontrado**, toque em **Tentar novamente**. Se o seu dispositivo estiver em uma rede diferente (por exemplo, conectado ao Wi-Fi da sua casa), toque no ícone de engrenagem no cartão do dispositivo e digite seu endereço IP.

Dispositivos rodando firmwares anteriores a 3.1 também são detectados, para que você possa atualizá-los para uma versão atual.

### Etapa 3: Flashear

1. No Painel, toque em **Flashear Dispositivo**.
2. Verifique o alvo. O aplicativo pré-seleciona o alvo correspondente ao dispositivo conectado quando possível; caso contrário, escolha Tipo de Dispositivo, Fabricante do Dispositivo, Domínio Regulatório e de Frequência, e Alvo do Dispositivo.
3. Escolha a versão do firmware. As versões que você baixou estão marcadas como **(Em cache)**. Se o hardware precisar de uma versão mais nova do que a que você possui, o aplicativo informará e oferecerá o download de uma versão compatível.
4. Verifique as opções de firmware: perfil de flasheamento, frase de vinculação (binding phrase), rede Wi-Fi e senha, domínio regulatório e intervalo de ativação automática do Wi-Fi.
5. Toque em **Flashear**.

A barra de progresso acompanha cada etapa: localizar e descompactar o firmware baixado, compilá-lo com suas configurações, enviá-lo e **Escrevendo no Dispositivo — Aguarde** enquanto o dispositivo o instala e reinicia. Quando o dispositivo confirmar, você verá **Flasheamento Bem-Sucedido! O dispositivo está reiniciando**, e o Painel se reconecta assim que ele retornar.

---

## Flasheando um Backpack

Um Backpack ExpressLRS é um chip Wi-Fi separado que fica junto a um transmissor, óculos (goggles), cronômetro de corrida ou rastreador de antena (antenna tracker), com seu próprio firmware. O ELRS Mobile flasheia os quatro tipos através do hotspot Wi-Fi do próprio Backpack, offline, da mesma forma que flasheia os receptores:

| Tipo de Backpack | Encontrado em |
| :--- | :--- |
| TX Backpack | Rádios e módulos TX |
| VRx Backpack | Óculos FPV e receptores de vídeo, como o HDZero Goggles |
| Timer Backpack | Cronômetros de corrida RotorHazard |
| AAT Backpack | Rastreadores de antena |

Versões de Backpack a partir da 1.5.0 são suportadas.

### Etapa 1: Baixar o firmware do Backpack (em casa)

No **Gerenciador de Firmware**, abra a aba **Backpack** e toque no ícone de download ao lado da versão do Backpack desejada.

### Etapa 2: Iniciar o Wi-Fi do Backpack

Cada tipo de Backpack inicia seu hotspot de forma diferente. O aplicativo também mostra esses passos: na tela de flasheamento, mude para **Backpack**, escolha seu **Tipo de Backpack** e toque em **Como me conectar ao meu Backpack?**

- **TX Backpack:** Ligue seu rádio com o módulo TX instalado. No script Lua do ExpressLRS, abra **WiFi Connectivity** e escolha **Enable Backpack WiFi**. Conecte-se a **ExpressLRS TX Backpack**.
- **VRx Backpack:** Ligue os óculos ou o receptor de vídeo e o rádio ao qual o TX está vinculado. No script Lua, abra **WiFi Connectivity** e escolha **Enable VRx WiFi**. Conecte-se a **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Com o cronômetro ligado, abra as configurações do plugin ExpressLRS Backpack no RotorHazard e escolha **Start Backpack WiFi**. Conecte-se a **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Ligue o rastreador e pressione o botão no AAT Backpack uma vez. A tela dele exibirá "Wifi mode". Conecte-se a **ExpressLRS AAT Backpack**.

A senha é `expresslrs`. Retorne ao ELRS Mobile: ele encontra o Backpack automaticamente, e o Painel mostra que um Backpack está conectado.

:::caution[TX Backpack: conecte-se à rede do Backpack]
Um transmissor pode iniciar dois hotspots. **ExpressLRS TX** pertence ao próprio transmissor e não pode atualizar o Backpack; conecte-se a **ExpressLRS TX Backpack**.
:::

### Etapa 3: Flashear

1. No Painel, toque em **Flashear Dispositivo**. A chave **RX/TX | Backpack** na parte superior está definida como **Backpack** quando um Backpack está conectado.
2. Escolha o tipo de Backpack, fabricante e produto. Se o aplicativo puder identificar qual Backpack está conectado, ele preencherá esses campos para você.
3. Escolha uma versão de Backpack baixada.
4. Verifique as opções. Sua frase de vinculação, rede Wi-Fi e senha, e o intervalo de ativação automática do Wi-Fi do perfil de flasheamento ativo são embutidos no firmware do Backpack, assim como o ExpressLRS Web Flasher faz.
5. Toque em **Flashear** e aguarde a confirmação antes de desligar.

---

## Verificações de segurança

O aplicativo verifica suas escolhas antes de flashear e para se algo parecer errado.

:::danger[Chip incompatível]
O firmware para um chip nunca pode rodar em outro (por exemplo, firmware ESP32 em um receptor ESP8285). O aplicativo bloqueia o flasheamento e informa a qual chip cada um pertence. Escolha um alvo para o chip do seu dispositivo.
:::

:::caution[Incompatibilidade de alvo (Target mismatch)]
Se o alvo selecionado não corresponder ao produto que o dispositivo relata, você verá **Incompatibilidade de Alvo**. Verifique sua seleção primeiro. Se você tiver certeza de que está correta (por exemplo, recuperando de um flasheamento incorreto ou migrando para uma definição de alvo mais recente), toque em **Forçar Flasheamento**.
:::

:::danger[Firmware de Backpack ou receptor no dispositivo errado]
O firmware de Backpack deixaria um receptor ou transmissor inutilizável, e o firmware de receptor ou transmissor faria o mesmo com um Backpack. O aplicativo reconhece qual tipo de dispositivo está conectado, e qual tipo de Backpack, e bloqueia firmwares destinados a qualquer outra coisa. Conecte-se ao hotspot do dispositivo correto ou altere a configuração **RX/TX | Backpack**.
:::

:::note[Backpack com firmware de fábrica]
Muitos Backpacks ainda com o firmware de fábrica relatam um nome de alvo próprio (o de um RadioMaster Pocket relata `DUPLETX_TX_BACKPACK`). Quando o aplicativo não reconhece o nome, ele explica isso em vez de alertar sobre uma incompatibilidade, e pede que você confirme seu hardware antes de flashear.
:::

:::note[Sem frase de vinculação]
Flashear sem uma frase de vinculação funciona, mas o dispositivo só se vinculará usando a frase padrão (vazia). O aplicativo pergunta antes de continuar.
:::

:::caution[Flasheamento não confirmado]
Se o dispositivo se desconectar antes de confirmar o flasheamento (perdeu energia, reiniciou ou o link Wi-Fi caiu), o aplicativo não consegue saber se a atualização terminou. Ele exibe um aviso amarelo em vez de relatar sucesso. Reconecte e verifique a versão do firmware no Painel; se ela não mudou, faça o flasheamento novamente.
:::

---

## Perfis de flasheamento

Um perfil de flasheamento salva uma frase de vinculação, rede Wi-Fi residencial e senha, domínios regulatórios padrão e intervalo de ativação automática de Wi-Fi sob um nome. Use um por frota ou configuração de rádio, e alterne entre eles com um toque.

Gerencie os perfis em **Configurações → Perfis e Rede**:

- **Adicionar:** toque em **+**, digite um nome e toque em **Adicionar**.
- **Alternar:** escolha um perfil na lista **Perfil de Flasheamento**. Ele também está disponível na tela de flasheamento.
- **Editar:** altere qualquer campo; o perfil ativo é salvo automaticamente.
- **Excluir:** selecione o perfil e toque no ícone de exclusão. Você sempre mantém pelo menos um perfil.

Frases de vinculação e senhas de Wi-Fi são armazenadas no armazenamento seguro criptografado do seu celular.

---

## Configuração do dispositivo

No Painel, toque em **Config. do Dispositivo** para abrir a página de configurações do próprio ExpressLRS do dispositivo conectado dentro do aplicativo. Use-a para alterar configurações de Wi-Fi e vinculação, correspondência de modelo (model match), protocolo serial, mapeamento de saída PWM e outras opções do dispositivo. O aplicativo mantém a página restrita ao seu dispositivo.

---

## Configurações

| Seção | O que há nela |
| :--- | :--- |
| Perfis e Rede | Perfis de flasheamento, frase de vinculação, rede Wi-Fi residencial e senha, domínios regulatórios padrão de 2,4 GHz e sub-GHz |
| Aplicativo e Armazenamento | Máx. de versões em cache (contadas separadamente para firmware de RX/TX e Backpack), Gerenciador de Firmware, limpar o cache de firmware, idioma do aplicativo, análises de uso anônimas (ativadas por padrão; desative com **Compartilhar Análises**) |
| Avançado e Depuração | Modo Expert e suas ferramentas (abaixo) |
| Sobre e Jurídico | Versão do aplicativo, aviso legal e licença, apoiar o desenvolvimento e **Verificar Atualizações** no APK de download direto |

Altere o idioma do aplicativo nas Configurações ou no botão de idioma na barra superior. O ELRS Mobile está disponível em 18 idiomas.

---

## Modo Expert

Ative **Configurações → Avançado e Depuração → Modo Expert** para desbloquear:

- **Alvos STM32.** Hardwares mais antigos baseados em STM32 não podem ser flasheados via Wi-Fi, e apenas o ExpressLRS 3.3.x dá suporte a isso. O aplicativo compila o firmware com suas configurações para que você possa flasheá-lo a partir de um PC com um STLink ou passagem (passthrough) do Betaflight.
- **Baixar Binário.** Salve o arquivo de firmware compilado em vez de flasheá-lo, para flasheamento manual ou auditoria.
- **Exportar Script Lua do ELRS.** Salve `elrs.lua` para rádios EdgeTX e OpenTX.
- **Enviar Relatório de Depuração.** Envie informações do dispositivo e logs do aplicativo para ajudar a corrigir um bug. Frases de vinculação e senhas de Wi-Fi nunca são incluídas.

---

## Solução de problemas

**O Painel não consegue encontrar meu dispositivo.** Certifique-se de que seu celular ainda está conectado à rede Wi-Fi do dispositivo; alguns celulares abandonam redes que não têm internet. No Android, o ELRS Mobile mantém seu tráfego nessa rede Wi-Fi mesmo sem internet. Toque em **Tentar novamente** ou digite o endereço IP do ícone de engrenagem (`10.0.0.1` no hotspot do próprio dispositivo).

**Meu Backpack não é encontrado.** Verifique se o seu celular se conectou à rede do próprio Backpack (por exemplo, **ExpressLRS TX Backpack**, não **ExpressLRS TX**), e se o Wi-Fi do Backpack ainda está ligado. Se ele expirou por tempo limite (timeout), inicie o Wi-Fi novamente conforme descrito em [Flasheando um Backpack](#flasheando-um-backpack).

**Não consigo baixar o firmware.** Desconecte-se do hotspot do dispositivo e use uma rede com internet.

**Meu dispositivo não responde após um flasheamento com falha.** Mantenha o botão BOOT pressionado enquanto o conecta via USB para entrar no modo bootloader, depois refaça o flasheamento com o [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Dispositivos compatíveis com Wi-Fi também podem ser recuperados mantendo o BOOT pressionado por 60 segundos para iniciar o hotspot Wi-Fi. A tela de **Ajuda e Suporte** dentro do aplicativo possui esses passos, um FAQ e links para o Discord do ExpressLRS.

**Meus perfis desapareceram após a atualização.** Atualizar diretamente da v1.0.43 ou anterior para a v1.0.45 ou mais recente não consegue transportar perfis salvos, frases de vinculação e configurações de Wi-Fi através de uma atualização de armazenamento. O aplicativo avisa você uma vez; reinsira-os nas Configurações.

---

Desenvolvedores podem verificar o firmware que o ELRS Mobile compila com as [Ferramentas de Validação de Firmware](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->