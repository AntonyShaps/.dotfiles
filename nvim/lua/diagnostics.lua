vim.diagnostic.config({
    severity_sort = true,
    signs = true,
    underline = true,

    virtual_text = {
        current_line = true,
        spacing = 2,
        virt_text_pos = "eol"
    },

    virtual_lines = false,

    float = {
        border = "rounded",
        source = "if_many",
    },
})
