# Hawk IDE

Modern, lightweight AI desktop code editor built with **Tauri v2**, **Rust**, **React**, and **Monaco Editor**.

- **Download Website (Auto-detects your OS):** https://mahmoud08sakr.github.io/hawk-ide-releases/
- **Latest Installers:** https://github.com/mahmoud08sakr/hawk-ide-releases/releases/latest

---

## Features
- **Open VSX Extensions Marketplace & `.vsix` Support**: Install VS Code color themes, code snippets, and languages directly from Open VSX or any local `.vsix` file, or create custom extensions.
- **AI Inline Tab Autocomplete**: Real-time ghost-text code completions in any file and any language (`Tab` to accept, `Alt+\` to trigger).
- **Pro Multi-Tab Streaming Terminal**: Persistent `cd` directory tracking, Git branch detection, ANSI colors, filesystem/history/AI autocomplete (`Tab` / `Ctrl+Space`), `# natural language` to shell command, and one-click **Fix with AI** on errors.
- **Agentic AI Assistant**: Supports 100% free Local Ollama, Free Cloud Tiers (OpenRouter `:free`, Groq, GitHub Models), Google Gemini, Anthropic Claude, and OpenAI — with drag-and-drop files/folders and direct file edits.

---

## Installation Guide

### Windows (10 / 11)
1. Download **`Hawk.IDE_0.2.0_x64-setup.exe`** (or `.msi`) from the [Download Page](https://mahmoud08sakr.github.io/hawk-ide-releases/).
2. Run the `.exe` installer.
3. If Windows SmartScreen displays *"Windows protected your PC"*, click **More info** → **Run anyway**.
4. Complete the setup wizard and launch **Hawk IDE** from Start Menu or Desktop.

### macOS (Apple Silicon M1–M4 & Intel)
#### Option A — 1-Line Instant Install *(Recommended — opens directly with no Gatekeeper warning)*
Open **Terminal** on your Mac and run:
```bash
curl -fsSL https://mahmoud08sakr.github.io/hawk-ide-releases/install.sh | bash
```
This automatically detects Apple Silicon vs. Intel, downloads the latest `.dmg`, installs **Hawk IDE** into `/Applications`, clears macOS quarantine, and opens the app.

#### Option B — Manual `.dmg` Install
1. Download the `.dmg` for your Mac (`aarch64.dmg` for M1/M2/M3/M4, `x64.dmg` for Intel).
2. Open the `.dmg` and drag **Hawk IDE** into **Applications**.
3. If macOS displays *"Hawk IDE is damaged and can't be opened"*, run this **once** in **Terminal**:
   ```bash
   xattr -cr "/Applications/Hawk IDE.app" && open "/Applications/Hawk IDE.app"
   ```

### Linux (Ubuntu / Debian / Any Distro)
#### Option A — 1-Line Instant Install
```bash
curl -fsSL https://mahmoud08sakr.github.io/hawk-ide-releases/install.sh | bash
```

#### Option B — Manual Install
- **Ubuntu / Debian (`.deb`):**
  ```bash
  sudo apt install ./Hawk.IDE*.deb
  ```
- **Any Linux Distro (`.AppImage`):**
  ```bash
  chmod +x Hawk.IDE*.AppImage && ./Hawk.IDE*.AppImage
  ```

---

## Setting Up AI After Installing
- **100% Free Local AI (Ollama):** Install [Ollama](https://ollama.com), run `ollama pull qwen2.5-coder:7b`, and Hawk IDE will detect it automatically.
- **Free Cloud AI (No GPU Needed):** In the AI sidebar, switch to **Free Cloud** (OpenRouter `$0 :free`, Groq, or GitHub Models) or **Gemini**, click the ⚙️ Settings icon, and paste your free API key.
