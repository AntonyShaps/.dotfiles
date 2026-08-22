vim.pack.add({
    {
        src = "https://github.com/catppuccin/nvim",
        name = "catppuccin",
    },
})

require("catppuccin").setup({
    flavour = "mocha",

    integrations = {
        blink_cmp = {
            style = "bordered",
        },

        blink_indent = true,
    },
})

vim.cmd.colorscheme("catppuccin-nvim")
