-- telescope-fzf-native is a C extension: build it on install/update
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
			vim.system({ "make" }, { cwd = ev.data.path }):wait()
		end
	end
})

vim.pack.add({
	'https://github.com/nvim-telescope/telescope.nvim',
	'https://github.com/nvim-telescope/telescope-file-browser.nvim',
	'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
})

local telescope = require('telescope')
local builtin = require("telescope.builtin")

telescope.setup {
	extensions = {
		fzf = {
			fuzzy = true,
			override_generic_sorter = true,
			override_file_sorter = true,
			case_mode = "smart_case",
		},
		file_browser = {
			theme = "ivy",
		}
	},
	pickers = {
		live_grep = {
			theme = "ivy"
		}
	}
}

if not pcall(telescope.load_extension, 'fzf') then
	vim.notify("telescope-fzf-native not built: run `make` in its plugin dir", vim.log.levels.WARN)
end
telescope.load_extension('file_browser')

vim.keymap.set("n", "<LEADER>tf", function() builtin.find_files({ hidden = true }) end, { desc = "Find files" })
vim.keymap.set("n", "<LEADER>tn", function() builtin.find_files({ cwd = "~/.config", hidden = true, no_ignore = false }) end,
	{ desc = "Find in ~/.config" })
vim.keymap.set("n", "<LEADER>tg", function() builtin.live_grep() end, { desc = "Live grep" })
vim.keymap.set("n", "<LEADER>tz", function() builtin.current_buffer_fuzzy_find() end, { desc = "Fuzzy find in buffer" })
vim.keymap.set("n", "<LEADER>tb", function() builtin.buffers() end, { desc = "Buffers" })
vim.keymap.set("n", "<LEADER>tc", function() builtin.colorscheme() end, { desc = "Colorschemes" })
vim.keymap.set("n", "<LEADER>tx", function() telescope.extensions.file_browser.file_browser() end, { desc = "File browser" })
vim.keymap.set("n", "<LEADER>to", function() builtin.oldfiles() end, { desc = "Recent files" })
