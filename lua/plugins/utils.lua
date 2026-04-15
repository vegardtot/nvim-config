vim.pack.add {
	{
		src = "https://github.com/catppuccin/nvim",
		name = "catppuccin",
	},
	"https://github.com/numToStr/Comment.nvim",
}

vim.cmd.colorscheme "catppuccin-nvim"

require("Comment").setup()
