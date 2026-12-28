vim.pack.add({ "https://github.com/zk-org/zk-nvim" })

local notebook = vim.fn.expand("~/Notes")
vim.env.ZK_NOTEBOOK_DIR = vim.env.ZK_NOTEBOOK_DIR or notebook

require("zk").setup({
	picker = "telescope",
	lsp = {
		config = { name = "zk", cmd = { "zk", "lsp" }, filetypes = { "markdown" } },
		auto_attach = { enabled = true },
	},
})

local zk = require("zk")
local dir = function(sub) return notebook .. "/" .. sub end
local map = function(lhs, rhs, desc, mode)
	vim.keymap.set(mode or "n", lhs, rhs, { desc = "zk: " .. desc })
end
local ask = function(prompt, fn)
	vim.ui.input({ prompt = prompt }, function(s) if s and s ~= "" then fn(s) end end)
end

-- indexing: refresh the index when nvim starts and whenever a note is saved,
-- so pickers/tags/backlinks always see edits made outside nvim too
-- (uses the CLI asynchronously so it never blocks or attaches LSP to random buffers)
local index = function(force)
	local cmd = { "zk", "index", "--notebook-dir", notebook, "--no-input" }
	table.insert(cmd, force and "--force" or "--quiet")
	vim.system(cmd, { text = true }, function(res)
		if not force then return end
		vim.schedule(function()
			local ok = res.code == 0
			vim.notify(ok and vim.trim(res.stdout) or res.stderr, ok and vim.log.levels.INFO or vim.log.levels.ERROR,
				{ title = "zk index" })
		end)
	end)
end
local group = vim.api.nvim_create_augroup("zk_index", { clear = true })
vim.api.nvim_create_autocmd("VimEnter", { group = group, callback = function() index(false) end })
vim.api.nvim_create_autocmd("BufWritePost", {
	group = group,
	pattern = notebook .. "/*.md",
	callback = function() index(false) end,
})
map("<leader>zx", function() index(true) end, "force re-index")

-- capture
map("<leader>zd", function() zk.new({ dir = dir("journal") }) end, "today's journal")
map("<leader>zi", function() ask("Idea: ", function(t) zk.new({ dir = dir("inbox"), title = t }) end) end, "idea → inbox")
map("<leader>zn", function() ask("Note: ", function(t) zk.new({ dir = dir("notes"), title = t }) end) end, "new note")
map("<leader>za", function()
	ask("Article: ", function(t) zk.new({ dir = dir("notes"), title = t, template = "article.md" }) end)
end, "article note")

-- find
map("<leader>zf", function() zk.edit({ sort = { "modified" } }, { title = "Notes" }) end, "find notes")
map("<leader>zg", function()
	ask("Search: ", function(q) zk.edit({ match = { q } }, { title = "Search: " .. q }) end)
end, "full-text search")
map("<leader>zt", "<cmd>ZkTags<cr>", "browse tags")
map("<leader>zj", function() zk.edit({ hrefs = { dir("journal") }, sort = { "created" } }, { title = "Journal" }) end, "journal entries")
map("<leader>zI", function() zk.edit({ hrefs = { dir("inbox") }, sort = { "created" } }, { title = "Inbox" }) end, "review inbox")

-- links (inside a note)
map("<leader>zb", "<cmd>ZkBacklinks<cr>", "backlinks")
map("<leader>zl", "<cmd>ZkLinks<cr>", "outgoing links")
map("<leader>zk", "<cmd>ZkInsertLink<cr>", "insert link")
map("<leader>zk", ":'<,'>ZkInsertLinkAtSelection<cr>", "link selection", "v")
map("<leader>zn", ":'<,'>ZkNewFromTitleSelection { dir = '" .. dir("notes") .. "' }<cr>", "note from selection", "v")
