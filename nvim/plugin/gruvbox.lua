vim.pack.add({
	'https://github.com/ellisonleao/gruvbox.nvim',
	'https://github.com/bakageddy/classic.nvim',
})

local gruvbox = require 'gruvbox'
local classic = require 'classic'
gruvbox.setup {
	terminal_colors = false,
	invert_selection = true,
	invert_tabline = true,
	contrast = "hard",
	italic = {
		strings = false,
		emphasis = false,
		comments = false,
		operators = false,
		folds = false,
	},
	dim_inactive = false,
	transparent_mode = false,
	palette_overrides = {
		-- dark0_hard = "#000000",
		-- red = "#ff5f5f",
		-- bright_red = "#ff5f5f",
		light1 = "#d4be98",
		light0 = "#d4be98",
	},
	overrides = {
		TelescopePromptTitle = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.bright_orange },
		TelescopeTitle = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.bright_aqua },
		TelescopePreviewTitle = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.bright_yellow },
		TelescopePreviewBorder = { fg = gruvbox.palette.bright_yellow },
		TelescopeTitleBorder = { fg = gruvbox.palette.bright_aqua },
		TelescopePromptBorder = { fg = gruvbox.palette.bright_orange },
		FloatBorder = { bg = gruvbox.palette.dark0_hard },
		SignColumn = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.dark0_hard },
		["@punctuation.bracket"] = { fg = gruvbox.palette.bright_orange },
		["@module"] = { fg = gruvbox.palette.bright_aqua },
		["@namespace"] = { link = "@module" },
		["@keyword"] = { fg = gruvbox.palette.bright_red, italic = true },
		IndentLine = { link = "Comment", bold = true },
		IndentLineCurrent = { fg = gruvbox.palette.light1 },
		["@keyword.type"] = { link = "Structure" },
		["@type.builtin"] = { link = "Special" },
		TabLineFill = { link = "Normal" },
		MiniTablineVisible = { link = "Normal" },
		MiniTablineHidden = { link = "Normal" },
		DiffText = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.light0 },
		DiffAdd = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.bright_green },
		DiffChange = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.bright_yellow },
		DiffDelete = { fg = gruvbox.palette.dark0_hard, bg = gruvbox.palette.bright_red },
		-- markdown headings, org-mode style: colour per level, no background
		RenderMarkdownH1 = { fg = gruvbox.palette.bright_orange, bold = true, underline = true },
		RenderMarkdownH2 = { fg = gruvbox.palette.bright_yellow, bold = true },
		RenderMarkdownH3 = { fg = gruvbox.palette.bright_green, bold = true },
		RenderMarkdownH4 = { fg = gruvbox.palette.bright_aqua, bold = true },
		RenderMarkdownH5 = { fg = gruvbox.palette.bright_blue, bold = true },
		RenderMarkdownH6 = { fg = gruvbox.palette.bright_purple, bold = true },
	}
}

classic.setup({})

-- vim.cmd.colorscheme [[classic]]
vim.cmd.colorscheme [[gruvbox]]
