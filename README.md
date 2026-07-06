# dotfiles

Core CLI configs: `.vimrc` and `.zshrc`.

## Setup on a new machine

```sh
git clone https://github.com/DanteChristmas/dotfiles.git
cd dotfiles
cp .vimrc .zshrc ~/
```

### Dependencies

**.zshrc** expects:
- [Oh My Zsh](https://ohmyz.sh/) with the `powerlevel10k` theme and the
  `zsh-autosuggestions` / `zsh-syntax-highlighting` custom plugins
- [pyenv](https://github.com/pyenv/pyenv), [asdf](https://asdf-vm.com/) (optional — guarded),
  Rust via [rustup](https://rustup.rs/), and [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`)

**.vimrc** expects:
- [vim-plug](https://github.com/junegunn/vim-plug) — then run `:PlugInstall` on first launch
- Node.js (for coc.nvim) and `rg` for `:Rg` search
