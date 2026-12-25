# Codespaces Dotfiles

Personal, reusable setup for GitHub Codespaces.

## What this configures

- Idempotent shell setup for Bash and Zsh.
- Git defaults and practical aliases.
- Small helper commands for inspecting a Codespace and creating ZIP archives.
- Optional installation of AI coding CLIs, explicitly opt-in via environment variables.

## Enable it

1. Open https://github.com/settings/codespaces
2. Under **Dotfiles**, enable **Automatically install dotfiles**.
3. Select `Mahdikalantari555/dotfiles`.
4. Create a **new** Codespace. Existing Codespaces are not retroactively reconfigured.

GitHub Codespaces looks for `install.sh` at the repository root and runs it when setting up a Codespace.

## Optional AI CLI installation

AI tools are not installed by default. To opt in, set one or more environment variables in the Codespace creation configuration or run the commands manually:

- `INSTALL_CLAUDE_CODE=1`
- `INSTALL_GEMINI_CLI=1`
- `INSTALL_CODEX_CLI=1`

You must authenticate each tool separately. Never put API keys or tokens in this repository.

## Notes

- Project-specific dependencies belong in each project's Dev Container or environment file.
- This repository does not install heavyweight geospatial stacks globally.
- Run `cs-info` to inspect the environment and `zip-output <directory>` to archive a result directory.
