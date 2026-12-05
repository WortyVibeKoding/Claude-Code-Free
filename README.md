<div align="center">

# ⚡ CLAUDE CODE FREE

### Your local AI coding setup. One click. No API bill.

**Claude Code + Ollama + Qwen2.5-Coder 7B**

[🚀 Quick start](#-quick-start) · [✨ Features](#-what-you-get) · [🛠 Requirements](#-requirements) · [❓ Troubleshooting](#-troubleshooting)

---

</div>

## ✨ What you get

A simple Windows launcher that prepares a local coding environment for you:

- **Claude Code** — your coding agent.
- **Ollama** — runs the model locally on your computer.
- **Qwen2.5-Coder 7B** — the coding model used by this setup.
- **One-click setup** — the BAT checks for required tools, installs what's missing, downloads the model and starts the launcher.

## 🚀 Quick start

1. Open **[Claude Code Free.bat](./Claude%20Code%20Free.bat)**.
2. Choose **Download** (or **Raw**) to save the file.
3. Double-click the downloaded BAT file.
4. Let the setup finish. The first run downloads the model and may take a while.
5. Follow any prompts shown in the terminal.

> **Tip:** Keep the terminal window open while setup runs. The first model download is several gigabytes.

## 🛠 Requirements

- Windows 10 or Windows 11
- Internet connection for initial installation and model download
- Windows Package Manager (**winget**, included with Microsoft App Installer)
- Enough free disk space, RAM and compatible hardware for a 7B model

## 🔒 Local model and costs

Qwen inference runs locally through Ollama. This project does not provide an Anthropic subscription or API credits. Claude Code and all third-party software remain subject to their own terms, availability and licensing.

Local inference itself does not incur per-token API charges, but your computer's hardware, electricity and internet connection are still used.

## ❓ Troubleshooting

| Problem | What to try |
|---|---|
| `winget` is not found | Install or update **App Installer** from Microsoft Store. |
| Ollama is not found after installation | Close the terminal, reopen the BAT and run it again. |
| Model download fails | Check your internet connection and available disk space, then rerun the BAT. |
| The model is slow | Close memory-heavy apps. Performance depends on your CPU, RAM and GPU. |
| Windows warns about the BAT | Only run it if you have reviewed and trust the file's contents. |

## 📚 Official resources

- [Claude Code documentation](https://code.claude.com/docs/en/setup)
- [Ollama downloads](https://ollama.com/download)
- [Qwen2.5-Coder model on Ollama](https://ollama.com/library/qwen2.5-coder)

---

<div align="center">

**Made for people who want to code with local AI.**

If this project helps you, consider giving the repository a ⭐

</div>
