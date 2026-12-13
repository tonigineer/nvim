local M = {}

-- ── Default ──────────────────────────────────────────────────────────────────

-- lazy.lua reads this before lazy.nvim's setup, as the colorscheme of the
-- window in which lazy.nvim installs missing plugins at startup, so this
-- module must require no plugin when it loads.
M.default = "vague"

-- ── Overrides ────────────────────────────────────────────────────────────────

-- The config's own colors, set after the scheme of that name loads, so that
-- they survive every :colorscheme, from the picker, its preview or a change of
-- 'background'. Each is a function so that it runs once the scheme's plugin
-- has loaded and can read its palette.
M.overrides = {
    -- telescope's selection and render-markdown's headings are tuned for
    -- vague's dark, transparent look: white selection text would vanish on a
    -- light scheme.
    vague = function()
        return {
            MsgArea = { fg = require("vague").get_palette().comment },
            TelescopeSelection = { fg = "#FFFFFF", bg = "none" },
            RenderMarkdownH1 = { fg = "#E5E5E5", bold = true },
            RenderMarkdownH2 = { fg = "#D0D0D0", bold = true },
            RenderMarkdownH3 = { fg = "#B8B8B8", bold = true },
            RenderMarkdownH4 = { fg = "#A0A0A0", bold = true },
            RenderMarkdownH5 = { fg = "#888888", bold = true },
            RenderMarkdownH6 = { fg = "#707070", bold = true },
            RenderMarkdownH1Bg = { bg = "#2A2A2A" },
            RenderMarkdownH2Bg = { bg = "#242424" },
            RenderMarkdownH3Bg = { bg = "#1E1E1E" },
            RenderMarkdownH4Bg = { bg = "#1A1A1A" },
            RenderMarkdownH5Bg = { bg = "#161616" },
            RenderMarkdownH6Bg = { bg = "#121212" },
        }
    end,
}

-- ── Terminal background ──────────────────────────────────────────────────────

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

-- Every scheme gives up its background, even one whose look doesn't match the
-- terminal's, such as vague on a light terminal or rose-pine-dawn on a dark
-- one, where its text is then hard to read: the user wants the terminal's
-- color throughout. A check against 'background' couldn't tell the terminal's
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

function M.setup()
    local group =
        vim.api.nvim_create_augroup("tonigineer-colorscheme", { clear = true })
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        callback = function(args)
            scheme = args.match
            clear_backgrounds()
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
