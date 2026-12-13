local M = {}

-- ── Default ──────────────────────────────────────────────────────────────────

-- lazy.lua reads this before lazy.nvim's setup, as the colorscheme of the
-- window in which lazy.nvim installs missing plugins at startup, so this
-- module must require no plugin when it loads.
M.default = "vague"

-- ── Overrides ────────────────────────────────────────────────────────────────

-- The config's own colors per scheme, keyed by the name given to :colorscheme
-- and set after that scheme loads, so that they survive every :colorscheme,
-- from the picker, its preview or a change of 'background'. A theme's spec
-- fills its entry from its config, which lazy.nvim runs before the scheme's
-- first ColorScheme. Each entry is a function so that it reads the scheme's
-- palette when it applies, after the scheme's plugin has loaded.
M.overrides = {}

-- ── Terminal background ──────────────────────────────────────────────────────

-- On, every scheme shows the terminal's background in place of its own window,
-- float, bar and menu backgrounds. Off, each keeps its own, as it ships.
-- <leader>tb switches it for the session.
M.terminal_background = true

-- The window, float, bar and menu groups whose background goes, so that the
-- terminal's shows. They are the eight groups vague's transparent mode clears
-- (vague/groups/common.lua), and those other schemes, such as rose-pine and
-- miss-dracula, paint in a panel color rather than in Normal's.
local panels = {}
for _, name in ipairs({
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "FloatTitle",
    "FloatFooter",
    "SignColumn",
    "FoldColumn",
    "LineNr",
    "LineNrAbove",
    "LineNrBelow",
    "CursorLineSign",
    "CursorLineFold",
    "EndOfBuffer",
    "WinSeparator",
    "VertSplit",
    "StatusLine",
    "StatusLineNC",
    "StatusLineTerm",
    "StatusLineTermNC",
    "TabLine",
    "TabLineFill",
    "Folded",
    "MsgArea",
    "MsgSeparator",
    "Pmenu",
    "TelescopeNormal",
    "TelescopeBorder",
    "TelescopePromptNormal",
    "TelescopePromptBorder",
    "TelescopeResultsNormal",
    "TelescopeResultsBorder",
    "TelescopePreviewNormal",
    "TelescopePreviewBorder",
    "MiniFilesNormal",
    "MiniFilesBorder",
    "WhichKeyNormal",
    "WhichKeyBorder",
    "BlinkCmpMenu",
    "BlinkCmpMenuBorder",
    "BlinkCmpDoc",
    "BlinkCmpDocBorder",
    "BlinkCmpSignatureHelp",
    "BlinkCmpSignatureHelpBorder",
    "LazyNormal",
    "MasonNormal",
}) do
    panels[name] = true
end

-- No scheme is spared for a look that doesn't match the terminal's, such as
-- vague on a light terminal or rose-pine-dawn on a dark one, where its text is
-- then hard to read: turning M.terminal_background off is the way back to its
-- own background. A check against 'background' couldn't tell the terminal's
-- look anyway, since most light schemes set it while they load.
local function clear_backgrounds()
    local editor = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg

    for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
        if not hl.link and hl.bg and (hl.bg == editor or panels[name]) then
            -- Text in the editor's own background color was hidden on purpose,
            -- as vimdoc's heading delimiters are, and would show as a dark
            -- smear on the terminal's. On a background of its own, as in
            -- IncSearch, it stays.
            if hl.bg == editor and hl.fg == editor then hl.fg = nil end
            hl.bg = nil
            -- nvim_get_hl reports default = true for a group a plugin defined
            -- that way, and setting it back with the flag would leave the old
            -- definition in place (:help nvim_set_hl).
            hl.default = nil
            vim.api.nvim_set_hl(0, name, hl)
        end
    end
end

-- ── Setup ────────────────────────────────────────────────────────────────────

-- The scheme last loaded, by the name given to :colorscheme, which keys
-- M.overrides. g:colors_name can't stand in: rose-pine sets "rose-pine" for
-- all four of its variants.
local scheme

-- Neovim drops a plugin's definition with default = true when the group
-- already has settings, and then has no default to restore at the next
-- :colorscheme. So a group that doesn't exist yet is left to the plugin that
-- defines it, and set once lazy.nvim has loaded that plugin. Otherwise
-- render-markdown's headings would lose their own colors under every other
-- scheme.
local function apply_overrides()
    local overrides = M.overrides[scheme]
    if not overrides then return end
    for name, hl in pairs(overrides()) do
        if vim.fn.hlexists(name) == 1 then vim.api.nvim_set_hl(0, name, hl) end
    end
end

-- Once cleared, a scheme's own backgrounds exist nowhere but in the scheme, so
-- loading it again is the one way back to them, and turning the rule on takes
-- the same path. Without a scheme, as after E185 at startup, only the setting
-- changes.
function M.toggle_terminal_background()
    M.terminal_background = not M.terminal_background
    if scheme then vim.cmd.colorscheme(scheme) end
end

function M.setup()
    local group =
        vim.api.nvim_create_augroup("tonigineer-colorscheme", { clear = true })
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        callback = function(args)
            scheme = args.match
            if M.terminal_background then clear_backgrounds() end
            apply_overrides()
        end,
    })
    vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "LazyLoad",
        callback = apply_overrides,
    })

    -- Without the scheme's plugin, :colorscheme stops startup with E185, so
    -- the rest of the config would never load.
    local ok, err = pcall(vim.cmd.colorscheme, M.default)
    if ok then return end
    if tostring(err):find("E185") then
        vim.notify(
            ("colorscheme: %s isn't installed"):format(M.default),
            vim.log.levels.WARN
        )
    else
        vim.notify(tostring(err), vim.log.levels.ERROR)
    end
end

return M
