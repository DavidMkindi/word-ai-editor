# AI Word Editor - Offline Edition

Microsoft Word task pane add-in that proofreads, rewrites, and summarizes text with AI.
Installs offline: no npm, no Node install, no internet needed during setup.
Tiny download (~50 KB) using Windows' built-in .NET Framework.

## Quick start (Windows)

1. Download this repo (Code > Download ZIP) or clone it.
2. Extract the repo folder, then double-click `install-offline.bat`
   (or run it from cmd):

```bat
install-offline.bat
```

The installer copies the app to `%LOCALAPPDATA%\AIWordEditor`, trusts the bundled
local HTTPS certificate, registers the add-in in Word, starts the local server,
creates Desktop/Start Menu shortcuts, and opens Word.

## Manual install

```bat
tar -xf word-ai-editor-offline.zip
cd word-ai-editor-offline
powershell -ExecutionPolicy Bypass -File .\install-offline.ps1
```

Pass your API key non-interactively with `-ApiKey "sk-..."`, or paste it at the
hidden prompt.

## Contents

- `word-ai-editor-offline.zip` - complete offline bundle (~50 KB): `server.exe`
  (.NET HTTPS server + AI proxy), bundled 10-year certificates, add-in files,
  Word registration + sideload document
- `install-offline.bat` - extracts the bundle and runs the installer

No API keys or secrets are stored in this repository.

## Notes

- Install needs no internet. AI actions call the provider configured in
  `%LOCALAPPDATA%\AIWordEditor\.env` (default OpenAI), so the PC needs network
  access when using the add-in at work.
- Optional local AI via Ollama is documented inside the bundle README.
- Uninstall:
  `powershell -ExecutionPolicy Bypass -File "%LOCALAPPDATA%\AIWordEditor\stop-word-addin.ps1" -Unregister -RemoveFiles`
