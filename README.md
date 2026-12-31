# Epic Games Launcher Debloat for Windows

<p align="center">
  <b>English</b> ·
  <a href="docs/README.pt-BR.md">Português (Brasil)</a> ·
  <a href="docs/README.es.md">Español</a> ·
  <a href="docs/README.ru.md">Русский</a> ·
  <a href="docs/README.zh-Hans.md">简体中文</a>
</p>

This batch file starts the Epic Games Launcher with an experimental set of WebView2 flags aimed at reducing RAM and GPU memory usage. The script sets the flags in the launcher's process environment and leaves the installation, games, and Windows settings untouched.

[![KamizuruGames on GitHub](https://img.shields.io/badge/GitHub-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/kamizurugames)
[![KamizuruGames on YouTube](https://img.shields.io/badge/YouTube-B91C1C?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/KamizuruGames)
[![KamizuruGames on X](https://img.shields.io/badge/X-0F1419?style=for-the-badge&logo=x&logoColor=white)](https://x.com/kamizuru_)
[![KamizuruGames on Facebook](https://img.shields.io/badge/Facebook-1555BD?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/KamizuruGames)

## Table of contents

- [Before and after](#before-and-after)
- [Set the launcher path](#1-set-the-launcher-path)
- [Start the launcher through the script](#2-start-the-launcher-through-the-script)
- [Point the desktop shortcut at the script](#3-point-the-desktop-shortcut-at-the-script)
- [Compatibility and reverting](#compatibility-and-reverting)
- [Credits](#credits)
- [License](#license)

## Before and after

This screenshot shows the Epic Games Launcher and its WebView2 processes on my PC. **Native** shows the default launch, and **Debloat** shows the launch through the batch script. Thanks to the script, it was possible to reduce VRAM usage to 0 and significantly decrease RAM usage.

![Epic Games Launcher and WebView2 processes with the default launch on top and the batch script launch below](assets/before-after.png)

## 1. Set the launcher path

1. Save [debloat_epic_games_script.bat](debloat_epic_games_script.bat) somewhere you plan to keep it, such as `C:\Tools\EpicGamesLauncher`.
2. Type Win+R or use File Explorer address bar, them, copy and paste the following command to open Epic Games Launcher directory. `%LOCALAPPDATA%\Epic Games\Launcher`
3. If this folder contains `EpicGamesLauncher.exe`, it means the script is ready for use, simply run the script. If you would like to integrate the script into the Epic Games shortcut, please refer to [Point the desktop shortcut at the script](#3-point-the-desktop-shortcut-at-the-script)
4. If your launcher is installed in a different location, you will need to find it. You can easily locate it by using the existing Epic Games shortcut on your desktop: simply right-click on the file and select the "Open file location" option. Now that you have located your file, copy this address to edit the script in Notepad
5. To edit the script with the new address, open it in Notepad [debloat_epic_games_script.bat](debloat_epic_games_script.bat), and locate the command below.

   ```bat
   set "EPIC_LAUNCHER_PATH=%LOCALAPPDATA%\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

6. Now replace it with the new address, example of how it should look.

   ```bat
   set "EPIC_LAUNCHER_PATH=D:\Apps\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

## 2. Start the launcher through the script

1. With everything properly configured from the previous step, ensure that your Epic Games launcher is closed before you begin using the script, so that you can observe any differences. Click the Epic Games logo in the top-left corner and choose **Exit**. Close the running instance before using the script. [Epic Games support](https://www.epicgames.com/help/c-32735058/c-36403860/a26599670?lang=en-US)
2. Now, Double-click `debloat_epic_games_script.bat`. If the script open cmd and reports that it couldn't find the launcher, check the path under [Set the launcher path](#1-set-the-launcher-path).

## 3. Point the desktop shortcut at the script

1. Duplicate your existing desktop shortcut so you can still launch Epic with its default settings.
2. Right-click the copy and select **Properties → Shortcut**. Set **Target** to the full path to your `.bat` file in quotes. Set **Start in** to the folder that contains the `.bat` file.

   | Field | Example value |
   | --- | --- |
   | **Target** | `"C:\Tools\EpicGamesLauncher\debloat_epic_games_script.bat"` |
   | **Start in** | `C:\Tools\EpicGamesLauncher` |

3. Click **Apply**, then **OK**. If you want the Epic icon, use **Change Icon…** on the same tab and browse to `EpicGamesLauncher.exe`.
4. Use the updated shortcut whenever you want to launch with the flags. If the launcher is already running from Windows startup, exit it first. You can also turn off **Run launcher on startup** Following Epic Games' own instructions. [Epic Games startup settings](https://www.epicgames.com/help/c-32735058/c-36403860/a17902633?lang=en-US)

## Compatibility and reverting

Results depend on the launcher and WebView2 versions. Some flags may be ignored or change across updates. So make sure that new updates from Epic Games have not changed the shortcut changes. Software rendering can increase CPU usage, and the memory settings can slow navigation or make pages unstable. [Microsoft WebView2 browser flags](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/webview-features-flags)

Therefore, observe if the script will cause problems for you, if you have problems, revert to the native shortcut.

To revert, exit the launcher and reopen it from the original shortcut. If you edited the original shortcut, restore its previous **Target** and **Start in** values. You can then delete the batch file and any shortcut you made for it.

## Credits

Created by [KamizuruGames](https://github.com/kamizurugames).

## License

This project is licensed under the [MIT License](LICENSE).
