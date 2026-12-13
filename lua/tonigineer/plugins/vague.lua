-- The theme at startup, which colorscheme.lua names. lazy.nvim loads it on
-- :colorscheme, so it takes neither lazy = false nor the priority of
-- lazy.nvim's example for a main colorscheme. The config's own colors for it
-- are set here, and colorscheme.lua applies them after every :colorscheme
-- vague, so that they survive switches.
return {
    "vague-theme/vague.nvim",
    lazy = true,
    config = function()
        require("vague").setup({
            bold = true,
            italic = true,
            style = {
                boolean = "bold",
                number = "none",
                float = "none",
                error = "bold",
                comments = "italic",
                conditionals = "none",
                functions = "none",
                headings = "bold",
                operators = "none",
                strings = "italic",
                variables = "none",
                keywords = "none",
                keyword_return = "italic",
                keywords_loop = "none",
                keywords_label = "none",
                keywords_exception = "none",
                builtin_constants = "bold",
                builtin_functions = "none",
                builtin_types = "bold",
                builtin_variables = "none",
            },
            plugins = {
                cmp = {
                    match = "bold",
                    match_fuzzy = "bold",
                },
                dashboard = {
                    footer = "italic",
                },
                lsp = {
                    diagnostic_error = "bold",
                    diagnostic_hint = "none",
                    diagnostic_info = "italic",
                    diagnostic_ok = "none",
                    diagnostic_warn = "bold",
                },
                neotest = {
                    focused = "bold",
                    adapter_name = "bold",
                },
                telescope = {
                    match = "bold",
                },
            },
            colors = {
                bg = "#141415",
                inactiveBg = "#1c1c24",
                fg = "#cdcdcd",
                floatBorder = "#878787",
                line = "#252530",
                comment = "#606079",
                builtin = "#b4d4cf",
                func = "#c48282",
                string = "#e8b589",
                number = "#e0a363",
                property = "#c3c3d5",
                constant = "#aeaed1",
                parameter = "#bb9dbd",
                visual = "#333738",
                error = "#d8647e",
                warning = "#f3be7c",
                hint = "#7e98e8",
                operator = "#90a0b5",
                keyword = "#6e94b2",
                type = "#9bb4bc",
                search = "#405065",
                plus = "#7fa563",
                delta = "#f3be7c",
            },
        })

        -- Not through vague's own on_highlights, which would define
        -- render-markdown's groups when vague loads at startup, before
        -- render-markdown, and so cost its headings their colors under every
        -- other scheme, as apply_overrides in colorscheme.lua explains.
        -- lazy.nvim runs config from its ColorSchemePre handler, before
        -- colors/vague.lua is sourced, so these are in place for the first
        -- ColorScheme.
        --
        -- telescope's selection and render-markdown's headings are tuned for
        -- vague's dark, transparent look: white selection text would vanish on
        -- a light scheme.
        require("tonigineer.colorscheme").overrides.vague = function()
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
        end
    end,
}
