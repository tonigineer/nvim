local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- ── UI helpers ───────────────────────────────────────────────────────────────

autocmd("FileType", {
    pattern = {
        "help",
        "alpha",
        "dashboard",
        "neo-tree",
        "Trouble",
        "trouble",
        "lazy",
        "mason",
        "notify",
        "lazyterm",
    },
    callback = function()
        vim.b.miniindentscope_disable = true
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
    end,
})

-- A terminal has no filetype for the list above; Neovim's own TermOpen
-- default already turns its numbers off.
autocmd("TermOpen", {
    callback = function(args) vim.b[args.buf].miniindentscope_disable = true end,
})

autocmd("FileType", {
    pattern = "minifiles",
    callback = function(args)
        vim.keymap.set(
            "n",
            "<Esc>",
            MiniFiles.close,
            { buffer = args.buf, silent = true }
        )
    end,
})

autocmd("TextYankPost", {
    group = augroup("tonigineer-highlight-yank", { clear = true }),
    callback = function()
        vim.hl.hl_op({ higroup = "IncSearch", timeout = 1000 })
    end,
})

-- ── Colorscheme workaround ───────────────────────────────────────────────────

-- Applying the colorscheme again once startup is over clears every highlight
-- set before it, such as telescope's TelescopeSelection and set.lua's
-- CursorLineNr, so that the scheme's own colors win. An override meant to last
-- belongs in the scheme's setup or in a ColorScheme autocommand. The scheme
-- named here is the one set.lua sets, and changes with it.
autocmd("User", {
    pattern = "VeryLazy",
    once = true,
    command = "colorscheme vague",
})

-- ── Cursor restoration ───────────────────────────────────────────────────────

autocmd("BufReadPost", {
    callback = function()
        if vim.bo.filetype:match("commit") or vim.bo.filetype == "help" then
            return
        end
        local mark = vim.api.nvim_buf_get_mark(0, "\"")
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- ── LSP ──────────────────────────────────────────────────────────────────────

autocmd("LspAttach", {
    group = augroup("tonigineer-lsp-attach", { clear = true }),
    callback = require("tonigineer.remap").lsp_attach,
})

-- Only work-done progress has a message to show: partial-result progress
-- carries result data instead, and fires without a pattern.
autocmd("LspProgress", {
    group = augroup("tonigineer-lsp-progress", { clear = true }),
    pattern = { "begin", "report", "end" },
    callback = function(event)
        local value = event.data.params.value
        vim.api.nvim_echo({ { value.message or "done" } }, false, {
            id = "lsp." .. event.data.params.token,
            kind = "progress",
            source = "vim.lsp",
            title = value.title,
            status = value.kind ~= "end" and "running" or "success",
            percent = value.percentage,
        })
    end,
})
