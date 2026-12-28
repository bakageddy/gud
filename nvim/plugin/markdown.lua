vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })

-- renders headings, lists, checkboxes, tables, code blocks and links in the buffer;
-- raw markdown shows again on the line under the cursor (and in insert mode)
require("render-markdown").setup({
	file_types = { "markdown" },
	completions = { lsp = { enabled = true } },
	-- org-mode style: no background bars, just coloured bold text + org bullets
	-- (colours: RenderMarkdownH1..H6 in plugin/gruvbox.lua)
	heading = {
		sign = false,
		position = "inline",
		icons = { "◉ ", "○ ", "✸ ", "✿ ", "◆ ", "◇ " },
		backgrounds = {},
		width = "block",
	},
	bullet = { icons = { "•", "◦", "▸", "▹" } },
	code = { sign = false, width = "block", right_pad = 1 },
})

vim.keymap.set("n", "<leader>zr", "<cmd>RenderMarkdown toggle<cr>", { desc = "zk: toggle rendered markdown" })
