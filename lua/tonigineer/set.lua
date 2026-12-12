-- These options are set after lazy.nvim's setup has read the plugin specs. An
-- option that a spec reads while it loads belongs in lazy.lua, before setup(),
-- as the leader keys do.

-- ── Colorscheme ──────────────────────────────────────────────────────────────

-- The VeryLazy autocommand in autocmds.lua applies the colorscheme again, so a
-- switch changes it there too.
vim.cmd.colorscheme("vague")

-- vague defines no FloatBorder, so borders keep Neovim's default, which is this
-- same link to NormalFloat.
vim.api.nvim_set_hl(0, "FloatBorder", { link = "NormalFloat" })

-- ── Providers ────────────────────────────────────────────────────────────────

-- A disabled provider skips its :checkhealth checks, which for node include a
-- query of the npm registry.
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- ── Context and cursor ───────────────────────────────────────────────────────

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = ""
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.laststatus = 3
vim.opt.ruler = true
vim.opt.showmode = false -- lualine.nvim shows the mode.
vim.opt.showcmd = false

vim.api.nvim_set_hl(0, "CursorLineNr", { link = "DiagnosticWarn", bold = true })

-- ── Timing ───────────────────────────────────────────────────────────────────

-- Swap files are off, so a short wait only makes CursorHold fire sooner.
vim.opt.updatetime = 300
vim.opt.timeoutlen = 200

-- ── Wrapping and movement ────────────────────────────────────────────────────

vim.opt.whichwrap:append("<,>,[,],h,l")
vim.opt.linebreak = true

-- ── Encoding and confirmation ────────────────────────────────────────────────

vim.opt.encoding = "utf8"
vim.opt.confirm = true

-- ── Interpreter and shell ────────────────────────────────────────────────────

vim.g.python3_host_prog = "/usr/bin/python"
vim.opt.shell = "/usr/bin/zsh"

-- ── Mouse and clipboard ──────────────────────────────────────────────────────

vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus")

-- ── Search ───────────────────────────────────────────────────────────────────

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = false

-- ── Window splits ────────────────────────────────────────────────────────────

vim.opt.splitright = true
vim.opt.splitbelow = true

-- ── Swap, backup and undo ────────────────────────────────────────────────────

vim.opt.swapfile = false
vim.opt.writebackup = false
vim.opt.undofile = true

-- ── Appearance ───────────────────────────────────────────────────────────────

vim.g.have_nerd_font = true
vim.opt.syntax = "ON"
vim.opt.termguicolors = true
vim.opt.guifont = "monospace:h17"

-- ── Whitespace and indentation ───────────────────────────────────────────────

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4
vim.opt.iskeyword:append("-")

-- ── Visible whitespace ───────────────────────────────────────────────────────

vim.opt.list = true
vim.opt.listchars:append("space:‧")
vim.opt.listchars:append("tab:→ ")
vim.opt.listchars:append("trail:~")
vim.opt.listchars:append("extends:>")
vim.opt.listchars:append("precedes:<")

-- ── UI helpers ───────────────────────────────────────────────────────────────

vim.opt.pumheight = 10
vim.opt.fillchars:append({ eob = " " })
vim.opt.shortmess:append("c")
vim.opt.formatoptions:remove({ "c", "r", "o" })
