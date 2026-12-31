# Windows 版 Epic Games Launcher 精简启动脚本

<p align="center">
  <a href="../README.md">English</a> ·
  <a href="README.pt-BR.md">Português (Brasil)</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.ru.md">Русский</a> ·
  <b>简体中文</b>
</p>

此批处理文件（`.bat`）使用一组实验性的 WebView2 参数启动 Epic Games Launcher，旨在降低内存（RAM）和显存（VRAM）占用。脚本仅在启动器的进程环境中设置这些参数，不会修改游戏安装、游戏文件或 Windows 系统设置。

[![KamizuruGames 的 GitHub](https://img.shields.io/badge/GitHub-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/kamizurugames)
[![KamizuruGames 的 YouTube](https://img.shields.io/badge/YouTube-B91C1C?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/KamizuruGames)
[![KamizuruGames 的 X](https://img.shields.io/badge/X-0F1419?style=for-the-badge&logo=x&logoColor=white)](https://x.com/kamizuru_)
[![KamizuruGames 的 Facebook](https://img.shields.io/badge/Facebook-1555BD?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/KamizuruGames)

## 目录

- [前后对比](#前后对比)
- [设置启动器路径](#1-设置启动器路径)
- [通过脚本启动启动器](#2-通过脚本启动启动器)
- [将桌面快捷方式指向脚本](#3-将桌面快捷方式指向脚本)
- [兼容性与恢复](#兼容性与恢复)
- [致谢](#致谢)
- [许可证](#许可证)

## 前后对比

下图展示了在我电脑上运行的 Epic Games Launcher 及其 WebView2 进程。**Native** 为默认启动方式，**Debloat** 为通过批处理脚本启动。借助该脚本，显存（VRAM）占用可降至 0，内存（RAM）占用也显著降低。

![上方为默认启动、下方为脚本启动时的 Epic Games Launcher 与 WebView2 进程对比](../assets/before-after.png)

## 1. 设置启动器路径

1. 将 [debloat_epic_games_script.bat](../debloat_epic_games_script.bat) 保存到你打算长期存放的目录中，例如 `C:\Tools\EpicGamesLauncher`。
2. 按下 `Win + R` 或在文件资源管理器地址栏中复制粘贴以下路径以打开 Epic Games Launcher 目录：`%LOCALAPPDATA%\Epic Games\Launcher`
3. 如果该目录中包含 `EpicGamesLauncher.exe`，则说明脚本已可直接使用，直接运行即可。如果你想将该脚本整合到桌面快捷方式中，请参阅[将桌面快捷方式指向脚本](#3-将桌面快捷方式指向脚本)。
4. 如果你的启动器安装在其他位置，需要先找到它。你可以直接右键点击桌面上的 Epic Games 快捷方式，选择**打开文件所在的位置**。找到文件后，复制该路径以便使用记事本编辑脚本。
5. 使用记事本打开 [debloat_epic_games_script.bat](../debloat_epic_games_script.bat)，找到下面这行命令：

   ```bat
   set "EPIC_LAUNCHER_PATH=%LOCALAPPDATA%\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

6. 将其替换为新的路径，修改后示例如下：

   ```bat
   set "EPIC_LAUNCHER_PATH=D:\Apps\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

## 2. 通过脚本启动启动器

1. 完成上一步配置后，请先确保 Epic Games Launcher 已完全关闭，以便观察对比效果。点击左上角的 Epic Games 图标并选择**退出**。在使用脚本前请先关闭正在运行的实例。[Epic Games 官方支持](https://www.epicgames.com/help/c-32735058/c-36403860/a26599670?lang=en-US)
2. 现在双击运行 `debloat_epic_games_script.bat`。如果脚本打开 `cmd` 并提示找不到启动器，请检查[设置启动器路径](#1-设置启动器路径)中的路径是否正确。

## 3. 将桌面快捷方式指向脚本

1. 复制一份现有的桌面快捷方式，这样你仍然可以使用默认设置启动 Epic。
2. 右键点击副本并选择**属性 → 快捷方式**。将**目标**设置为 `.bat` 文件的完整路径（需加英文双引号），将**起始位置**设置为包含该 `.bat` 文件的文件夹路径。

   | 字段 | 示例值 |
   | --- | --- |
   | **目标** | `"C:\Tools\EpicGamesLauncher\debloat_epic_games_script.bat"` |
   | **起始位置** | `C:\Tools\EpicGamesLauncher` |

3. 点击**应用**，然后点击**确定**。如果你想使用 Epic 图标，可在同一选项卡中点击**更改图标…**并选择 `EpicGamesLauncher.exe`。
4. 以后每次需要带参数启动时，使用更新后的快捷方式即可。如果启动器已随 Windows 开机自启，请先退出它。你也可以按照 Epic Games 的官方说明关闭开机自动运行启动器。[Epic Games 启动设置](https://www.epicgames.com/help/c-32735058/c-36403860/a17902633?lang=en-US)

## 兼容性与恢复

实际效果取决于启动器和 WebView2 的版本。部分参数可能会在更新后失效或发生变化，因此请注意检查 Epic Games 更新后是否影响了快捷方式的修改。软件渲染可能会增加 CPU 占用，而内存相关设置可能会导致页面加载变慢或不稳定。[Microsoft WebView2 浏览器参数](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/webview-features-flags)

因此，请留意脚本是否会导致异常；如果遇到问题，请恢复使用原版快捷方式。

如需恢复，请先退出启动器，再通过原始快捷方式重新打开。如果你直接修改了原始快捷方式，请将其**目标**和**起始位置**还原为之前的路径，随后即可删除批处理文件及为其创建的快捷方式。

## 致谢

由 [KamizuruGames](https://github.com/kamizurugames) 创建。

## 许可证

本项目基于 [MIT 许可证](../LICENSE) 开源。