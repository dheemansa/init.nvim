return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy",
	config = function()
		local colors = require("config.colors").lualine_colors

		local custom_theme = {
			normal = {
				a = { bg = colors.blue, fg = colors.black, gui = "bold" },
				b = { bg = colors.lightgray, fg = colors.blue },
				c = { bg = colors.none, fg = colors.text_blue },
			},
			insert = {
				a = { bg = colors.purple, fg = colors.black, gui = "bold" },
				b = { bg = colors.lightgray, fg = colors.purple },
				c = { bg = colors.none, fg = colors.text_blue },
			},
			visual = {
				a = { bg = colors.yellow, fg = colors.black, gui = "bold" },
				b = { bg = colors.lightgray, fg = colors.yellow },
				c = { bg = colors.none, fg = colors.text_blue },
			},
			replace = {
				a = { bg = colors.red, fg = colors.black, gui = "bold" },
				b = { bg = colors.lightgray, fg = colors.red },
				c = { bg = colors.none, fg = colors.text_blue },
			},
			command = {
				a = { bg = colors.green, fg = colors.black, gui = "bold" },
				b = { bg = colors.lightgray, fg = colors.green },
				c = { bg = colors.none, fg = colors.text_blue },
			},
			inactive = {
				a = { bg = colors.darkgray, fg = colors.inactivegray, gui = "bold" },
				b = { bg = colors.darkgray, fg = colors.inactivegray },
				c = { bg = colors.none, fg = colors.inactivegray },
			},
		}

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
			return #clients > 0 and { fg = colors.green } or { fg = "#f7768e" }
		end

		require("lualine").setup({
			options = {
				icons_enabled = true,
				theme = custom_theme,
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
