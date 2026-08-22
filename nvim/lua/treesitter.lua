vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter",
})

local treesitter = require("nvim-treesitter")

treesitter.install({
    -- Neovim / Noice
    "vim",
    "regex",
    "lua",
    "markdown",
    "markdown_inline",

    -- Python
    "python",

    -- Go
    "go",
    "gomod",
    "gosum",
    "gowork",

    -- React / TypeScript
    "javascript",
    "typescript",
    "tsx",

    -- Web
    "html",
    "css",

    -- Config / data
    "json",
    "yaml",
    "toml",
    "bash",
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        -- Neovim
        "lua",
        "vim",
        "markdown",

        -- Python
        "python",

        -- Go
        "go",
        "gomod",
        "gosum",
        "gowork",

        -- React / TypeScript
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",

        -- Web
        "html",
        "css",

        -- Config / data
        "json",
        "jsonc",
        "yaml",
        "toml",

        -- Shell
        "sh",
    },

    callback = function()
        vim.treesitter.start()
    end,
})
