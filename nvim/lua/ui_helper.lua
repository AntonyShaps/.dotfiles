vim.pack.add({
    "https://github.com/MunifTanjim/nui.nvim",
    "https://github.com/VonHeikemen/fine-cmdline.nvim",
    "https://github.com/kevinhwang91/nvim-hlslens",
})

require("fine-cmdline").setup({
    popup = {
        position = {
            row = "30%",
            col = "50%",
        },
        size = {
            width = "50%",
        },
        border = {
            style = "rounded",
        },
    },
})

vim.keymap.set("n", ":", "<cmd>FineCmdline<CR>")
require("hlslens").setup({
    calm_down = true,
})
