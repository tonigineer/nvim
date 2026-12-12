# Neovim configuration

A configuration for Neovim 0.13 on [lazy.nvim](https://github.com/folke/lazy.nvim). The leader key is Space, and [which-key.nvim](https://github.com/folke/which-key.nvim) shows the keys that follow it.

## Features

- Language servers through Neovim's own `vim.lsp`, on the configs of [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), with the servers and formatters installed by [Mason](https://github.com/mason-org/mason.nvim).
- Completion by [blink.cmp](https://github.com/saghen/blink.cmp), formatting by [conform.nvim](https://github.com/stevearc/conform.nvim) on `<leader>f`, and Tree-sitter highlighting by [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).
- Search by [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim), under `<leader>s`.
- [mini.nvim](https://github.com/nvim-mini/mini.nvim) for the file explorer on `<leader>e`, text objects, surroundings, the indent scope and highlighted `TODO:` keywords.
- Git signs by [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), and [lazygit](https://github.com/jesseduffield/lazygit) in a floating window on `<leader>G`.
- A terminal on `<C-\>`, on Neovim's own `:terminal`.
- Markdown rendered by [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim), toggled on `<leader>tm`, and the statusline by [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim).

## Dependencies

Neovim 0.13 or later, and a terminal with a [Nerd Font](https://www.nerdfonts.com/) for the icons. On Arch Linux, the programs the plugins call:

```sh
sudo pacman -S --needed \
  git fd ripgrep make gcc unzip npm python-pip python-pynvim \
  tree-sitter-cli lazygit
```

| Package | Used by |
|---|---|
| `git` | lazy.nvim, to install the plugins |
| `fd`, `ripgrep` | telescope.nvim's file and text search |
| `make`, `gcc` | telescope-fzf-native.nvim's build, and the Tree-sitter parsers |
| `tree-sitter-cli` | nvim-treesitter, which builds the parsers with it |
| `unzip`, `npm`, `python-pip` | Mason, to install the language servers and formatters |
| `python-pynvim` | Neovim's Python provider, which `set.lua` points at `/usr/bin/python` |
| `lazygit` | `<leader>G` |

## Installation

Clone the repository into Neovim's config folder:

```sh
git clone https://github.com/tonigineer/nvim.git ~/.config/nvim
```

At the first start, lazy.nvim installs itself and the plugins, Mason installs the language servers and formatters, and nvim-treesitter builds its parsers. `:checkhealth` reports anything still missing.

## Colorschemes

Neovim starts with [vague.nvim](https://github.com/vague-theme/vague.nvim). `<leader>tc` picks another, with a preview, among them:

- [rose-pine](https://github.com/rose-pine/neovim), as `rose-pine`, `rose-pine-main`, `rose-pine-moon` or `rose-pine-dawn`.
- `m3scheme`, from `colors/m3scheme.lua`, with the colors that [caelestia](https://github.com/caelestia-dots/cli) writes to `~/.local/state/caelestia/scheme.json`.
- `miss-dracula`, from `colors/miss-dracula.lua`.

Whenever caelestia writes `scheme.json`, every running Neovim switches to `m3scheme` with the new colors, whichever colorscheme it had.

To start with another colorscheme, change it in `lua/tonigineer/set.lua` and in the `VeryLazy` autocommand in `lua/tonigineer/autocmds.lua`, which applies it again once startup is over.
