vim.pack.add {
	'https://github.com/nvim-treesitter/nvim-treesitter',
}

-- Optional, but explicit. This is also the default-ish data location.
require("nvim-treesitter").setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

-- Install the Zig parser + queries.
-- This is a no-op if it is already installed.
require("nvim-treesitter").install({ "zig" })

-- Enable Tree-sitter highlighting for Zig files.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "zig",
  callback = function(args)
    vim.treesitter.start(args.buf)

    -- Optional: Tree-sitter indentation from nvim-treesitter.
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

vim.cmd.colorscheme("catppuccin")

