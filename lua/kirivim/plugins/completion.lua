--[[ DISABLED: Vanilla neovim completion; replaced by nvim-cmp
local function enableCompletion(lspAttachEvent)
    local client = vim.lsp.get_client_by_id(lspAttachEvent.data.client_id)
    vim.lsp.completion.enable(
        true, client.id, lspAttachEvent.buf,
        { autotrigger = true, severity_sort = true, }
    )
end
]]--

return {
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            {
                "saadparwaiz1/cmp_luasnip",
                dependencies = { "L3MON4D3/LuaSnip" }
            }
        },
        config = function()
            local cmp = require("cmp")
            local cmpSelect = { behavior = cmp.SelectBehavior.Select }
            cmp.setup({
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end
                },
                sources = {
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-k>"] = cmp.mapping.select_prev_item(cmpSelect),
                    ["<C-j>"] = cmp.mapping.select_next_item(cmpSelect),
                    ["<C-S-k>"] = cmp.mapping.scroll_docs(-1),
                    ["<C-S-j>"] = cmp.mapping.scroll_docs(1),
                    ["<C-l>"] = cmp.mapping.confirm({ select = true }),
                })
            })

            cmp.setup.filetype("markdown", {
                sources = {
                    { name = "buffer" }
                }
            })

            -- DISABLED: See definition of enableCompletion (above)
            -- vim.api.nvim_create_autocmd("LspAttach", { callback = enableCompletion })
        end,
        opts = function ()
            vim.opt.completeopt = "menu,menuone,noselect"
        end,
    }
}
