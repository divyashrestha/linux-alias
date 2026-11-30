# linux-alias

Personal **zsh** aliases and functions for everyday development: navigation, Git,
Docker Compose, Rails, Laravel, Yarn, system/package management, project
shortcuts, and Claude Code via Ollama.

## Requirements

- `zsh` (the config uses zsh-specific syntax such as `${(f)...}`)
- Optional tools are guarded: their aliases/functions only appear when the tool
  is on `PATH` (`docker`, `yarn`, `ollama`, `xclip`, `microsoft-edge`, `gh`).

## Install

1. Clone the repository:
   ```sh
   git clone <this-repo-url> ~/.linux-alias
   ```
2. Add this line to `~/.zshrc`:
   ```zsh
   source ~/.linux-alias/.zsh_aliases
   ```
3. Reload your shell: `source ~/.zshrc`.

## Configuration

Set these in `~/.zshrc` **before** the `source` line to override defaults:

| Variable | Default | Used for |
| --- | --- | --- |
| `WORKSPACE` | `~/Desktop/namespace/working` | Root for `proj` and the office project aliases |
| `PERSONAL_PROJECTS` | `~/Desktop/personal/github` | `petshop`, `codemantra` |
| `DEVDAILY_WEBROOT` | `/web/apache/htdocs/devdaily` | `html`, `logs` |

Example:

```zsh
export WORKSPACE="$HOME/work"
source ~/.linux-alias/.zsh_aliases
```

## Layout

`.zsh_aliases` is a small loader: it deduplicates `PATH`, resolves its own
directory, and sources every `aliases/*.zsh` module in alphabetical order.

| Module | Contents |
| --- | --- |
| `aliases/docker.zsh` | Compose helpers, container listing, phpMyAdmin, confirmed prune |
| `aliases/git.zsh` | Common Git shortcuts and `gpush` (current branch) |
| `aliases/laravel.zsh` | `a:` Artisan shortcuts, `sail` |
| `aliases/languages.zsh` | Ruby/Python/Heroku/Composer shortcuts |
| `aliases/navigation.zsh` | `ls` variants and `cd` shortcuts |
| `aliases/ollama.zsh` | `cc` (Claude Code launcher) and `ccpull` |
| `aliases/rails.zsh` | Rails/RSpec/RuboCop/Overmind shortcuts |
| `aliases/system.zsh` | apt helpers, interactive upgrader, `EDITOR`, `asdf`, confirmed reboot/shutdown |
| `aliases/workspace.zsh` | `proj` and named project directories |
| `aliases/yarn.zsh` | Yarn shortcuts |

To add an alias, drop a new `*.zsh` file in `aliases/`, or append to the most
relevant existing one. Use functions (with `"$@"`) whenever arguments are involved;
use aliases only for fixed commands.

## Notable commands

- `proj <name>` — `cd` into a project under `$WORKSPACE` with validation.
- `gpush` / `gpom` — push the **current** branch to origin.
- `apt-update-packages` — interactively upgrade installed packages one by one.
- `cc [model] [flags...]` — launch Claude Code through Ollama, auto-detecting the
  first installed model when none is given; `ccpull [model]` pulls a model.
- `phpmyadmin` — recreate the phpMyAdmin container on port 8081.
- `dsp`, `sys-reboot`, `sys-shutdown` — destructive commands that ask first.

Renamed to resolve duplicate definitions: Heroku is `hk` (was `h`), the Rails DB
console is `rdb` (was `rb`), and reboot/shutdown are `sys-reboot`/`sys-shutdown`.

## Checks

A GitHub Action validates zsh syntax on push and pull request. Run it locally with:

```sh
zsh -n .zsh_aliases aliases/*.zsh
```
