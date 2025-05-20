require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = true,
  term_colors = true,
  styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
    comments = { "italic" }, -- Change the style of comments
  },
  integrations = {
    cmp = true,
    nvimtree = true,
    treesitter = true,
    mason = false,
    telescope = {
        enabled = true,
        style = "nvchad"
    }
  },
  native_lsp = {
    enabled = true,
    virtual_text = {
        errors = { "italic" },
        hints = { "italic" },
        warnings = { "italic" },
        information = { "italic" },
        ok = { "italic" },
    },
    underlines = {
        errors = { "underline" },
        hints = { "underline" },
        warnings = { "underline" },
        information = { "underline" },
        ok = { "underline" },
    },
    inlay_hints = {
        background = true,
    },
},
})

vim.o.termguicolors = true
vim.o.background = "dark"
vim.cmd[[colorscheme gruvbox]]
