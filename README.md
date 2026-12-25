# Codespaces Dotfiles

Reusable personal setup for GitHub Codespaces.

## What this configures

- Idempotent setup for Bash and Zsh.
- Git defaults and practical aliases.
- `cs-info`: inspect the current Codespace and available tools.
- `zip-output <directory> [archive.zip]`: create a ZIP archive without requiring the system `zip` command.
- Optional AI coding CLI installation, only when explicitly enabled.

## Enable it

1. Open https://github.com/settings/codespaces
2. Under **Dotfiles**, enable **Automatically install dotfiles**.
3. Select `Mahdikalantari555/dotfiles`.
4. Create a **new** Codespace. Existing Codespaces are not retroactively configured.

GitHub Codespaces runs the executable `install.sh` from the repository root during setup.

## Optional AI CLI installation

AI tools are not installed by default. To opt in, set one or more environment variables before running `install.sh`:

- `INSTALL_CLAUDE_CODE=1`
- `INSTALL_GEMINI_CLI=1`
- `INSTALL_CODEX_CLI=1`

Each tool requires its own authentication. Never commit API keys, tokens, or credentials to this repository.

## Usage

After setup, open a new terminal or run:

```bash
source ~/.bashrc
cs-info
zip-output /workspaces/my-project/outputs
```

## Design notes

- Project-specific dependencies belong in each project's Dev Container or environment file.
- Heavy geospatial packages are intentionally not installed globally.
- The setup is safe to rerun and does not replace existing shell profiles.
