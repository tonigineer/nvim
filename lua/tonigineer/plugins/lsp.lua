return {
    -- ——— Lua development —————————————————————————————————————————————————————
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },

    -- ——— Mason ———————————————————————————————————————————————————————————————
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = {
            {
                "mason-org/mason.nvim",
                opts = {
                    ui = {
                        icons = {
                            package_installed = "✓",
                            package_pending = "➜",
                            package_uninstalled = "✗",
                        },
                    },
                },
            },
        },
        opts = {
            ensure_installed = {
                -- LSP servers
                "lua-language-server",
                "bash-language-server",
                "json-lsp",
                "pyright",
                "clangd",
                "rust-analyzer",

                -- Formatters
                "stylua",
                "isort",
                "black",
                "prettierd",
                "prettier",
                "shfmt",

                -- Linters (bashls runs shellcheck itself)
                "shellcheck",
            },
        },
    },

    -- ——— LSP —————————————————————————————————————————————————————————————————
    {
        "neovim/nvim-lspconfig",
        dependencies = { "saghen/blink.cmp" },
        config = function()
            local severity = vim.diagnostic.severity
            vim.diagnostic.config({
                virtual_text = { current_line = true, prefix = "●" },
                update_in_insert = true,
                signs = {
                    text = {
                        [severity.ERROR] = " ",
                        [severity.WARN] = " ",
                        [severity.HINT] = " ",
                        [severity.INFO] = " ",
                    },
                },
            })

            local servers = {
                "bashls",
                "clangd",
                "jsonls",
                "lua_ls",
                "pyright",
                "rust_analyzer",
            }
            for _, server in ipairs(servers) do
                vim.lsp.enable(server)
            end
        end,
    },

    -- ——— Formatting ——————————————————————————————————————————————————————————
    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        cmd = "ConformInfo",
        keys = require("tonigineer.remap").conform,
        opts = {
            notify_on_error = true,
            format_on_save = false,
            formatters_by_ft = {
                lua = { "stylua" },
                python = { "isort", "black" },
                javascript = {
                    "prettierd",
                    "prettier",
                    stop_after_first = true,
                },
                markdown = { "prettierd" },
            },
            formatters = {
                shfmt = {
                    prepend_args = { "-i", "4", "-ci" },
                },
            },
        },
    },

    -- ——— Completion ——————————————————————————————————————————————————————————
    {
        "saghen/blink.cmp",
        event = "VimEnter",
        version = "1.*",
        dependencies = { "folke/lazydev.nvim" },
        opts = {
            keymap = { preset = "super-tab" },
            appearance = { nerd_font_variant = "mono" },
            completion = {
                documentation = { auto_show = false, auto_show_delay_ms = 500 },
            },
            sources = {
                default = { "lsp", "path", "snippets", "lazydev" },
                providers = {
                    lazydev = {
                        module = "lazydev.integrations.blink",
                        score_offset = 100,
                    },
                },
            },
            fuzzy = { implementation = "lua" },
            signature = { enabled = true },
        },
    },

    -- ——— Treesitter ——————————————————————————————————————————————————————————
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        branch = "main",
        build = ":TSUpdate",
        config = function()
            local parsers = {
                "bash",
                "c",
                "diff",
                "html",
                "lua",
                "luadoc",
                "markdown",
                "markdown_inline",
                "query",
                "vim",
                "vimdoc",
            }

            require("nvim-treesitter").setup()
            require("nvim-treesitter").install(parsers)

            local group =
                vim.api.nvim_create_augroup("treesitter", { clear = true })
            vim.api.nvim_create_autocmd("FileType", {
                group = group,
                callback = function(args)
                    local buf = args.buf
                    if not pcall(vim.treesitter.start, buf) then return end
                    vim.bo[buf].indentexpr =
                        "v:lua.require'nvim-treesitter'.indentexpr()"
                end,
            })
        end,
    },
}
