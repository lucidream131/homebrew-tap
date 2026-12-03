# lucidream131 Homebrew Tap

[English](README.md) | **繁體中文**

由 [@lucidream131](https://github.com/lucidream131) 維護的 macOS 應用程式官方 Homebrew Cask 發行 Tap。

---

<p align="center">
  <img src="assets/pyxis-icon.png" width="96" height="96" alt="Pyxis icon">
</p>

## 可用的 Cask（Available Casks）

| Cask | 版本 | 說明 | 支援平台 |
| :--- | :--- | :--- | :--- |
| **`pyxis`** | `0.1.0` | 輕量級 macOS 浮動暫存架（Drop Shelf），內建本機 Apple Intelligence 與多後端 AI 摘要／資料萃取 | macOS 14+ (Apple Silicon) |

---

## Pyxis

> 靈感源自古希臘精巧收納盒與羅盤座（**Pyxis**）——將檔案、截圖或文字輕鬆拖入，隨手帶著穿梭不同桌面，一鍵萃取出關鍵資訊。

### 安裝（Install）

```bash
brew install --cask --no-quarantine lucidream131/tap/pyxis
```

> **為什麼需要加上 `--no-quarantine`？** Pyxis 採用 ad-hoc 簽章，尚未加入付費 Apple Developer ID 公證（notarization）。安裝時加上 `--no-quarantine` 可略過 macOS Gatekeeper 首次開啟警告（若您是從 Releases 手動下載 `.zip`，亦可執行 `xattr -cr /Applications/Pyxis.app`）。

### 更新與移除（Upgrade & Uninstall）

```bash
# 更新至最新版本
brew upgrade --cask --no-quarantine pyxis

# 完整移除（一併清除應用程式、偏好設定、快取與歷史摘要紀錄）
brew uninstall --zap pyxis
```

### 特色亮點（Highlights）

- **原生 Menu Bar 應用（`LSUIElement`）**：不佔用 Dock 空間，搭配動態 Menu Bar 圖示與開機自動啟動選項。
- **免輔助使用權限喚出**：拖曳檔案碰觸螢幕左／右側邊緣滑出、拖曳時晃動游標喚出、按住修飾鍵（預設 `Shift`）或全域快捷鍵 `⌥⇧D`——完全不需授權 macOS 輔助使用（Accessibility）權限。
- **完整拖放支援**：支援本機檔案、資料夾、PDF、螢幕截圖、純文字、瀏覽器或郵件軟體的 File Promise（`NSFilePromiseReceiver`），並可跨桌面（Spaces）與全螢幕 App 批次拖出多個檔案。
- **本機優先與多後端 AI 整合**：
  - **Apple Intelligence（`FoundationModels`，預設）**：於 macOS 26+ Apple Silicon 裝置上 100% 離線執行、無需 API Key，自動針對長檔案進行分塊摘要，並透過離線 Vision OCR 解析圖片文字。
  - **雲端與本機 API**：支援 Gemini API、Grok (xAI)、OpenAI 與本機 Ollama（`localhost:11434`），API Key 加密儲存於 macOS Keychain。
  - **本機 CLI Agents**：支援 Antigravity CLI（`agy`）、Codex CLI（`codex`）、Claude Code（`claude`）、Gemini CLI（`gemini`）與自訂 CLI。
- **多語系介面與歷史紀錄**：介面與 AI 輸出語言支援即時切換 **English**、**繁體中文**與**简体中文**；自動保留最近 30 筆 AI 分析紀錄，支援關鍵字搜尋與匯出為 `.md`（Markdown）檔案。
