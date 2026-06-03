vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
})

local cmp_nvim_lsp = require("cmp_nvim_lsp")
local default_capabilities = cmp_nvim_lsp.default_capabilities()

vim.lsp.config("*", {
    capabilities = default_capabilities,
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                checkThirdParty = false,
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
            telemetry = {
                enable = false,
            },
        },
    },
})

local servers = {
    "lua_ls",
    "zls",
    "clangd",
}

for _, server in ipairs(servers) do
    vim.lsp.enable(server)
end

require("mason").setup()
