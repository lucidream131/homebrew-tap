# lucidream131 Homebrew Tap

**English** | [繁體中文](README.zh-TW.md)

Official Homebrew Cask distribution tap for macOS apps by [@lucidream131](https://github.com/lucidream131).

---

<p align="center">
  <img src="assets/pyxis-icon.png" width="96" height="96" alt="Pyxis icon">
</p>

## Available Casks

| Cask | Version | Description | Platform |
| :--- | :--- | :--- | :--- |
| **`pyxis`** | `0.1.0` | Lightweight floating macOS drop shelf with on-device Apple Intelligence & multi-backend AI | macOS 14+ (Apple Silicon) |

---

## Pyxis

> Named after the ancient Greek keepsake box and the constellation **Pyxis** — drop files, screenshots, or text in, carry them across Spaces, and distill what matters.

### Install

```bash
brew install --cask --no-quarantine lucidream131/tap/pyxis
```

> **Why `--no-quarantine`?** Pyxis uses ad-hoc signing without paid Apple Developer ID notarization. Passing `--no-quarantine` avoids the macOS Gatekeeper warning on first launch (or run `xattr -cr /Applications/Pyxis.app` if downloaded manually from Releases).

### Upgrade & Uninstall

```bash
# Upgrade to the latest version
brew upgrade --cask --no-quarantine pyxis

# Complete uninstall (removes app, preferences, cache, and summary history)
brew uninstall --zap pyxis
```

### Highlights

- **Menu Bar Native (`LSUIElement`)**: Stays out of your Dock with a dynamic Menu Bar icon and optional Launch at Login.
- **Permission-Free Summoning**: Slide out from left/right screen edges on drag, shake cursor while dragging, hold a modifier key (`Shift` by default), or press `⌥⇧D` — no Accessibility permission required.
- **Full Drag & Drop**: Supports local files, folders, PDFs, screenshots, plain text, browser/Mail file promises (`NSFilePromiseReceiver`), and batch multi-file drag-out across Spaces and full-screen apps.
- **On-Device & Multi-Backend AI**:
  - **Apple Intelligence (`FoundationModels`, default)** on macOS 26+ Apple Silicon — 100% offline, zero API key, automatic chunking for long files, and offline Vision OCR for images.
  - **Cloud & Local APIs**: Gemini API, Grok (xAI), OpenAI, and local Ollama (`localhost:11434`) with macOS Keychain storage.
  - **Local CLI Agents**: Antigravity CLI (`agy`), Codex CLI (`codex`), Claude Code (`claude`), Gemini CLI (`gemini`), and Custom CLI.
- **Multi-Language UI & Persistent History**: Switch instantly between **English**, **繁體中文**, and **简体中文**; keeps your last 30 AI sessions searchable with `.md` export.
