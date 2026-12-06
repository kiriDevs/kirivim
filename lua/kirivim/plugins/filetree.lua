local function mkNeotree(arguments)
    return function() vim.cmd.Neotree(arguments) end
end

return {
    "nvim-neo-tree/neo-tree.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons", -- optional, just for icons
    },
    lazy = false, -- Neotree lazy-loads itself
    opts = {
        sources = {
            "filesystem",
            "buffers",
            "git_status",
            "document_symbols",
        };
        enable_git_status = true,
        close_if_last_window = true,
    },
    keys = {
        { "<leader><Tab>t", mkNeotree({ "source=last", "focus" }) };
        { "<leader>tf", mkNeotree({ "filesystem", "show", "toggle", "reveal" }) },
        { "<leader>tb", mkNeotree({ "buffers", "show", "toggle" }) },
        { "<leader>tg", mkNeotree({ "git_status", "show", "toggle", "reveal" }) },
        { "<leader>ts", mkNeotree({ "document_symbols", "show", "toggle" }) },
    },
}
