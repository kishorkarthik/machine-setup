# Linux

Here is the setup for my Linux environments.

## HP Victus, 24 Nov 2026

[HP Victus](https://www.amazon.in/HP-i5-13420H-Windows-Office24-fa2196TX/dp/B0G2R8YYXZ/)
running Ubuntu 26.04.1 LTS on Windows 11 through WSL2.

### Ubuntu on WSL2

- Distribution: Ubuntu 26.04.1 LTS
- Hostname: HP
- Kernel: 6.18.58.1-microsoft-standard-WSL2
- Architecture: x86-64

### Installation

Installed WSL2 and Ubuntu using PowerShell:

```bash
wsl --install                                        # wsl - windows subsystem for linux
```

## Workspace

- `~/projects` - GitHub repos, including `machine-setup/` (this repo: shared `.gitconfig`, setup docs) and `agent-scripts/`

The workspace root also contains:

- `.gitconfig` -> `~/projects/machine-setup/dotfiles/.gitconfig`
- `AGENTS.md` -> `~/projects/agent-scripts/AGENTS.md`

## Install tools

```bash

sudo apt install -y curl                             # curl - Transfer data with URLs
sudo apt install -y tree                             # Tree - Directory structure visualizer

sudo apt install -y git                              # Git - Version control
sudo apt install -y gh                               # GitHub CLI - Interact with GitHub from the terminal

curl -LsSf https://astral.sh/uv/install.sh | sh      # uv - Python package and project manager
uv tool install ruff                                 # ruff - Python linter, import sorter, and formatter

# curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash # NVM - Node.js version manager
# nvm install 26.13.1                                  # Node.js - JavaScript runtime (includes npm 11.20.0)

curl https://mise.run | sh                           # mise - Tool version manager
echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
exec bash

mkdir -p ~/.config/mise
ln -s ~/projects/machine-setup/dotfiles/mise.toml ~/.config/mise/config.toml
mise use -g node@26.13.1 

# AI coding assistants
npm install -g @anthropic-ai/claude-code             # Claude Code
npm install -g @openai/codex                         # OpenAI Codex CLI

uvx duckduckgo-mcp-server --help                     # DuckDuckGo MCP Server - Web search for AI agents

```