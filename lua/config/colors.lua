-- colors.lua
local M = {}

local lualine_colors = {
	black = "#161616", -- base00
	white = "#ffffff", -- base06
	red = "#ee5396", -- base10
	green = "#1fad58", -- base13
	blue = "#3c72cf", -- base09
	cyan = "#3ddbd9", -- base08
	text_blue = "#a9b1d6",
	yellow = "#be95ff", -- base14
	purple = "#ff7eb6", -- base12
	orange = "#82cfff", -- base15
	gray = "#525252", -- base03 (blended)
	darkgray = "#262626", -- base01 (blended)
	lightgray = "#393939", -- base02 (blended)
	inactivegray = "#6f6f6f", -- base04 (blended)
	none = "none",
}

M.lualine_custom_theme = {
	normal = {
		a = { bg = lualine_colors.blue, fg = lualine_colors.black, gui = "bold" },
		b = { bg = lualine_colors.lightgray, fg = lualine_colors.blue },
		c = { bg = lualine_colors.none, fg = lualine_colors.text_blue },
	},
	insert = {
		a = { bg = lualine_colors.purple, fg = lualine_colors.black, gui = "bold" },
		b = { bg = lualine_colors.lightgray, fg = lualine_colors.purple },
		c = { bg = lualine_colors.none, fg = lualine_colors.text_blue },
	},
	visual = {
		a = { bg = lualine_colors.yellow, fg = lualine_colors.black, gui = "bold" },
		b = { bg = lualine_colors.lightgray, fg = lualine_colors.yellow },
		c = { bg = lualine_colors.none, fg = lualine_colors.text_blue },
	},
	replace = {
		a = { bg = lualine_colors.red, fg = lualine_colors.black, gui = "bold" },
		b = { bg = lualine_colors.lightgray, fg = lualine_colors.red },
		c = { bg = lualine_colors.none, fg = lualine_colors.text_blue },
	},
	command = {
		a = { bg = lualine_colors.green, fg = lualine_colors.black, gui = "bold" },
		b = { bg = lualine_colors.lightgray, fg = lualine_colors.green },
		c = { bg = lualine_colors.none, fg = lualine_colors.text_blue },
	},
	inactive = {
		a = { bg = lualine_colors.darkgray, fg = lualine_colors.inactivegray, gui = "bold" },
		b = { bg = lualine_colors.darkgray, fg = lualine_colors.inactivegray },
		c = { bg = lualine_colors.none, fg = lualine_colors.inactivegray },
	},
}

function M.setup(opts)
	opts = opts or {}
	M.use_custom_lualine_theme = opts.use_custom_lualine_theme ~= false
	local transparent = opts.transparent or false
	local scheme = opts.colorscheme or "tokyonight"
	local fallback_scheme = "habamax"

	-- Helper function to preserve other parameters while setting bg to none
	local function set_transparent(group)
		local hl = vim.api.nvim_get_hl(0, { name = group }) or {}
		local new_hl = vim.deepcopy(hl)
		---@diagnostic disable-next-line: assign-type-mismatch
		new_hl.bg = "none"
		---@diagnostic disable-next-line: param-type-mismatch
		vim.api.nvim_set_hl(0, group, new_hl)
	end

	-- load base colorscheme
	local status_ok, _ = pcall(vim.cmd.colorscheme, scheme)
	if not status_ok then
		vim.notify("Colorscheme " .. scheme .. " not found, falling back to " .. fallback_scheme, vim.log.levels.WARN)
		vim.cmd.colorscheme(fallback_scheme)
	end

	-- Apply REGULAR colors (always applied)
	vim.api.nvim_set_hl(0, "Cursor", { fg = "#adbcff" })

	-- Current line numbers
	vim.api.nvim_set_hl(0, "LineNr", { fg = "#e5c07b" })
	-- If using relative numbers
	vim.api.nvim_set_hl(0, "LineNrAbove", { fg = "#adbcff" })
	vim.api.nvim_set_hl(0, "LineNrBelow", { fg = "#adbcff" })

	vim.api.nvim_set_hl(0, "TodoHeadingHL", { fg = "#3c72cf", bold = true })
	vim.api.nvim_set_hl(0, "TodoStatHL", { fg = "#adbcff" })
	vim.api.nvim_set_hl(0, "TodoListHL", { fg = "#adbcff", italic = true })

	vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { fg = "#e5c07b" })

	-- Apply TRANSPARENT colors (only if transparent = true)
	if transparent then
		-- Make main and floating windows transparent
		set_transparent("Normal")
		set_transparent("EndOfBuffer")
		set_transparent("NormalNC")
		set_transparent("NormalFloat")
		set_transparent("FloatBorder")
		set_transparent("FloatTitle")
		set_transparent("SignColumn")
		set_transparent("Pmenu")

		-- make virtual diagnostics background transparent
		set_transparent("DiagnosticVirtualTextHint")
		set_transparent("DiagnosticVirtualTextError")
		set_transparent("DiagnosticVirtualTextInfo")
		set_transparent("DiagnosticVirtualTextWarn")
		set_transparent("DiagnosticVirtualText")

		-- set transparency for BlinkCmp
		set_transparent("BlinkCmpMenu")
		set_transparent("BlinkCmpMenuBorder")
		set_transparent("BlinkCmpDocBorder")
		set_transparent("BlinkCmpDoc")
		set_transparent("BlinkCmpSignatureHelpBorder")

		-- set transparency for Statusline
		set_transparent("StatusLine")
		set_transparent("StatusLineNC")
		set_transparent("lualine_transparent")

		-- set transparency for Telescope
		set_transparent("TelescopeBorder")
		set_transparent("TelescopeNormal")
		set_transparent("TelescopePromptTitle")
		set_transparent("TelescopePromptBorder")
		set_transparent("TelescopePromptNormal")
		set_transparent("TelescopePromptPrefix")
		set_transparent("TelescopeResultsTitle")

		-- set transparency for noice
		set_transparent("NoicePopupmenu")
		set_transparent("NoiceVirtualText")

		-- set transparency for notify
		vim.api.nvim_set_hl(0, "NotifyBackground", { bg = "#000000" })
		set_transparent("NotifyDEBUGBody")
		set_transparent("NotifyDEBUGBorder")
		set_transparent("NotifyERRORBody")
		set_transparent("NotifyERRORBorder")
		set_transparent("NotifyINFOBody")
		set_transparent("NotifyINFOBorder")
		set_transparent("NotifyTRACEBody")
		set_transparent("NotifyTRACEBorder")
		set_transparent("NotifyWARNBody")
		set_transparent("NotifyWARNBorder")
		set_transparent("WhichKeyNormal")
	end
end

return M
