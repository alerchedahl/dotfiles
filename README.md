# dotfiles

Personal configuration for my Fedora workstation.

Managed with GNU Stow.

## Usage

Clone into:

    ~/code/dotfiles

Install GNU Stow and mise first (the Bash configuration expects mise at
`~/.local/bin/mise`). Then stow the home-directory packages:

    stow -t "$HOME" bash git kitty mise starship vscode

Run Stow from this repository. Each package mirrors paths under `$HOME`, so
Stow links the files into place and edits here apply to the live configuration.
Back up existing files if Stow reports conflicts; it will not overwrite them.

Install the declared tools, then open a new terminal:

    ~/.local/bin/mise install

Install the font and theme used by the VS Code settings:

    ./scripts/install-vscode-deps.sh

See the prerequisites below before running this on a fresh machine.

For an existing installation, install just the navigation tools with:

    ~/.local/bin/mise install fzf zoxide

## How it fits together

- `bash`: Fedora's system defaults, local `~/.bashrc.d` snippets, history,
  navigation options, and aliases. mise initializes before tools that depend
  on its PATH; Starship initializes last to render the prompt.
- `mise`: Node LTS, the Codex CLI, Starship, fzf, zoxide, ripgrep, and delta. Versions track
  `lts`/`latest` for convenience rather than exact reproducibility.
- `starship`: a compact prompt with custom success/error symbols and a shortened
  directory path.
- `git`: `main` as the initial branch, pruning on fetch, and LF normalization
  on commit. Keep personal identity and machine-specific settings in
  `~/.gitconfig.local`, which is included by the shared config.
- `vscode`: editor appearance, terminal settings, and keyboard shortcuts.
- `kitty`: terminal font, keyboard shortcuts, tab styling, window padding, and
  the Aquarium Dark theme.
- `keyd`: system-level keyboard remapping, installed separately below.

## Kitty

The Kitty configuration and Aquarium Dark theme live in
`kitty/.config/kitty/`. Install Kitty separately. The configuration selects
FiraCode Nerd Font, which the existing `scripts/install-vscode-deps.sh` script
installs (that script also requires VS Code and installs its theme).

To link only Kitty, run:

    stow -t "$HOME" kitty

Back up existing `~/.config/kitty/kitty.conf` and
`~/.config/kitty/current-theme.conf` before linking if they are regular files.
Backup files such as `kitty.conf.bak` are not tracked in this repository.

## Navigation and fuzzy search

fzf's Bash integration provides `Ctrl-R` for history search, `Ctrl-T` to insert
file paths, and `Alt-C` to select a directory. It uses `fzf --bash` (fzf 0.48.0
or newer). See the [fzf documentation](https://github.com/junegunn/fzf#shell-integration).

zoxide learns directories as you visit them. Use `z dotfiles` to jump to a
matching frequent/recent directory, or `zi` to choose interactively with fzf.
Visit directories with `cd` first to build up its history. See the
[zoxide documentation](https://github.com/ajeetdsouza/zoxide).

## Search and Git diffs

For an existing installation, install the search and diff tools with:

    ~/.local/bin/mise install ripgrep delta

Use `rg 'pattern'` to search file contents or `rg --files` to list files.
ripgrep respects `.gitignore` and skips hidden files by default; `rg --hidden`
includes hidden files. See the [ripgrep documentation](https://github.com/BurntSushi/ripgrep).

Git uses delta to highlight diffs in `git diff`, `git show`, and `git log -p`,
and to color interactive staging with `git add -p`. In the pager, use `n`/`N`
to move between diff sections and `q` to quit. Use `git --no-pager diff` for
ordinary Git output. Personal overrides can go in `~/.gitconfig.local`.
See the [delta configuration guide](https://dandavison.github.io/delta/configuration.html).

## VS Code font and theme

Install VS Code first and make sure its `code` command is available. On Fedora,
install the font installer's other prerequisites with:

    sudo dnf install curl unzip fontconfig coreutils

Then run `./scripts/install-vscode-deps.sh`. It installs:

- **FiraCode Nerd Font Mono**, all weights, from Nerd Fonts **3.5.1**, verified
  against a pinned SHA-256 checksum. Fonts go into
  `${XDG_DATA_HOME:-$HOME/.local/share}/fonts/FiraCode`, and the font cache is refreshed.
- **Arctis** (`avidworks.arctis`) through the VS Code CLI, supplying **Arctis Moon**.
  An already-installed extension is kept; a fresh installation uses the current
  Marketplace version.

The script can be rerun and does not require sudo. Stow still supplies the settings
that select the font and theme; restart VS Code after installation.
To update the font release, change both its version and checksum in the script.

Sources: [Nerd Fonts releases](https://github.com/ryanoasis/nerd-fonts/releases),
[Arctis extension](https://marketplace.visualstudio.com/items?itemName=avidworks.arctis).

## keyd

The tracked keyd configuration lives at:

    keyd/default.conf

Install it to the system and reload keyd with:

    ./scripts/install-keyd.sh

The script copies the configuration to:

    /etc/keyd/default.conf

and runs:

    sudo keyd reload

keyd must already be installed and the service enabled.
