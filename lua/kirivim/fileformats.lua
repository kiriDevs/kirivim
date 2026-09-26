local create_filetype = function(patterns, filetype, side_effect)
    vim.api.nvim_create_autocmd({ "BufEnter" }, {
        pattern = patterns,
        callback = function()
            if filetype ~= nil then
                vim.opt.filetype = filetype
            end
            local se_type = type(side_effect)
            if se_type == "function" then
                side_effect()
            elseif se_type ~= "nil" then
                print(
                    "kirivim:fileformats: " .. filetype .. ": "
                    .. "Invalid type(side_effect) = " .. se_type
                )
            end
        end
    })
end

create_filetype({ "*.hypr" }, "hyprlang", function()
    vim.opt.wrap = false
end)
create_filetype({ "*.nix" }, nil, function()
    vim.opt.wrap = false
    vim.opt.shiftwidth = 2
end)

-- If you are unfamiliar, I present to you:
-- THE JavaScript/TypeScript ECOSYSTEM
create_filetype(
    -- These JSON configuration files:
    { "bun.lock", "tsconfig.json", "*.tsconfig.json", "turbo.json" },
    "jsonc", -- … all allow comments, for which there's jsonc (JSON+comments) …
    function() vim.opt.syntax = "json5" end -- … but also trailing commas!
    -- On the LSP side, `jsonls` handles this using the files' `$schema`.
)
-- Other than that, it uses only 2 spaces fairly widely.
create_filetype({ "*.js", "*.ts", "*.jsx", "*.tsx", "*.json" }, nil, function()
    vim.opt.shiftwidth = 2
end)
