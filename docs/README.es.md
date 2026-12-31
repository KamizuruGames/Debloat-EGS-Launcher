# Epic Games Launcher Debloat para Windows

<p align="center">
  <a href="../README.md">English</a> ·
  <a href="README.pt-BR.md">Português (Brasil)</a> ·
  <b>Español</b> ·
  <a href="README.ru.md">Русский</a> ·
  <a href="README.zh-Hans.md">简体中文</a>
</p>

Este archivo por lotes (`.bat`) inicia Epic Games Launcher con un conjunto experimental de flags de WebView2 orientado a reducir el uso de memoria RAM y de memoria de GPU (VRAM). El script aplica las flags únicamente en el entorno del proceso del lanzador y deja intactas la instalación, los juegos y la configuración de Windows.

[![KamizuruGames en GitHub](https://img.shields.io/badge/GitHub-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/kamizurugames)
[![KamizuruGames en YouTube](https://img.shields.io/badge/YouTube-B91C1C?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/KamizuruGames)
[![KamizuruGames en X](https://img.shields.io/badge/X-0F1419?style=for-the-badge&logo=x&logoColor=white)](https://x.com/kamizuru_)
[![KamizuruGames en Facebook](https://img.shields.io/badge/Facebook-1555BD?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/KamizuruGames)

## Tabla de contenido

- [Antes y después](#antes-y-después)
- [Configura la ruta del lanzador](#1-configura-la-ruta-del-lanzador)
- [Inicia el lanzador mediante el script](#2-inicia-el-lanzador-mediante-el-script)
- [Apunta el acceso directo del escritorio al script](#3-apunta-el-acceso-directo-del-escritorio-al-script)
- [Compatibilidad y reversión](#compatibilidad-y-reversión)
- [Créditos](#créditos)
- [Licencia](#licencia)

## Antes y después

Esta captura de pantalla muestra Epic Games Launcher y sus procesos de WebView2 en mi PC. **Native** muestra el inicio predeterminado y **Debloat** muestra el inicio mediante el script por lotes. Gracias al script, fue posible reducir el uso de VRAM a 0 y disminuir significativamente el consumo de RAM.

![Procesos de Epic Games Launcher y WebView2 con el inicio predeterminado arriba y el inicio con el script abajo](../assets/before-after.png)

## 1. Configura la ruta del lanzador

1. Guarda [debloat_epic_games_script.bat](../debloat_epic_games_script.bat) en una ubicación donde planees conservarlo, como `C:\Tools\EpicGamesLauncher`.
2. Presiona `Win + R` o usa la barra de direcciones del Explorador de archivos y copia y pega el siguiente comando para abrir la carpeta de Epic Games Launcher: `%LOCALAPPDATA%\Epic Games\Launcher`
3. Si esta carpeta contiene `EpicGamesLauncher.exe`, significa que el script está listo para usarse; solo tienes que ejecutarlo. Si deseas integrar el script en el acceso directo de Epic Games, consulta [Apunta el acceso directo del escritorio al script](#3-apunta-el-acceso-directo-del-escritorio-al-script).
4. Si tu lanzador está instalado en otra ubicación, tendrás que encontrarlo. Puedes localizarlo fácilmente con el acceso directo existente de Epic Games en el escritorio: haz clic derecho sobre él y selecciona **Abrir la ubicación del archivo**. Una vez localizado, copia esta dirección para editar el script en el Bloc de notas.
5. Para editar el script con la nueva dirección, abre [debloat_epic_games_script.bat](../debloat_epic_games_script.bat) en el Bloc de notas y localiza el siguiente comando:

   ```bat
   set "EPIC_LAUNCHER_PATH=%LOCALAPPDATA%\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

6. Reemplázalo por la nueva dirección. Ejemplo de cómo debería quedar:

   ```bat
   set "EPIC_LAUNCHER_PATH=D:\Apps\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

## 2. Inicia el lanzador mediante el script

1. Con todo correctamente configurado en el paso anterior, asegúrate de que Epic Games Launcher esté cerrado antes de usar el script para poder observar las diferencias. Haz clic en el logotipo de Epic Games en la esquina superior izquierda y elige **Salir**. Cierra la instancia en ejecución antes de usar el script. [Soporte de Epic Games](https://www.epicgames.com/help/c-32735058/c-36403860/a26599670?lang=en-US)
2. Ahora haz doble clic en `debloat_epic_games_script.bat`. Si el script abre la consola (`cmd`) e informa que no pudo encontrar el lanzador, verifica la ruta en [Configura la ruta del lanzador](#1-configura-la-ruta-del-lanzador).

## 3. Apunta el acceso directo del escritorio al script

1. Duplica tu acceso directo existente en el escritorio para poder seguir iniciando Epic con su configuración predeterminada.
2. Haz clic derecho en la copia y selecciona **Propiedades → Acceso directo**. Configura **Destino** con la ruta completa a tu archivo `.bat` entre comillas. Configura **Iniciar en** con la carpeta que contiene el archivo `.bat`.

   | Campo | Valor de ejemplo |
   | --- | --- |
   | **Destino** | `"C:\Tools\EpicGamesLauncher\debloat_epic_games_script.bat"` |
   | **Iniciar en** | `C:\Tools\EpicGamesLauncher` |

3. Haz clic en **Aplicar** y luego en **Aceptar**. Si deseas el icono de Epic, usa **Cambiar icono…** en la misma pestaña y selecciona `EpicGamesLauncher.exe`.
4. Usa el acceso directo actualizado siempre que quieras iniciar con las flags. Si el lanzador ya se está ejecutando desde el inicio de Windows, ciérralo primero. También puedes desactivar la opción de ejecutar el lanzador al iniciar siguiendo las instrucciones oficiales de Epic Games. [Configuración de inicio de Epic Games](https://www.epicgames.com/help/c-32735058/c-36403860/a17902633?lang=en-US)

## Compatibilidad y reversión

Los resultados dependen de las versiones del lanzador y de WebView2. Algunas flags pueden ser ignoradas o cambiar entre actualizaciones, así que asegúrate de que las nuevas actualizaciones de Epic Games no hayan alterado el acceso directo. El renderizado por software puede aumentar el uso de CPU, y los ajustes de memoria pueden ralentizar la navegación o hacer que las páginas sean inestables. [Flags del navegador Microsoft WebView2](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/webview-features-flags)

Por lo tanto, observa si el script te genera problemas; si es así, vuelve al acceso directo nativo.

Para revertir los cambios, cierra el lanzador y ábrelo de nuevo desde el acceso directo original. Si editaste el acceso directo original, restaura sus valores anteriores de **Destino** e **Iniciar en**. Después podrás eliminar el archivo `.bat` y cualquier acceso directo que hayas creado para él.

## Créditos

Creado por [KamizuruGames](https://github.com/kamizurugames).

## Licencia

Este proyecto está bajo la [Licencia MIT](../LICENSE).