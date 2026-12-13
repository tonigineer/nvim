# Neovim configuration

A configuration for Neovim 0.13 on [lazy.nvim](https://github.com/folke/lazy.nvim). The leader key is Space, and [which-key.nvim](https://github.com/folke/which-key.nvim) shows the keys that follow it.

## Features

- Language servers through Neovim's own `vim.lsp`, on the configs of [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), for Bash, C and C++, JSON, Lua, Python and Rust, with shellcheck through bash-language-server. [Mason](https://github.com/mason-org/mason.nvim) installs the servers, the formatters and shellcheck.
- lua-language-server set up for editing a Neovim config by [lazydev.nvim](https://github.com/folke/lazydev.nvim).
- Completion by [blink.cmp](https://github.com/saghen/blink.cmp), formatting by [conform.nvim](https://github.com/stevearc/conform.nvim) on `<leader>f`, and Tree-sitter highlighting by [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).
- Search by [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim), under `<leader>s`.
- [mini.nvim](https://github.com/nvim-mini/mini.nvim) for the file explorer on `<leader>e`, text objects, surroundings, the indent scope, and highlighted `TODO:` keywords and hex colors.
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
| `unzip`, `npm`, `python-pip` | Mason, to install the language servers, the formatters and shellcheck |
| `python-pynvim` | Neovim's Python provider, which `set.lua` points at `/usr/bin/python` |
| `lazygit` | `<leader>G` |

Mason and nvim-treesitter also call `curl`, `tar` and `gzip`, which every Arch Linux system has.

## Installation

Clone the repository into Neovim's config folder:

```sh
git clone https://github.com/tonigineer/nvim.git ~/.config/nvim
```

At the first start, lazy.nvim installs itself and the plugins, Mason installs the language servers, the formatters and shellcheck, and nvim-treesitter builds its parsers. `:checkhealth` reports anything still missing.

## Colorschemes

Neovim starts with `vague`, from [vague.nvim](https://github.com/vague-theme/vague.nvim). To start with another colorscheme, change `M.default` in `lua/tonigineer/colorscheme.lua`.

`<leader>tc` picks another, with a preview. Besides Neovim's own, the picker offers:

- [rose-pine](https://github.com/rose-pine/neovim), as `rose-pine`, `rose-pine-main`, `rose-pine-moon` or `rose-pine-dawn`, which lazy.nvim loads only when one of them is picked.
- `miss-dracula`, from `colors/miss-dracula.lua`.

Every colorscheme shows the terminal's background: after any `:colorscheme`, `lua/tonigineer/colorscheme.lua` clears the scheme's window, float, bar and menu backgrounds.

Light or dark follows the terminal: Neovim sets `'background'` from the terminal's background color, and `rose-pine`, with `variant = "auto"` in `lua/tonigineer/plugins/rosepine.lua`, picks dawn on a light terminal and main on a dark one. Once `rose-pine-main`, `rose-pine-moon` or `rose-pine-dawn` has loaded, even in the picker's preview, `rose-pine` keeps that variant until Neovim restarts. `vague` and `miss-dracula` have a dark variant only.

The config's own colors for `vague`, in `M.overrides` in `lua/tonigineer/colorscheme.lua`, are applied after it every time it loads: the message area, telescope's selection and render-markdown's headings.
