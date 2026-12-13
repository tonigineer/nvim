# Neovim configuration

A configuration for Neovim 0.13 on [lazy.nvim](https://github.com/folke/lazy.nvim). The leader key is Space.

## Installation

1. Install Neovim 0.13 or later, a [Nerd Font](https://www.nerdfonts.com/) for the terminal, and the programs the plugins call. On Arch Linux:

   ```sh
   sudo pacman -S --needed \
     git fd ripgrep make gcc unzip npm python-pip python-pynvim \
     tree-sitter-cli lazygit
   ```

2. Clone the repository into Neovim's config folder:

   ```sh
   git clone https://github.com/tonigineer/nvim.git ~/.config/nvim
   ```
