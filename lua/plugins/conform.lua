return {
	{
		"stevearc/conform.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_format" },
				toml = { "taplo" },
				markdown = { "prettier" },
				css = { "prettier" },
				json = { "prettier_json" },
				jsonc = { "prettier_json" },
				c = { "clang_format" },
				cpp = { "clang_format" },
				sh = { "shfmt" },
			},

			format_on_save = {
				-- These options will be passed to conform.format()
				timeout_ms = 500,
				lsp_format = "fallback",
			},
			notify_no_formatters = true,
		},
	},
}
