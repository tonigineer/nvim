local M = {}

-- ── Terminal ─────────────────────────────────────────────────────────────────

-- The one terminal <C-\> shows and hides. Hiding its window keeps the shell
-- running. Once the shell exits without an error, Neovim's TermClose default
-- deletes the buffer, and the next toggle starts a new one.
local terminal = {}

function M.toggle()
    local valid = terminal.buf and vim.api.nvim_buf_is_valid(terminal.buf)
    if valid then
        local win = vim.fn.bufwinid(terminal.buf)
        if win ~= -1 then
            vim.api.nvim_win_hide(win)
            return
        end
    end

    vim.cmd("botright 10split")
    if valid then
        vim.api.nvim_win_set_buf(0, terminal.buf)
    else
        vim.cmd.terminal()
        terminal.buf = vim.api.nvim_get_current_buf()
        vim.bo[terminal.buf].buflisted = false
    end
    vim.cmd.startinsert()
end

-- ── lazygit ──────────────────────────────────────────────────────────────────

-- lazygit looks for the repository upward from the current folder itself.
function M.lazygit()
    if vim.fn.executable("lazygit") == 0 then
        vim.notify("lazygit isn't installed", vim.log.levels.WARN)
        return
    end

    local width = math.floor(vim.o.columns * 0.9)
    local height = math.floor(vim.o.lines * 0.9)
    local buf = vim.api.nvim_create_buf(false, true)
    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        col = math.floor((vim.o.columns - width) / 2),
        row = math.floor((vim.o.lines - height) / 2),
        border = "rounded",
        style = "minimal",
    })

    vim.fn.jobstart({ "lazygit" }, {
        term = true,
        on_exit = function()
            if vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_win_close(win, true)
            end
            if vim.api.nvim_buf_is_valid(buf) then
                vim.api.nvim_buf_delete(buf, { force = true })
            end
            -- A checkout, a stash or a discard in lazygit changes files that
            -- may be open, and 'autoread' reloads them only on a check.
            vim.cmd("silent! checktime")
        end,
    })
    vim.cmd.startinsert()
end

return M
