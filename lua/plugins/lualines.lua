return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy",
	config = function()
		local colors = require("config.colors")

		local function get_lsp_names()
			local clients = vim.lsp.get_clients({ bufnr = 0 })
			if #clients == 0 then
				return ""
			end

			local client_names = {}
			for _, client in ipairs(clients) do
				table.insert(client_names, client.name)
			end
			return "LSP: " .. table.concat(client_names, ", ")
		end

		local function get_lsp_color()
			local clients = vim.lsp.get_clients({ bufnr = 0 })
			return #clients > 0 and { fg = "#1fad58" } or { fg = "#f7768e" }
		end

		require("lualine").setup({
			options = {
				icons_enabled = true,
				theme = colors.use_custom_lualine_theme and colors.lualine_custom_theme or "auto",
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = { "alpha" },
			},
			sections = {
				lualine_x = {
					{
						get_lsp_names,
						color = get_lsp_color,
						update = { "LspAttach", "LspDetach", "BufEnter" },
					},
					"filetype",
				},
			},
		})
	end,
}
