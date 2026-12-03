# Claude Code Free

Run **Claude Code** with the local **Qwen2.5-Coder 7B** model through Ollama on Windows.

The included one-click batch file installs Ollama (if needed), downloads the model, and launches Claude Code.

## Quick start

1. Open the [latest release or repository](https://github.com/WortyVibeKoding/Claude-Code-Free).
2. Download **Claude Code Free.bat** (or clone/download this repository).
3. Double-click the BAT file.
4. Wait for Ollama and the model to install, then Claude Code starts.

The first setup requires an internet connection and enough free disk space/RAM for the model. Model download time depends on your connection.

## What it installs

- [Ollama](https://ollama.com/) — runs the model locally.
- `qwen2.5-coder:7b` — the selected coding model.
- Claude Code — launched through Ollama's supported integration; Ollama can install it if it is missing.

## Is it free?

The model inference is local: this setup does not require an Anthropic API key or paid Anthropic API usage. Ollama and the Qwen model can be used locally at no model-usage charge.

**Important:** Claude Code is Anthropic's separate coding-agent software and remains subject to Anthropic's terms and availability. This repository does not provide an Anthropic subscription or claim that Anthropic's product itself is open-source/free. Hardware, electricity, and internet costs may apply.

## Requirements

- Windows 10/11
- Windows Package Manager (`winget` / Microsoft App Installer)
- Internet connection for initial installation and model download
- Sufficient free disk space and memory to run a 7B model (performance depends on your hardware)

## Troubleshooting

- If `winget` is missing, install **App Installer** from Microsoft Store.
- If Windows cannot find Ollama immediately after installation, close the terminal and run the BAT file again.
- If the model download fails, check your connection and disk space, then rerun the BAT file.
- Update Ollama if `ollama launch claude` is unavailable.

## Official documentation

- [Ollama download](https://ollama.com/download)
- [Ollama Claude Code integration](https://docs.ollama.com/integrations/claude-code)
- [Claude Code setup](https://code.claude.com/docs/en/setup)
- [Qwen2.5-Coder on Ollama](https://ollama.com/library/qwen2.5-coder)

## License

No license is currently specified for this repository. The included software and model are governed by their respective upstream licenses and terms.
