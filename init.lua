require("config.options")
require("config.lazy")
require("config.keymaps")

require("config.colors").setup({
	transparent = false,
	colorscheme = "catppuccin",
	use_custom_lualine_theme = false,
})

if vim.g.neovide then
	vim.g.neovide_opacity = 1
	vim.g.neovide_normal_opacity = 0.6
end
