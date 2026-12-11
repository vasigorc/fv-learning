# Formal Verification Learning

Personal notes and exercises exploring formal verification languages and tools, including **Quint** and **Lean** — starting with **TLA+**.

## Structure

- `lamport/` — TLA+ specifications and exercises (starting with Leslie Lamport's material).

## Editor Setup

This repository assumes a Neovim setup based on [vasile-lazyvim-config](https://github.com/vasigorc/vasile-lazyvim-config).

For full configuration details, see the [TLA+ setup notes](https://github.com/vasigorc/vasile-lazyvim-config/blob/main/docs/plugins/tlaplus/README.md).

### Basic Neovim Commands

| Key / Command | Action |
| --- | --- |
| `\c` | Save the current `.tla` buffer, ensure the sibling `.cfg` exists, and run TLC model checking (`<localleader>c`). |
| `:TlaInitCfg[!]` | Create (or open) a starter sibling `.cfg` file for the current `.tla` spec (`!` overwrites an existing file). |
| `:TlaInstall` | Download `tla2tools.jar` into `~/.cache/nvim/tla.nvim/tla2tools.jar`. |
| `:TlaTranslate` | Translate PlusCal in the current `.tla` file into TLA+. |
