return {
    "nvim-mini/mini.nvim",
    lazy = false,
    keys = require("tonigineer.remap").minifiles,
    config = function()
        require("mini.ai").setup({ n_lines = 500 })
        require("mini.surround").setup()

        require("mini.files").setup({
            options = {
                permanent_delete = true,
                use_as_default_explorer = true,
            },
            windows = {
                max_number = math.huge,
                preview = false,
                width_focus = 50,
                width_nofocus = 15,
                width_preview = 25,
            },
        })

        require("mini.indentscope").setup({
            symbol = "",
            options = {
                try_as_border = true,
                indent_at_cursor = false,
                border = "both",
            },
            draw = {
                delay = 10,
                animation = function() return 0 end,
            },
        })

        -- The keyword alone is highlighted, and only before a colon, as in
        -- "TODO: x". mini.hipatterns derives its four groups from the
        -- Diagnostic* colors on every ColorScheme, so they follow the scheme.
        local function keywords(group, words)
            return {
                pattern = vim.tbl_map(
                    function(word) return "%f[%w]()" .. word .. "()%s*:" end,
                    words
                ),
                group = group,
            }
        end

        local hipatterns = require("mini.hipatterns")
        hipatterns.setup({
            highlighters = {
                fixme = keywords(
                    "MiniHipatternsFixme",
                    { "FIX", "FIXME", "BUG", "FIXIT", "ISSUE" }
                ),
                hack = keywords(
                    "MiniHipatternsHack",
                    { "HACK", "WARN", "WARNING", "XXX" }
                ),
                todo = keywords("MiniHipatternsTodo", { "TODO" }),
                note = keywords("MiniHipatternsNote", {
                    "NOTE",
                    "INFO",
                    "PERF",
                    "OPTIM",
                    "PERFORMANCE",
                    "OPTIMIZE",
                    "TEST",
                    "TESTING",
                    "PASSED",
                    "FAILED",
                }),
                hex_color = hipatterns.gen_highlighter.hex_color(),
            },
        })
    end,
}
