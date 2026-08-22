vim.pack.add({
    "https://github.com/ibhagwan/fzf-lua",
})

require("fzf-lua").setup()

vim.keymap.set("n", "<leader>fd", "<cmd>FzfLua files<cr>", {
    desc = "Find files (fd)",
})

vim.keymap.set("n", "<leader>rg", "<cmd>FzfLua live_grep<cr>", {
    desc = "Ripgrep text",
})

vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", {
    desc = "Find buffers",
})
