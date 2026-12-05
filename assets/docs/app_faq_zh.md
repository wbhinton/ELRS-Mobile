# 演练

## 阶段 1：缓存固件
1. **连接互联网：** 确保您的手机已连接到互联网（例如家庭 Wi-Fi 或移动网络）。
2. **打开固件管理器：** 在应用中导航至“固件管理器 (Firmware Manager)”。
3. **下载发行版：** 点击您所需的 ExpressLRS 发行版旁边的下载图标。这会将所需的固件目标和硬件定义安全地缓存到您的手机上，以便完全离线使用。
4. **Backpack 固件：** 要刷写 Backpack，请打开固件管理器中的 **Backpack** 选项卡，并以相同的方式下载 Backpack 发行版。

## 阶段 2：连接到您的设备
1. **设备通电：** 给您的 ExpressLRS 接收机 (RX) 或发射机 (TX) 通电。
2. **等待热点：** 等待设备进入 Wi-Fi 热点模式（由快速闪烁的 LED 指示）。
3. **连接热点：** 使用密码 `expresslrs` 将手机的 Wi-Fi 连接到 `ExpressLRS RX` 或 `ExpressLRS TX` 网络。
* **注意：** ELRS Mobile 原生处理强制路由，确保您的手机不会静默切回 5G/LTE。

## 阶段 3：刷写固件
1. **导航至刷写设备：** 从主仪表盘 (Dashboard) 中选择**刷写设备 (Flash Device)**。
2. **选择目标：** 使用级联下拉菜单选择厂商和具体的硬件目标。
3. **选择版本：** 从您的离线仓库中选择一个可用的固件版本。
4. **配置与配置文件：** 选择或创建一个**刷写配置文件 (Flashing Profile)**（例如“我的穿越机 (My Quads)”、“比赛规格 (Race Spec)”）以加载您的自定义凭据。应用程序会将 Wi-Fi SSID、Wi-Fi 密码、绑定短语 (Binding Phrase)、监管域 (Regulatory Domain) 以及自动开启间隔保存在这些命名配置文件中，这样您在不同设置之间切换时就不需要重新输入它们。
5. **构建并刷写：** 点击 **FLASH**。系统会使用您的本地凭据为二进制文件打补丁并将其上传。
* **至关重要：** 拔掉电源之前，务必等待成功提示以及设备 LED 恢复闪烁！

## 刷写 Backpack
1. **下载 Backpack 固件：** 在联网状态下，从固件管理器的 **Backpack** 选项卡下载 Backpack 发行版（1.5.0 或更新版本）。
2. **启动 Backpack 的 Wi-Fi：** 每种 Backpack 类型的热点启动方式各不相同。在刷写屏幕上，切换到 **Backpack**，选择您的 **Backpack 类型 (Backpack Type)**，然后点击**如何连接到我的 Backpack？(How do I connect to my Backpack?)** 查看步骤。
3. **加入 Backpack 的热点：** 使用密码 `expresslrs` 将您的手机连接到 Backpack 自己的网络（例如 `ExpressLRS TX Backpack`）。应用会找到 Backpack 并将刷写屏幕切换到 Backpack 模式。
4. **选择目标和版本：** 选择您的 Backpack 的厂商和产品，以及下载的 Backpack 版本。
5. **刷写：** 点击 **FLASH**。来自活动配置文件的绑定短语、Wi-Fi 网络及密码以及 Wi-Fi 自动开启间隔会内置到 Backpack 固件中，正如 ExpressLRS Web Flasher 所做的那样。

---

# 常见问题 (FAQ)

## 刷写固件需要互联网连接或蜂窝网络吗？
不需要。ELRS Mobile 具备**100% 离线刷写**功能。只要您之前在连接家庭 Wi-Fi 时通过固件管理器下载过固件版本，应用就可以在完全离线的情况下动态组装并刷写固件。

## 我可以使用 ELRS Mobile 刷写我的 ExpressLRS Backpack 吗？
可以。ELRS Mobile 支持通过 Wi-Fi 刷写所有四种 Backpack 类型：**TX Backpacks**（内置于许多遥控器和 TX 模块中）、**VRx Backpacks**（眼镜和图传接收机，例如 HDZero Goggles）、**Timer Backpacks**（RotorHazard 比赛计时器）和 **AAT Backpacks**（天线追踪器）。支持 1.5.0 及更高版本的 Backpack 发行版，并且像接收机固件一样，它们可以在家里下载并在场地离线刷写。

## 如何将我的 Backpack 置于 Wi-Fi 模式？
每个 Backpack 都会加入其自己的热点，密码为 `expresslrs`：
* **TX Backpack：** 在遥控器的 ExpressLRS Lua 脚本中，打开 **WiFi Connectivity** 并选择 **Enable Backpack WiFi**。加入 `ExpressLRS TX Backpack`。
* **VRx Backpack：** 在眼镜或图传接收机开机并与您的 TX 绑定后，在 Lua 脚本中打开 **WiFi Connectivity** 并选择 **Enable VRx WiFi**。加入 `ExpressLRS VRx Backpack`。
* **Timer Backpack：** 在 RotorHazard 中，打开 ExpressLRS Backpack 插件设置并选择 **Start Backpack WiFi**。加入 `ExpressLRS Timer Backpack`。
* **AAT Backpack：** 按一下 AAT Backpack 上的按钮，直到其屏幕显示“Wifi mode”。加入 `ExpressLRS AAT Backpack`。

