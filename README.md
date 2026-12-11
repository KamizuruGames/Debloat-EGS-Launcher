# Epic Games Launcher Debloat for Windows

This batch file starts the Epic Games Launcher Preview with an experimental set of Microsoft Edge WebView2 flags aimed at reducing RAM and GPU memory usage. The script sets the flags in the launcher's process environment and leaves the installation, games, and Windows settings untouched.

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

This screenshot shows the Epic Games Launcher and its WebView2 processes on my PC. **Native** shows the default launch, and **Debloat** shows the launch through the batch script.

![Epic Games Launcher and WebView2 processes with the default launch on top and the batch script launch below](assets/before-after.png)

## 1. Set the launcher path

1. Save [debloat_epic_games_script.bat](debloat_epic_games_script.bat) somewhere you plan to keep it, such as `C:\Tools\EpicGamesLauncher`.
2. In File Explorer, paste `%LOCALAPPDATA%\Epic Games\Launcher` into the address bar. If that folder contains `EpicGamesLauncher.exe`, the script is ready to use. `%LOCALAPPDATA%` resolves to the current Windows user's local app data folder.
3. If your launcher is installed elsewhere, locate `EpicGamesLauncher.exe`. You can check **Properties → Shortcut → Target** on your existing Epic desktop shortcut for the path. Open the `.bat` file in Notepad, replace the path on the `EPIC_LAUNCHER_PATH` line, and save it. Keep the quotes and include the `.exe` filename. Here is a sample path.

   ```bat
   set "EPIC_LAUNCHER_PATH=D:\Apps\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

## 2. Start the launcher through the script

1. If Epic Games Launcher Preview is open, click the Epic Games logo in the top-left corner and choose **Exit**. Close the running instance before applying the flags. [Epic Games support](https://www.epicgames.com/help/c-32735058/c-36403860/a26599670?lang=en-US)
2. Double-click `debloat_epic_games_script.bat`. If the script reports that it couldn't find the launcher, check the path under **Set the launcher path**.

## 3. Point the desktop shortcut at the script

1. Duplicate your existing desktop shortcut so you can still launch Epic with its default settings.
2. Right-click the copy and select **Properties → Shortcut**. Set **Target** to the full path to your `.bat` file in quotes. Set **Start in** to the folder that contains the `.bat` file.

   | Field | Example value |
   | --- | --- |
   | **Target** | `"C:\Tools\EpicGamesLauncher\debloat_epic_games_script.bat"` |
   | **Start in** | `C:\Tools\EpicGamesLauncher` |

3. Click **Apply**, then **OK**. If you want the Epic icon, use **Change Icon…** on the same tab and browse to `EpicGamesLauncher.exe`.
4. Use the updated shortcut whenever you want to launch with the flags. If the launcher is already running from Windows startup, exit it first. You can also turn off **Run launcher on startup** in the launcher's **Settings → General**. [Epic Games startup settings](https://www.epicgames.com/help/c-32735058/c-36403860/a17902633?lang=en-US)

## Compatibility and reverting

Results depend on the launcher and WebView2 versions. Some flags may be ignored or change across updates. Software rendering can increase CPU usage, and the memory settings can slow navigation or make pages unstable. [Microsoft WebView2 browser flags](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/webview-features-flags)

To revert, exit the launcher and reopen it from the original shortcut. If you edited the original shortcut, restore its previous **Target** and **Start in** values. You can then delete the batch file and any shortcut you made for it.

## Credits

Created by [KamizuruGames](https://github.com/kamizurugames).

## License

This project is licensed under the [MIT License](LICENSE).
