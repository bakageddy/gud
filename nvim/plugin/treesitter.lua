-- build hook must exist before vim.pack.add so it also fires on first install
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'nvim-treesitter' and (kind == 'update' or kind == 'install') then
			if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
			vim.cmd("TSUpdate")
		end
	end
})

vim.pack.add({
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter',             version = 'main' },
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects', version = 'main' },
})

-- parsers (async; already-installed ones are skipped)
require('nvim-treesitter').install({
	"hurl", "yaml", "typescript", "html", "css", "svelte", "python", "java", "rust", "go",
	"c", "cpp", "lua", "vim", "vimdoc", "query", "sql", "markdown", "markdown_inline", "bash",
})

-- highlight + indent for any filetype that has a parser
vim.api.nvim_create_autocmd('FileType', {
	group = vim.api.nvim_create_augroup("ts_start", { clear = true }),
	callback = function(ev)
		if pcall(vim.treesitter.start, ev.buf) then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end
})

-- incremental selection: built into nvim (v_an / v_in), just bound to the old keys
vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Start node selection" })
vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Expand to parent node" })
vim.keymap.set("x", "<M-space>", "in", { remap = true, desc = "Shrink to child node" })

-- textobjects
require("nvim-treesitter-textobjects").setup({
	select = { lookahead = true },
	move = { set_jumps = true },
})

local select = require("nvim-treesitter-textobjects.select")
for keys, obj in pairs({
	aa = "@parameter.outer", ia = "@parameter.inner",
	af = "@function.outer", ["if"] = "@function.inner",
	ac = "@class.outer", ic = "@class.inner",
}) do
	vim.keymap.set({ "x", "o" }, keys, function() select.select_textobject(obj, "textobjects") end, { desc = obj })
end

local move = require("nvim-treesitter-textobjects.move")
for fn, maps in pairs({
	goto_next_start = { ["]m"] = "@function.outer", ["]]"] = "@class.outer" },
	goto_next_end = { ["]M"] = "@function.outer", ["]["] = "@class.outer" },
	goto_previous_start = { ["[m"] = "@function.outer", ["[["] = "@class.outer" },
	goto_previous_end = { ["[M"] = "@function.outer", ["[]"] = "@class.outer" },
}) do
	for keys, obj in pairs(maps) do
		vim.keymap.set({ "n", "x", "o" }, keys, function() move[fn](obj, "textobjects") end, { desc = fn .. " " .. obj })
	end
end

local swap = require("nvim-treesitter-textobjects.swap")
vim.keymap.set("n", "<leader>a", function() swap.swap_next("@parameter.inner") end, { desc = "Swap param with next" })
vim.keymap.set("n", "<leader>A", function() swap.swap_previous("@parameter.inner") end, { desc = "Swap param with prev" })
