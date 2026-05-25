return {
	{
		"nvim-treesitter/nvim-treesitter",
		event = { "BufReadPost", "BufNewFile" },
		cmd = { "TSInstall", "TSBufEnable", "TSModuleInfo" },
		build = ":TSUpdate",
		branch = "main", -- Using the new main branch
		dependencies = {
			"nvim-treesitter/nvim-treesitter-textobjects",
		},
		config = function()
			local ts = require("nvim-treesitter")

			-- 1. Install parsers manually instead of ensure_installed
			ts.install({
				"lua",
				"vim",
				"vimdoc",
				"python",
				"javascript",
				"html",
				"css",
				"json",
				"markdown",
				"bash",
				"query", -- Good to have for textobjects/custom queries
			})

			-- 2. Setup Highlighting using Neovim's built-in API
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					local bufnr = args.buf
					local lang = vim.treesitter.language.get_lang(vim.bo[bufnr].filetype)
					if lang then
						pcall(vim.treesitter.start, bufnr, lang)
					end
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		lazy = true,
		init = function()
			-- Disable entire built-in ftplugin mappings to avoid conflicts (recommended by main branch)
			vim.g.no_plugin_maps = true
		end,
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = {
					-- Automatically jump forward to textobj, similar to targets.vim
					lookahead = true,

					-- You can choose the select mode (default is charwise 'v')
					selection_modes = {
						["@parameter.outer"] = "v", -- charwise
						["@function.outer"] = "V", -- linewise
						["@class.outer"] = "<c-v>", -- blockwise
					},

					include_surrounding_whitespace = true,
				},
			})

			-- Set up keymaps manually as required by the main branch
			local select = require("nvim-treesitter-textobjects.select")
			local function map(mode, lhs, query, query_group, desc)
				vim.keymap.set(mode, lhs, function()
					select.select_textobject(query, query_group)
				end, { desc = desc })
			end

			map({ "x", "o" }, "af", "@function.outer", "textobjects", "Select outer part of a function")
			map({ "x", "o" }, "if", "@function.inner", "textobjects", "Select inner part of a function")
			map({ "x", "o" }, "ac", "@class.outer", "textobjects", "Select outer part of a class")
			map({ "x", "o" }, "ic", "@class.inner", "textobjects", "Select inner part of a class region")
			map({ "x", "o" }, "as", "@local.scope", "locals", "Select language scope")
		end,
	},
}
