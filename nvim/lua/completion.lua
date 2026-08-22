vim.pack.add({
    { src = "https://github.com/saghen/blink.lib" },
    { src = "https://github.com/L3MON4D3/LuaSnip" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
    { src = "https://github.com/saghen/blink.cmp" },
})

local cmp = require("blink.cmp")

cmp.build():pwait()

cmp.setup({
    keymap = {
        preset = "super-tab",
    },
    snippets = {
        preset = "luasnip",
    },
    signature = {
        enabled = true,
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 100,
        },

        menu = {
            auto_show = true,

            draw = {
                treesitter = { "lsp" },

                columns = {
                    {
                        "kind_icon",
                        "label",
                        "label_description",
                        gap = 1,
                    },
                    {
                        "kind",
                    },
                },
            },
        },
    },

    sources = {
        default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
        },
    },

    fuzzy = {
        implementation = "rust",
    },
})
