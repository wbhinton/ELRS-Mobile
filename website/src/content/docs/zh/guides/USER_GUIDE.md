---
title: "User Guide"
slug: zh/user_guide
sidebar:
  order: 1
---

ELRS Mobile 允许你在手机上通过 Wi-Fi 刷写和配置 ExpressLRS 接收机 (RX) 和发射机 (TX)，在野外无需笔记本电脑，也无需互联网连接。它支持基于 ESP 的硬件（ESP8285、ESP32、ESP32-C3、ESP32-S3）以及 ExpressLRS 3.3.x 和 4.x 固件。它还可以刷写 ExpressLRS Backpacks：TX、VRx、Timer 和 AAT。请参阅[支持的硬件](/supported_hardware)以了解所有兼容设备。

工作流程分为两部分：在有互联网连接时下载固件，然后随时随地进行刷写。

---

## 安装

| 平台 | 获取渠道 |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone 和 iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android（无 Google Play） | [直接下载 APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk)、[GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases) 或 [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

应用商店版本通过 Google Play 和 App Store 进行更新。直接下载的 APK 会每天检查一次新版本并提示下载；你也可以随时通过 **设置 → 关于与法律条款 → 检查更新** 手动检查、跳过某个版本或稍后提醒。安装更新时，你的设置和配置文件将被保留。

想要抢先体验新功能？加入 [Google Play 测试版](https://play.google.com/apps/testing/io.datarx.elrsmobile) 或 [TestFlight 测试版](https://testflight.apple.com/join/jwU1WrpX)。

首次启动时，应用会显示简短的免责声明。刷写固件始终对你的硬件存在一定风险；接受它以继续。

---

## 快速入门：刷写你的第一台设备

### 第一步：下载固件（在家中）

1. 在仪表盘上，打开 **固件管理器**。
2. 点击你想要的 ExpressLRS 版本旁边的下载图标。仅列出 3.3.0 及更新版本：它们是 ELRS Mobile 所构建的统一固件的首批版本。
3. 下载完成后，该版本将显示为**可离线使用**。固件及其所需的硬件定义现在已存储在你的手机上。

请通过家用 Wi-Fi 或移动数据下载固件。当手机连接到接收机或发射机的 Wi-Fi 热点时，你无法下载，因为该网络没有互联网连接。

固件管理器有两个选项卡：用于接收机和发射机固件的 **RX/TX**，以及用于 [Backpack 固件](#刷写-backpack)的 **Backpack**。标题显示了你已存储的版本数量及其上限。此上限分别适用于每个选项卡，因此下载 Backpack 版本绝不会删除接收机固件。你可以在 **Settings → App & Storage → Max Cached Versions** 中更改上限，并删除不再需要的版本。

### 第二步：连接到你的设备

1. 开启接收机或发射机电源，并等待其启动 Wi-Fi 热点。默认情况下，如果设备未连接到其配对设备，则会在开机 60 秒后发生此情况。发射机也可以从你遥控器上的 ExpressLRS Lua 脚本启动 Wi-Fi。
2. 在手机上，加入 **ExpressLRS RX** 或 **ExpressLRS TX** 网络。密码为 `expresslrs`。
3. 打开 ELRS Mobile。仪表盘会自动找到设备并显示其产品名称、固件版本、目标设备和监管域。

如果仪表盘显示**未找到设备**，请点击**重试**。如果你的设备连接在不同的网络上（例如，已加入你的家用 Wi-Fi），请点击设备卡片上的齿轮图标并输入其 IP 地址。

运行 3.1 之前旧版本固件的设备也会被检测到，因此你可以将它们升级到当前版本。

### 第三步：刷写

1. 在仪表盘上，点击**刷写设备**。
2. 检查目标设备。应用会在可能的情况下预先选择与所连接设备匹配的目标；否则，请手动选择设备类型、设备厂商、监管与频率以及设备目标。
3. 选择固件版本。你已下载的版本会标有**(已缓存)**。如果硬件需要比你拥有的更新的版本，应用会提示并提供下载兼容版本的选项。
4. 检查固件选项：刷写配置、绑定短语、Wi-Fi 网络及密码、监管域以及 Wi-Fi 自动开启间隔。
5. 点击**刷写**。

进度条会跟踪每个步骤：定位并解压下载的固件、使用你的设置构建固件、上传固件，以及在设备安装并重启期间显示**正在写入设备 — 请稍候**。当设备确认后，你将看到**刷写成功！设备正在重启**，一旦重新连接，仪表盘将恢复连接。

---

## 刷写 Backpack

ExpressLRS Backpack 是一个独立的 Wi-Fi 芯片，与发射机、图传眼镜、比赛计时器或天线跟踪器配套使用，拥有自己的固件。ELRS Mobile 通过 Backpack 自己的 Wi-Fi 热点、以离线方式刷写所有四种类型，方法与刷写接收机相同：

| Backpack 类型 | 见于 |
| :--- | :--- |
| TX Backpack | 遥控器和 TX 高频头 |
| VRx Backpack | FPV 图传眼镜和视频接收机，例如 HDZero Goggles |
| Timer Backpack | RotorHazard 比赛计时器 |
| AAT Backpack | 天线跟踪器 |

支持 1.5.0 及更高版本的 Backpack 发行版。

### 第一步：下载 Backpack 固件（在家中）

在**固件管理器**中，打开 **Backpack** 选项卡，然后点击你想要的 Backpack 版本旁边的下载图标。

### 第二步：启动 Backpack 的 Wi-Fi

每种 Backpack 类型的热点启动方式各不相同。应用也会显示这些步骤：在刷写界面上，切换到 **Backpack**，选择你的 **Backpack 类型**，然后点击**如何连接到我的 Backpack？**

- **TX Backpack：** 打开已安装 TX 高频头的遥控器。在 ExpressLRS Lua 脚本中，打开 **WiFi Connectivity** 并选择 **Enable Backpack WiFi**。加入 **ExpressLRS TX Backpack**。
- **VRx Backpack：** 打开图传眼镜或视频接收机，以及与其绑定的遥控器。在 Lua 脚本中，打开 **WiFi Connectivity** 并选择 **Enable VRx WiFi**。加入 **ExpressLRS VRx Backpack**。
- **Timer Backpack：** 在计时器通电的情况下，打开 RotorHazard 中的 ExpressLRS Backpack 插件设置，然后选择 **Start Backpack WiFi**。加入 **ExpressLRS Timer Backpack**。
- **AAT Backpack：** 给跟踪器通电，然后按一下 AAT Backpack 上的按钮。其屏幕显示“Wifi mode”。加入 **ExpressLRS AAT Backpack**。

密码为 `expresslrs`。返回 ELRS Mobile：它会自动找到 Backpack，并且仪表盘会显示 Backpack 已连接。

:::caution[TX Backpack：加入 Backpack 的网络]
发射机可以同时启动两个热点。**ExpressLRS TX** 属于发射机本身，无法用于更新 Backpack；请加入 **ExpressLRS TX Backpack**。
:::

### 第三步：刷写

1. 在仪表盘上，点击**刷写设备**。连接 Backpack 后，顶部的 **RX/TX | Backpack** 开关将设置为 **Backpack**。
2. 选择 Backpack 类型、厂商和产品。如果应用能够识别连接的是哪个 Backpack，它会为你自动填写这些信息。
3. 选择已下载的 Backpack 版本。
4. 检查各项选项。你当前激活的刷写配置中的绑定短语、Wi-Fi 网络及密码以及 Wi-Fi 自动开启间隔将被内置到 Backpack 固件中，这与 ExpressLRS Web Flasher 的行为一致。
5. 点击**刷写**，并在断电前等待确认提示。

---

## 安全检查

应用会在刷写前检查你的选择，并在发现异常时中止操作。

:::danger[不兼容的芯片]
一个芯片的固件绝不能在另一个芯片上运行（例如，ESP32 固件不能运行在 ESP8285 接收机上）。应用会阻止刷写，并告诉你每个固件分别对应哪个芯片。请为你的设备芯片选择正确的烧录目标。
:::

:::caution[目标不匹配]
如果所选的目标与设备报告的产品不匹配，你将看到**目标不匹配**。请先检查你的选择。如果你确信它是正确的（例如，从错误的刷写中恢复或迁移到更新的目标定义），请点击**强制刷写**。
:::

:::danger[在错误的设备上刷写 Backpack 或接收机固件]
Backpack 固件会使接收机或发射机无法使用，反之，接收机或发射机固件也会对 Backpack 造成同样的影响。应用能识别连接的是哪种设备以及哪个 Backpack 类型，并会阻止适用于其他任何设备的固件。请加入正确设备的的热点，或切换 **RX/TX | Backpack** 设置。
:::

:::note[出厂固件的 Backpack]
许多仍在使用出厂固件的 Backpack 会报告其自己的目标名称（例如 RadioMaster Pocket 的报告为 `DUPLETX_TX_BACKPACK`）。当应用无法识别该名称时，它会对此进行解释，而不是发出不匹配警告，并要求你在刷写前确认你的硬件。
:::

:::note[无绑定短语]
在没有绑定短语的情况下进行刷写是可行的，但设备将只能使用默认（空）短语进行绑定。应用在继续之前会进行询问。
:::

:::caution[刷写未确认]
如果设备在确认刷写完成之前断开连接（断电、重启或 Wi-Fi 链路中断），应用将无法判断更新是否完成。此时它会显示黄色警告而不是报告成功。请重新连接并在仪表盘上检查固件版本；如果它没有改变，请再次刷写。
:::

---

## 刷写配置

刷写配置将绑定短语、家用 Wi-Fi 网络及密码、默认监管域以及 Wi-Fi 自动开启间隔保存为一个名称。每支机队或遥控器设置使用一个配置，只需轻轻一按即可在它们之间切换。

在 **Settings → Profiles & Network** 中管理配置文件：

- **添加：** 点击 **+**，键入名称，然后点击**添加**。
- **切换：** 从**刷写配置**列表中选择一个配置文件。它也可以在刷写界面上使用。
- **编辑：** 更改任何字段；活动配置文件会自动保存。
- **删除：** 选择配置文件并点击删除图标。你始终必须保留至少一个配置文件。

绑定短语和 Wi-Fi 密码存储在你手机的加密安全存储中。

---

## 设备配置

在仪表盘上，点击**设备配置**以在应用内打开所连接设备自身的 ExpressLRS 设置页面。使用它来更改 Wi-Fi 和绑定设置、模型匹配（model match）、串口协议、PWM 输出映射和其他设备选项。应用会将该页面锁定在你的设备上。

---

## 设置

| 部分 | 内容 |
| :--- | :--- |
| Profiles & Network | 刷写配置、绑定短语、家用 Wi-Fi 网络及密码、默认 2.4 GHz 和 sub-GHz 监管域 |
| App & Storage | 最大缓存版本数（RX/TX 和 Backpack 固件分开计算）、固件管理器、清除固件缓存、应用语言、匿名使用分析（默认开启；可通过**分享分析**关闭） |
| Advanced & Debug | 专家模式及其工具（见下方） |
| About & Legal | 应用版本、法律声明与许可、支持开发，以及直接下载 APK 中的**检查更新** |

可以从设置或顶栏的语言按钮更改应用语言。ELRS Mobile 提供 18 种语言版本。

---

## 专家模式

开启 **Settings → Advanced & Debug → Expert Mode** 以解锁：

- **STM32 目标。** 较旧的基于 STM32 的硬件无法通过 Wi-Fi 刷写，且只有 ExpressLRS 3.3.x 支持它。应用会使用你的设置构建固件，以便你可以通过 PC 配合 STLink 或 Betaflight 透传进行刷写。
- **下载二进制文件。** 保存构建好的固件文件而不是直接刷写，用于手动刷写或审计。
- **导出 ELRS Lua 脚本。** 为 EdgeTX 和 OpenTX 遥控器保存 `elrs.lua`。
- **提交调试报告。** 发送设备信息和应用日志以帮助修复 Bug。绑定短语和 Wi-Fi 密码绝不会被包含在内。

---

## 故障排除

**仪表盘找不到我的设备。** 确保你的手机仍连接到设备的 Wi-Fi 网络；某些手机会自动离开没有互联网连接的网络。在 Android 上，即使没有互联网，ELRS Mobile 也会将其流量保持在该 Wi-Fi 网络上。点击**重试**，或从齿轮图标输入 IP 地址（在设备自己的热点上为 `10.0.0.1`）。

**找不到我的 Backpack。** 检查你的手机是否加入了 Backpack 自己的网络（例如 **ExpressLRS TX Backpack**，而不是 **ExpressLRS TX**），并且 Backpack 的 Wi-Fi 是否仍然开启。如果它已超时，请按照[刷写 Backpack](#刷写-backpack) 中的说明重新启动 Wi-Fi。

**无法下载固件。** 断开与设备热点的连接，并使用带有互联网的网络。

**刷写失败后设备无响应。** 在通过 USB 插入的同时按住 BOOT 按钮以进入引导加载程序（bootloader）模式，然后使用 [ExpressLRS Web Flasher](https://expresslrs.org/flasher) 重新刷写。具备 Wi-Fi 功能的设备也可以通过按住 BOOT 60 秒来启动 Wi-Fi 热点进行恢复。应用内的**帮助与支持**界面包含这些步骤、常见问题解答以及指向 ExpressLRS Discord 的链接。

**更新后我的配置文件消失了。** 直接从 v1.0.43 或更旧版本更新到 v1.0.45 或更新版本时，无法在存储升级过程中保留保存的配置文件、绑定短语和 Wi-Fi 设置。应用会提示你一次；请在设置中重新输入它们。

---

开发者可以使用[固件验证工具](/firmware-validation)来验证 ELRS Mobile 构建的固件。

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->