# Claude Code Free

Run **Claude Code** with the local **Qwen2.5-Coder 7B** model through Ollama on Windows.

The included one-click batch file installs Ollama (if needed), downloads the model, and launches Claude Code.

## Quick start

1. Open this repository.
2. Download **Claude Code Free.bat**.
3. Double-click the BAT file.
4. Wait for Ollama and the model to install, then Claude Code starts.

The first setup requires an internet connection and enough free disk space/RAM for the model. Model download time depends on your connection.

## Codex Free

This repository also includes **Codex Free.bat**, which installs the OpenAI Codex CLI, sets up Ollama, downloads Qwen2.5-Coder 7B, and launches Codex against the local model.

1. Download **Codex Free.bat**.
2. Double-click it.
3. Wait for installation and model download.
4. Codex starts using Ollama's local provider.

The Codex launcher uses the documented local-provider mode: `codex --oss --local-provider ollama -m qwen2.5-coder:7b`.

## What it installs

- [Ollama](https://ollama.com/) — runs the model locally.
- `qwen2.5-coder:7b` — the selected coding model.
- Claude Code, when using the Claude Code launcher.
- [OpenAI Codex CLI](https://github.com/openai/codex), when using the Codex launcher.

## Is it free?

Model inference is local: these launchers do not require paid model API usage for the local Qwen model. Ollama and the Qwen model can be used locally at no model-usage charge.

**Important:** Claude Code and OpenAI Codex are separate coding-agent products, each subject to its own terms and availability. This repository does not provide an Anthropic or OpenAI subscription. Hardware, electricity, and internet costs may apply.

## Requirements

- Windows 10/11
- Windows Package Manager (`winget` / Microsoft App Installer)
- Internet connection for initial installation and model download
- Node.js LTS (the Codex launcher installs it if missing)
- Sufficient free disk space and memory to run a 7B model (performance depends on your hardware)

## Troubleshooting

- If `winget` is missing, install **App Installer** from Microsoft Store.
- If Windows cannot find Ollama immediately after installation, close the terminal and run the BAT file again.
- If the model download fails, check your connection and disk space, then rerun the BAT file.
- Update Ollama if its Codex integration or local provider options are unavailable.

## Official documentation

- [Ollama download](https://ollama.com/download)
- [Ollama Codex integration](https://docs.ollama.com/integrations/codex)
- [OpenAI Codex CLI](https://github.com/openai/codex)
- [Claude Code setup](https://code.claude.com/docs/en/setup)
- [Qwen2.5-Coder on Ollama](https://ollama.com/library/qwen2.5-coder)

## License

No license is currently specified for this repository. The included software and model are governed by their respective upstream licenses and terms.