**注意：** 对于 TX Backpack，请勿加入 `ExpressLRS TX`。该网络属于发射机本身，它无法更新 Backpack。

## 应用提示我的设备不是 Backpack（或者不是接收机/发射机）。
Backpack 是一个带有自身固件的独立 Wi-Fi 芯片。Backpack 固件会让接收机或发射机无法使用，反之亦然，因此应用拒绝向错误的设备发送任何一方。它还会检查固件是否适用于所连接的 Backpack 类型。请确保您的手机已加入正确的 mesma 热点，并且 **RX/TX | Backpack** 开关和 Backpack 类型与您正在刷写的设备相匹配。

## 我的 Backpack 报告了一个应用无法识别的目标名称。
许多仍在出厂固件上的 Backpack 会报告它们自己的目标名称，因此这在第一次刷写时很常见。应用会要求您进行确认，而不是阻止刷写。请检查您所选的厂商和产品是否为您的实际硬件，然后继续。

## 什么是刷写配置文件，如何使用它们？
刷写配置文件允许您保存并在多个刷写配置之间切换（例如“我的Quads”、“库存/恢复出厂设置”、“比赛规格”）。每个配置文件都安全地存储其自己的绑定短语、Wi-Fi SSID、Wi-Fi 密码、监管域和 Wi-Fi 自动开启间隔。

使用方法：
1. 点击**配置选项 (Configuration Options)** 卡片中“刷写配置文件”下拉菜单旁边的 **+**（添加）图标。
2. 命名您的新配置文件并自定义设置。修改会立即自动保存。
3. 从下拉菜单中选择任何配置文件以自动切换所有参数。
4. 要删除配置文件，请选中它并点击垃圾桶/删除图标（必须至少有两个配置文件才能删除一个）。

## 刷写我的 ESP8285 接收机时出现“空间不足 (Not enough space)”错误。
ESP8285 芯片（例如许多 AIO 飞控板上的芯片）总共只有 1MB 的物理存储空间。通过 Wi-Fi 直接更新到大版本（例如从 3.x 到 4.x）可能会耗尽双分区空间，因为传入的文件太大，无法与当前运行的固件一起解包。

**如何修复：** 首先，将您的接收机刷写到中间版本（例如 **3.6.3**）。一旦它运行精简的 3.6.3 固件，您将有足够的分区空间成功刷写到您所需的 4.0 目标。或者，在设置中启用**专家模式 (Expert Mode)**，在本地保存构建好的二进制文件，并通过有线 Betaflight Passthrough 连接手动刷写它。

## 在哪里可以找到适用于我遥控器的 ExpressLRS Lua 脚本？
ELRS Mobile 内置了通用的、与版本无关的 Lua 脚本！获取方法：
1. 前往**设置 (Settings)** 并开启**专家模式 (Expert Mode)**。
2. 点击 **Export ELRS Lua Script**。
3. 这会将 `elrs.lua` 直接保存到您手机的本地存储中。打开您的遥控器并通过 USB 将其插入手机，确保在遥控器上选择“USB 存储”模式，并使用手机的文件管理器将文件传输到您的 `SCRIPTS/TOOLS` 文件夹中。

**Note:** 在使用新脚本之前，您需要从遥控器的 SD 卡中删除任何旧版本的 elrs.lua 脚本（例如 elrs_v2.lua、elrs_v3.lua 等）。

## 如果刷写失败导致设备无响应怎么办？
如果您的设备在刷写失败后没有响应，您可以轻松恢复它：
1. 通过 USB 插入设备时按住设备上的 BOOT 按钮以进入引导加载程序模式。
2. 使用电脑和 ELRS Web Flasher 通过有线 USB/UART 连接重新刷写设备。
3. 对于支持 Wi-Fi 的设备，您也可以按住 BOOT 

**注意：**“资源”选项卡上有一个视频链接，演示了如何操作。

## 我可以将固件文件保存到手机而不刷写它吗？
可以。通过进入**设置**并启用**Expert Mode**，您可以解锁直接将组装好的固件二进制文件保存到移动设备本地存储的能力，而不是立即通过空中无线 (OTA) 刷写它。

如果您想使用专用的硬件编程器（例如 STLink 或 FTDI 适配器）手动刷写设备，这会特别有用。

## 我遇到了“目标不匹配 (Target Mismatch)”错误。我该怎么办？
当您在应用中选择的硬件目标与当前在设备上运行的固件目标不匹配时，就会发生目标不匹配错误。

为了防止意外损坏，如果检测到不匹配，应用会向您发出警告。但是，如果您确信所选的目标是正确的（例如，如果您正在将设备转换为不同的固件变体或纠正先前错误的刷写），您可以在不匹配对话框中点击 **FORCE FLASH** 以覆盖检查并继续刷写。

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->