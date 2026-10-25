-- Language Servers to always install
local install_servers = {
    "lua_ls", "bashls",
    "html", "cssls", "tsc" --[[ TypeScript ]],
    "jsonls", "taplo" --[[ TOML ]], "yamlls",
}

-- Language Servers to install based on availability of one or more binaries
-- Maps server name to dependencies (PATH binaries)
local dependant_servers = {
    jdtls = "java",
    pylsp = "python",
    rust_analyzer = { "rustc", "cargo" },
    nil_ls = "nix",
    tinymist = "typst",
    texlab = "latex",
    kotlin_language_server = { "kotlin" },
}

--- Returns the name of an LSP client's signcolumn claim
--- @param client vim.lsp.Client The client to get the signcolumn claim name for.
--- @return string name The name of the signcolumn claim for the client.
local function get_lsp_scclaim_name(client)
    return "lsp:" .. client.name .. "#" .. tostring(client.id);
end

-- Add applicable dependant servers to install_list
local function dependencies_met(dep)
    if type(dep) == "table" then
        for _, entry in ipairs(dep) do
            if not dependencies_met(entry) then return false end
        end
        return true
    else return vim.fn.executable(dep) == 1 end
end
local function request_installation(subject)
    if type(subject) == "table" then
        for _, entry in pairs(subject) do request_installation(entry) end
    else table.insert(install_servers, subject) end
end
for server_name, dependencies in pairs(dependant_servers) do
    if dependencies_met(dependencies) then request_installation(server_name) end
end

local customLsConfigs = {
    lua_ls = {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        settings = { Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            },
        }},
    },
    rust_analyzer = {
        cmd = { "rust-analyzer" },
        settings = { rust_analyzer = {
            ["check.command"] = "clippy",
        }},
    },
    jsonls = {
        settings = { json = {
            schemas = {
                {
                    fileMatch = { "bun.lock" },
                    url = "https://json.schemastore.org/bun-lock.json",
                },
            },
        }}
    },
    gdscript = {},
}

return {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
        { "kiriDevs/signcolumn.nvim", config = true },
        "neovim/nvim-lspconfig",
        { "williamboman/mason.nvim", config = true },
    },
    config = function()
        local preSetupLs = {}
        for lsname, lsconfig in pairs(customLsConfigs) do
            vim.lsp.config(lsname, lsconfig)
            if lsname ~= "*" then
                vim.lsp.enable(lsname)
                table.insert(preSetupLs, lsname)
            end
        end
        require("mason-lspconfig").setup {
            ensure_installed = install_servers,
            automatic_enable = { exclude = preSetupLs }
        }

        -- Increase signcolumn when LSP attaches to buffer
        local sc_exists, sc = pcall(require, "signcolumn");
        if not sc_exists then return; end;
        vim.api.nvim_create_autocmd({ "LspAttach" }, {
            callback = function(event)
                local client = vim.lsp.get_client_by_id(event.data.client_id);
                --- @cast client vim.lsp.Client -- This is safe because we get a known-good ID
                sc.ClaimBuf(event.buf, get_lsp_scclaim_name(client), 2);
            end,
        });
        vim.api.nvim_create_autocmd({ "LspDetach" }, {
            callback = function(event)
                local client = vim.lsp.get_client_by_id(event.data.client_id);
                --- @cast client vim.lsp.Client -- This is safe because we get a known-good ID
                sc.ReleaseBuf(event.buf, get_lsp_scclaim_name(client));
            end,
        });
    end,
    opts = function()
        vim.diagnostic.config({
            virtual_lines = { current_line = true },
            float = true,
        })
    end,
    keys = {
        { "<leader>dg", vim.diagnostic.open_float }
    },
    lazy = false
}
