# Epic Games Launcher Debloat para Windows

<p align="center">
  <a href="../README.md">English</a> ·
  <b>Português (Brasil)</b> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.ru.md">Русский</a> ·
  <a href="README.zh-Hans.md">简体中文</a>
</p>

Este arquivo em lote (`.bat`) inicia o Epic Games Launcher com um conjunto experimental de flags do WebView2 voltado para reduzir o uso de memória RAM e de memória da GPU (VRAM). O script define as flags apenas no ambiente do processo do launcher, deixando a instalação, os jogos e as configurações do Windows intactos.

[![KamizuruGames no GitHub](https://img.shields.io/badge/GitHub-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/kamizurugames)
[![KamizuruGames no YouTube](https://img.shields.io/badge/YouTube-B91C1C?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/KamizuruGames)
[![KamizuruGames no X](https://img.shields.io/badge/X-0F1419?style=for-the-badge&logo=x&logoColor=white)](https://x.com/kamizuru_)
[![KamizuruGames no Facebook](https://img.shields.io/badge/Facebook-1555BD?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/KamizuruGames)

## Índice

- [Antes e depois](#antes-e-depois)
- [Defina o caminho do launcher](#1-defina-o-caminho-do-launcher)
- [Inicie o launcher pelo script](#2-inicie-o-launcher-pelo-script)
- [Aponte o atalho da área de trabalho para o script](#3-aponte-o-atalho-da-área-de-trabalho-para-o-script)
- [Compatibilidade e como reverter](#compatibilidade-e-como-reverter)
- [Créditos](#créditos)
- [Licença](#licença)

## Antes e depois

Esta captura de tela mostra o Epic Games Launcher e seus processos do WebView2 no meu PC. **Native** mostra a inicialização padrão, e **Debloat** mostra a inicialização por meio do script em lote. Graças ao script, foi possível reduzir o uso de VRAM para 0 e diminuir significativamente o consumo de RAM.

![Processos do Epic Games Launcher e do WebView2 com a inicialização padrão na parte superior e via script na parte inferior](../assets/before-after.png)

## 1. Defina o caminho do launcher

1. Salve o arquivo [debloat_epic_games_script.bat](../debloat_epic_games_script.bat) em uma pasta onde você pretenda mantê-lo, como `C:\Tools\EpicGamesLauncher`.
2. Pressione `Win + R` ou use a barra de endereço do Explorador de Arquivos e copie e cole o comando abaixo para abrir a pasta do Epic Games Launcher: `%LOCALAPPDATA%\Epic Games\Launcher`
3. Se essa pasta contiver o arquivo `EpicGamesLauncher.exe`, o script já está pronto para uso — basta executá-lo. Se quiser integrar o script ao atalho do Epic Games, consulte a seção [Aponte o atalho da área de trabalho para o script](#3-aponte-o-atalho-da-área-de-trabalho-para-o-script).
4. Se o launcher estiver instalado em outro local, será necessário encontrá-lo. Você pode fazer isso facilmente pelo atalho existente do Epic Games na área de trabalho: clique com o botão direito nele e selecione **Abrir local do arquivo**. Depois de localizar o arquivo, copie esse endereço para editar o script no Bloco de Notas.
5. Para editar o script com o novo endereço, abra [debloat_epic_games_script.bat](../debloat_epic_games_script.bat) no Bloco de Notas e localize o comando abaixo:

   ```bat
   set "EPIC_LAUNCHER_PATH=%LOCALAPPDATA%\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

6. Agora substitua-o pelo novo endereço. Exemplo de como deve ficar:

   ```bat
   set "EPIC_LAUNCHER_PATH=D:\Apps\Epic Games\Launcher\EpicGamesLauncher.exe"
   ```

## 2. Inicie o launcher pelo script

1. Com tudo configurado na etapa anterior, certifique-se de que o Epic Games Launcher esteja fechado antes de iniciar o script, para que você consiga notar as diferenças. Clique no logo da Epic Games no canto superior esquerdo e selecione **Sair**. Feche a instância em execução antes de usar o script. [Suporte da Epic Games](https://www.epicgames.com/help/c-32735058/c-36403860/a26599670?lang=en-US)
2. Agora clique duas vezes em `debloat_epic_games_script.bat`. Se o script abrir o Prompt de Comando (`cmd`) informando que não encontrou o launcher, verifique o caminho em [Defina o caminho do launcher](#1-defina-o-caminho-do-launcher).

## 3. Aponte o atalho da área de trabalho para o script

1. Duplique o atalho existente na área de trabalho para continuar podendo abrir a Epic com as configurações padrão.
2. Clique com o botão direito na cópia e selecione **Propriedades → Atalho**. Em **Destino**, informe o caminho completo do arquivo `.bat` entre aspas. Em **Iniciar em**, informe a pasta que contém o arquivo `.bat`.

   | Campo | Valor de exemplo |
   | --- | --- |
   | **Destino** | `"C:\Tools\EpicGamesLauncher\debloat_epic_games_script.bat"` |
   | **Iniciar em** | `C:\Tools\EpicGamesLauncher` |

3. Clique em **Aplicar** e depois em **OK**. Se quiser manter o ícone da Epic, clique em **Alterar ícone…** na mesma aba e selecione `EpicGamesLauncher.exe`.
4. Use o atalho atualizado sempre que quiser iniciar o launcher com as flags. Se o launcher já estiver aberto por causa da inicialização do Windows, feche-o primeiro. Você também pode desativar a opção de iniciar automaticamente seguindo as instruções oficiais da Epic Games. [Configurações de inicialização da Epic Games](https://www.epicgames.com/help/c-32735058/c-36403860/a17902633?lang=en-US)

## Compatibilidade e como reverter

Os resultados dependem das versões do launcher e do WebView2. Algumas flags podem ser ignoradas ou mudar após atualizações, então verifique se novas atualizações da Epic Games não desfizeram as alterações do atalho. A renderização por software pode aumentar o uso de CPU, e as opções de memória podem deixar a navegação mais lenta ou tornar algumas páginas instáveis. [Flags do navegador Microsoft WebView2](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/webview-features-flags)

Por isso, observe se o script causa algum problema para você; se acontecer, volte a usar o atalho nativo.

Para reverter, feche o launcher e abra-o novamente pelo atalho original. Se você editou o atalho original, restaure os valores anteriores de **Destino** e **Iniciar em**. Depois disso, você pode excluir o arquivo `.bat` e qualquer atalho criado para ele.

## Créditos

Criado por [KamizuruGames](https://github.com/kamizurugames).

## Licença

Este projeto está licenciado sob a [Licença MIT](../LICENSE).