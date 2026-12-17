<p align="center">
  <img src="assets/olive-canopy-banner-dark.svg" alt="OLIVE Canopy" width="100%">
</p>

<h1 align="center">Canopy by OLIVE</h1>

<p align="center">
  <b>Your own AI on your own machines — all of OLIVE in one native Rust window.</b><br>
  Local-first AI chat, media creation, Studio IDE, OLIVE GO browser with Tor &amp; Cloudflare WARP, 3D Earth globe, Drive, Mail, Notes, Draw, Slides, Life, encrypted Vault, live iPhone sync, and Remote Screen Control — built natively in Rust.
</p>

<p align="center">
  Native Rust · GPUI · Local LLMs (MLX / Ollama / GGUF) · OLIVE Connect &amp; Connect World · 100% On-Device
</p>

---

## Download & Install

Prebuilt native Rust installers for **Canopy by OLIVE** are hosted directly on [**GitHub Releases (Latest)**](https://github.com/deeayygoo/canopy-install/releases/latest).

| Platform | Direct Prebuilt Download | One-Line Installer |
| --- | --- | --- |
| **macOS (Apple Silicon — M1/M2/M3/M4)** | [`Canopy-macos-arm64.dmg`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-macos-arm64.dmg) · [`.tar.gz`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-macos-arm64.tar.gz) | `curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh \| bash` |
| **macOS (Intel — x86_64)** | [`Canopy-macos-x64.dmg`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-macos-x64.dmg) · [`.tar.gz`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-macos-x64.tar.gz) | `curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh \| bash` |
| **Linux (x86_64)** | [`Canopy-linux-x86_64.tar.gz`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-linux-x86_64.tar.gz) | `curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh \| bash` |
| **Windows (10/11 — x86_64)** | [`Canopy-windows-x86_64.zip`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-windows-x86_64.zip) | `irm https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.ps1 \| iex` |

> **Checksums:** Every release includes [`SHA256SUMS.txt`](https://github.com/deeayygoo/canopy-install/releases/latest/download/SHA256SUMS.txt). Installers automatically verify downloads and **never touch or delete** your existing profile data.

---

### macOS — Apple Silicon (M1 / M2 / M3 / M4)

Apple Silicon is Canopy's flagship target with native **Metal** rendering, **MLX Turbo** local inference (`canopy-v4-model-pool` warm pool, Flash Attention, KV-cache quantization), native **MFLUX / Kokoro / Wan** media engines, hardware **ScreenCaptureKit** remote screen streaming, macOS **Quick Look**, and **Keychain** integration.

#### Option 1 — Prebuilt Installer (`.dmg`)
1. Download **[`Canopy-macos-arm64.dmg`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-macos-arm64.dmg)** from [Releases](https://github.com/deeayygoo/canopy-install/releases/latest).
2. Open the `.dmg` and drag **Canopy.app** into **Applications**.
3. If macOS Gatekeeper warns about an ad-hoc signed build, right-click **Canopy.app → Open** (or run `xattr -dr com.apple.quarantine /Applications/Canopy.app`).

#### Option 2 — One-Line Terminal Installer
```bash
curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh | bash
```
- Downloads the latest Apple Silicon build, verifies its SHA-256 checksum, installs **`Canopy.app`** into `/Applications` (or `~/Applications`), and adds a `canopy` launcher in `~/.local/bin`.

---

### macOS — Intel (x86_64)

Runs natively on `x86_64-apple-darwin` (macOS 14+) with Metal GPU acceleration and local **Ollama** / **GGUF** model inference.

1. Download **[`Canopy-macos-x64.dmg`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-macos-x64.dmg)** from [Releases](https://github.com/deeayygoo/canopy-install/releases/latest) and drag **Canopy.app** into **Applications**, **or** run:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh | bash
   ```

---

### Linux (x86_64 — Wayland / X11)

Native Rust GPUI build with **Vulkan** rendering, **Wayland & X11** support, application launcher entry (`olive-canopy.desktop`), hicolor icons, and KDE desktop automation support.

```bash
curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh | bash
```
Or extract [`Canopy-linux-x86_64.tar.gz`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-linux-x86_64.tar.gz) manually:
```bash
tar -xzf Canopy-linux-x86_64.tar.gz
install -Dm755 canopy/bin/canopy ~/.local/bin/canopy
install -Dm755 canopy/bin/canopy-core ~/.local/bin/canopy-core
```

---

### Windows (Windows 10 & 11 — x86_64)

Native Rust build installed into `%LOCALAPPDATA%\Canopy` with automatic user `PATH` registration and **Start Menu** + **Desktop** shortcuts.

```powershell
irm https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.ps1 | iex
```
Or download [`Canopy-windows-x86_64.zip`](https://github.com/deeayygoo/canopy-install/releases/latest/download/Canopy-windows-x86_64.zip), extract, and run **`Canopy.exe`**.

---

### Installer Options & Uninstalling

| Platform | Custom Path / Dry Run | Uninstall (keeps your profile & data) |
| --- | --- | --- |
| **macOS / Linux** | `install.sh --prefix "$HOME/.local" --dry-run` | `curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh \| bash -s -- --uninstall` |
| **Windows** | `.\install.ps1 -InstallDir "D:\Canopy" -NoDesktopShortcut -DryRun` | `.\install.ps1 -Uninstall` |

#### Local LLM Runtime (Optional, Recommended)
Canopy never silently downloads multi-gigabyte models without your permission. For local models, install [Ollama](https://ollama.com) (and on Apple Silicon, optional MLX runtimes) or configure models directly inside **Setup › Models**:
- **macOS:** `brew install --cask ollama` or [ollama.com/download/mac](https://ollama.com/download/mac)
- **Linux:** `curl -fsSL https://ollama.com/install.sh | sh`
- **Windows:** `winget install --id Ollama.Ollama -e` or [ollama.com/download/windows](https://ollama.com/download/windows)

---

## Why Canopy

**Canopy** is a 100% native Rust desktop workspace powered by a GPU-accelerated [GPUI](https://www.gpui.rs/) frontend (`canopy-app`) and a standalone pure-Rust backend (`canopy-core`).

- **100% Local-First & Private:** Chats, documents, memories, notes, drawings, slides, mail, calendar, generated media, and encrypted vault files stay on your machine and OS Keychain. No OLIVE account, no mandatory cloud, and zero telemetry.
- **Native Performance:** Hardware-accelerated Metal / Vulkan / DirectX rendering, 120 Hz live Pip animations (resting at 60 Hz when idle), persistent Taffy layout caching, virtualized lists, tiered SQLite WAL storage, and a warm multi-port local model pool for near-instant model switching.
- **Modular by Design:** Install the full workspace or toggle individual modules on and off during Setup or anytime in **Settings › Installation**.
- **Seamless iPhone Companion:** Pair **OLIVE Pocket** over local Wi-Fi (pinned TLS 1.3 across Ethernet & Wi-Fi) or through your own self-hosted **Connect World** relay so your phone syncs chats, notes, drawings, files, and controls your Mac screen at 30 fps while your computer runs the AI.

---

## First-Run Setup Installer

On first launch, Canopy opens a clean **9-step Setup Wizard** (with live Light/Dark toggle and top-right `< | >` step navigation):

| Step | What It Configures |
| --- | --- |
| **1. Welcome** | Set your preferred display name. |
| **2. Theme & Language** | Pick from 8 curated themes (**Nord** default, Mono, Olive, Merino, Ocean, Catppuccin, Sage Charcoal, Static Noir — plus 35+ more in Settings), **OpenMono** typography, and searchable **Language & Region** dropdowns (auto-detects your OS locale and syncs regional date/time/timezone automatically). |
| **3. System Check** | Detects CPU, GPU / Apple Silicon, unified RAM / VRAM, and disk space to generate hardware-aware model recommendations. |
| **4. Canopy Options** | Choose **Full Canopy** or switch to **Custom** to enable/disable individual workspaces and capabilities. Anything skipped can be installed anytime later in **Settings › Installation**. |
| **5. Models** | Review hardware-recommended models for **Fast**, **Normal**, **Max**, **Extreme**, and **Uncensored**, search or paste **Hugging Face** (MLX & GGUF) links, or **drag and drop** local model files and assign quantization & KV-cache settings per slot. |
| **6. Verify** | Runs live readiness checks across your backend, storage, runtimes, and models with built-in troubleshooting tips. |
| **7. Connect & Remote Control** | Configure multi-homed local Wi-Fi pairing for **OLIVE Pocket** (iPhone), optional self-hosted **Connect World** relay URL (with guides for free & low-cost relays — Canopy never ships a personal or shared relay), and one-click macOS Accessibility & Screen Recording setup with Finder drag-in for full Desktop & Remote Screen Control. |
| **8. Pip** | Name your Pip (used dynamically across the entire app as **`Ask <Your Pip>`**), customize Look, Design, Head item, Tricks, and Move/Done effects (including **Wind** airbending and flip **AirRings**) on a live animated preview stage. |
| **9. Finish** | Review your profile summary and enter Canopy. |

---

## Complete Feature Guide

### 1. Design, Themes & Distraction-Free Chrome
- **4 Surface Styles:** **Mono** (default OpenMono architectural aesthetic), **Solid**, **Matte**, and **Liquid Glass** — all sharing the same clean layout and smooth animations.
- **43+ Themes & Light/Dark Pairing:** Choose from 8 featured themes or expand to all 43 themes (including separate Light & Dark paired themes).
- **Start Screen Modes:** Switch between **Simple** and **Stacked** Start Screens (or enable **Start on Home** in Settings).
- **Clean Chrome & Ergonomics:** Centered `⌘K` search bar at every window size, live mono regional clock (click to switch 12h / 24h), glowing status orb with dimmed popover, collapsible & drag-resizable side panels, global drag-and-drop file/folder overlay, **`⌘L`** page-only mode (hides top bar & sidebar on any page), and **`⌘F6`** / `⌃⌘F` fullscreen.

### 2. Local & Cloud AI Chat + Multi-Model Pool
- **5 Local Tiers:** Switch per chat between **Fast**, **Normal**, **Max**, **Extreme**, and **Uncensored** using **Apple Silicon MLX Turbo**, **Ollama**, or **GGUF** engines with Flash Attention, KV-cache quantization (`q8_0` / `q4_0` / `off`), and warm background pooling.
- **Live Web & Local RAG Modes:** **NOW** searches live web results with citations; **DEEP** searches your indexed local documents (`rag.sqlite3`) and web library with grounded excerpts.
- **Full Chat Workspace:** Message branching & editing, file/image drag-and-drop attachments, collapsible chat sidebar + side panels (Terminal, Changes, Files, Context, Browser), optional **Cloud Models**, and a local **OpenAI-compatible API server** (`127.0.0.1:1337`).

### 3. Local Media Generation & Voice
- **REIMAGINE:** Local FLUX.2 image generation and editing via **MFLUX MLX** with inline previews.
- **AUDIO:** Local speech synthesis via **Kokoro 82M MLX** with inline Play/Stop audio cards.
- **VIDEO:** Text-to-video and image-to-video clips via **Wan 2.1 MLX**.
- **Talk & Dictation:** Local **Whisper** speech-to-text transcription — audio recordings are deleted immediately after transcription.

### 4. Pips, Pip Chat & Free Roam
- **Living 120 Hz Companion:** Your Pip stays live at 120 Hz (resting at 60 Hz when idle), listens while you type, thinks while generating, and celebrates when replies complete. Rename your Pip once and every `"Ask …"` prompt across Canopy adapts automatically.
- **Free Roam Pip:** Optional animated desktop/window roamer with spontaneous tricks and tap/throw interactions.
- **Pip Chat & Helper Pips:** Dedicated autonomous assistant with persistent Markdown memory (`MEMORY.md`), reusable `/` slash skills, parallel Helper Pips, and live human-in-the-loop approval cards.

### 5. Studio IDE
- **VS Code-Inspired Native Workspace:** File explorer, multi-tab code editor with **tree-sitter** syntax highlighting, **LSP** code intelligence (`F12` Go to Definition, diagnostics, symbols), and Find & Replace.
- **Languages & Toolchains:** Built-in collapsible manager for 15 languages with one-click LSP install and new project scaffolding.
- **Integrated Terminal, Git, Debug & Preview:** Native PTY terminal, live diffs & undo checkpoints, Git/GitHub SCM panel, interactive Debugger, local live Web Preview, and autonomous **Coding Threads**.

### 6. OLIVE GO Browser & Built-In Privacy Route
- **Native Multi-Tab Browser:** Address bar with `"Ask <Pip>"` page integration, Reader Mode, Favourites, Downloads, Private Tabs, and Find-in-Page.
- **Browser-Only Privacy Route:** Built-in **Onion Mode (Tor)** and **Cloudflare WARP** privacy routing directly inside OLIVE GO's Browser Settings.
- **Browser Themes & Custom Wallpapers:** Separate browser colour themes and built-in or custom uploaded wallpapers.

### 7. Canopy Earth
- **Theme-Matched 3D Globe & Native Map:** Automatically adapts to your selected Canopy theme and Light/Dark polarity.
- **Collapsible Live Intelligence Layers:** Real-time **Flights**, **Military**, **Satellites**, **AIS Ships**, **Wind**, **Radio**, **Live CCTV Cameras** (with multi-feed Control-Room Wall), **Quakes**, and **Fires**.

### 8. Make, Drive, Mail & Life
- **Make:** CRDT-synced **Notes**, **Draw** canvas, **Slides** with PDF export, and multi-step **Agent**.
- **Drive:** Local file hub with Quick Look previews, **Knowledge RAG**, **Photos**, **Memory**, **Workspaces**, and **Canopy Vault** (AES-256-GCM encrypted files with optional iPhone **Face ID unlock**).
- **Mail:** Local-first IMAP/SMTP client with Google OAuth 2.0 + PKCE and Keychain credential storage.
- **Life:** Local SQLite **Calendar**, **Tasks**, **Reminders**, and scheduled **Routines**.

### 9. Security, Desktop Control & OLIVE Connect
- **OLIVE Connect & Connect World:** Mutual QR/LAN TLS 1.3 pairing across Ethernet & Wi-Fi, automatic LAN ↔ self-hosted **Connect World** relay failover, live two-way sync, verified SHA-256 file transfers, and **30 fps hardware ScreenCaptureKit Remote Screen & Desktop Control** from **OLIVE Pocket**.
- **Authority & Emergency Stop:** Granular per-device & per-tool permissions, built-in native macOS Accessibility & CoreGraphics control, and instant emergency stop (**`⌘.`**).

---

## Key Keyboard Shortcuts

| Shortcut | Action |
| --- | --- |
| `⌘K` / `Ctrl+K` | Open global search & command palette |
| `⌘L` / `Ctrl+L` | Toggle page-only mode (hide top bar & sidebar on any page) |
| `⌘F6` / `⌃⌘F` | Toggle OS fullscreen |
| `⌘.` / `Ctrl+.` | Emergency Stop Everything (models, agent, desktop control) |
| `⌘,` / `Ctrl+,` | Open Settings (including full customizable Keybinds) |
| `Space` (on a file) | Native macOS Quick Look preview |

---

## Profile & Data Locations

Your personal data is always stored outside the app bundle so updates and uninstalls never erase it:

| OS | Default Profile Directory |
| --- | --- |
| **macOS** | `~/.olive` (reuses `~/.dmdo` if present; override with `OLIVE_DATA_DIR`) |
| **Linux** | `${XDG_DATA_HOME:-~/.local/share}/olive` (or `~/.olive`) |
| **Windows** | `%LOCALAPPDATA%\OLIVE` |

---

See [SECURITY.md](SECURITY.md) for security policy and [LICENSE](LICENSE) for license terms.
