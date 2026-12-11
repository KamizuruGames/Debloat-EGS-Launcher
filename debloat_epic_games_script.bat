@echo off

REM Copyright (c) 2026 KamizuruGames
REM SPDX-License-Identifier: MIT
REM See LICENSE for the full license text.

setlocal EnableExtensions DisableDelayedExpansion

REM Set this to the full path to EpicGamesLauncher.exe for your installation.
set "EPIC_LAUNCHER_PATH=%LOCALAPPDATA%\Epic Games\Launcher\EpicGamesLauncher.exe"

if not exist "%EPIC_LAUNCHER_PATH%" (
    echo Epic Games Launcher was not found at:
    echo "%EPIC_LAUNCHER_PATH%"
    echo Edit EPIC_LAUNCHER_PATH in this script and try again.
    pause
    exit /b 1
)

REM WebView2 inherits these experimental browser flags at launch.
REM --disable-gpu requests software rendering, which can increase CPU usage.
REM --process-per-site and --renderer-process-limit=3 tune renderer allocation.
REM --msWebView2SimulateMemoryPressureWhenInactive simulates memory pressure while inactive.
REM --disable-back-forward-cache disables the cache for back and forward navigation.
REM --disable-background-networking reduces some Chromium background network activity.
REM --disable-breakpad requests disabling Breakpad crash reporting.
REM --aggressive-cache-discard requests more aggressive cache eviction where supported.
REM --js-flags=--max-old-space-size=256 sets a V8 old-generation heap limit in MiB.
set "WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--disable-gpu --process-per-site --renderer-process-limit=3 --msWebView2SimulateMemoryPressureWhenInactive --disable-back-forward-cache --disable-background-networking --disable-breakpad --aggressive-cache-discard --js-flags=--max-old-space-size=256"

REM START takes a window title first. Use the executable's folder as its working directory.
for %%I in ("%EPIC_LAUNCHER_PATH%") do start "" /d "%%~dpI." "%%~fI"
if errorlevel 1 (
    echo Could not start Epic Games Launcher.
    pause
    exit /b 1
)

endlocal
exit /b 0
