# ByteCode CLI

<div align="center">

<img src="./assets/logo.svg" alt="ByteCode" width="112" height="112" />

ByteCode CLI is a Kinyarwanda-first AI coding assistant for the terminal. It helps developers read, edit, write, and run code from the command line while keeping the familiar workflow of a coding agent.

Website: https://console.upskillsafrica.org

> Default documentation is Kinyarwanda-first: [README.md](README.md)

## What it does

- Opens an interactive terminal coding assistant with `bytecode`
- Reads project files and explains code
- Edits and writes files when you ask it to
- Runs shell commands through the built-in bash tool
- Supports multiple AI providers and models
- Supports ubumenyi, extensions, prompt templates, and themes
- Shows Kinyarwanda-first CLI help and slash-command descriptions

## Requirements

- Linux, macOS, or Windows terminal
- Node.js `>=22.19.0`
- npm
- Git
- At least one supported AI provider credential, or login through the CLI

## Install on Linux / macOS

```bash
curl -fsSL https://console.upskillsafrica.org/install.sh | bash
```

Custom install folder:

```bash
curl -fsSL https://console.upskillsafrica.org/install.sh | BYTECODE_INSTALL_DIR="$HOME/Tools/bytecode-cli" bash
```

## Install on Windows PowerShell

```powershell
iwr https://console.upskillsafrica.org/install.ps1 -UseB | iex
```

Custom install folder:

```powershell
$env:BYTECODE_INSTALL_DIR="$HOME\Tools\bytecode-cli"; iwr https://console.upskillsafrica.org/install.ps1 -UseB | iex
```

The installer clones or updates ByteCode CLI in `~/.bytecode-cli`, builds it, and links the `bytecode` command for the current user.

The installer also seeds ByteCode's Kinyarwanda knowledge pack into `~/.bytecode/agent`:

- `skills/bytecode-community/SKILL.md`
- `data/kinyarwanda-keywords.json`

## Manual install

```bash
git clone https://github.com/DannyIRUMVA/bytecode-command-line-interface.git
cd bytecode-command-line-interface
npm install --ignore-scripts
npm run build
cd packages/coding-agent
npm link
bytecode --help
```

## Basic usage

```bash
# Start interactive mode
bytecode

# Ask one question and exit
bytecode -p "Explain this project"

# Include files in the first message
bytecode @README.md "Summarize this file"

# Show help
bytecode --help

# List available models
bytecode --list-models
```

## Common commands

```bash
bytecode install <source>      # Install an extension/package source
bytecode remove <source>       # Remove an extension/package source
bytecode update                # Update ByteCode
bytecode list                  # List installed packages/extensions
bytecode config                # Open package resource configuration
```

Inside interactive mode, type `/` to see slash commands such as:

```text
/settings
/model
/kwinjira
/continue
/new
/compact
/sohoka
```

## Authentication

You can start ByteCode and use `/kwinjira`:

```bash
bytecode
# then type: /kwinjira
```

Or provide an API key through environment variables such as:

```bash
export ANTHROPIC_API_KEY="your-api-key"
bytecode
```

Supported providers include Anthropic, OpenAI, Google Gemini, GitHub Copilot, OpenRouter, Groq, Cerebras, Mistral, Amazon Bedrock, Cloudflare, and others.

## Development

```bash
npm install --ignore-scripts
npm run build
npm run check
./bytecode-test.sh
```

Windows development:

```powershell
.\bytecode-test.ps1
```

## Notes

- The command name is `bytecode`.
- Command flags stay in English for compatibility, while help text is Kinyarwanda-first.
- This project is adapted for the Kinyarwanda developer community.

## License

MIT open source license. You can use, copy, modify, distribute, sublicense, and sell copies under the terms in [LICENSE](LICENSE).
