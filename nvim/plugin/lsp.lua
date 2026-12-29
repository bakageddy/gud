vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/L3MON4D3/LuaSnip",
	"https://github.com/folke/lazydev.nvim",
	"https://github.com/stevearc/conform.nvim",
})

-- local lspconfig = require("lspconfig")
local cmp = require("blink.cmp")
-- local lsp_capibilities = cmp.get_lsp_capabilities()
local _ = require("lazydev").setup()

-- formatting: external formatters per filetype, LSP formatting as fallback.
-- markdown prose is left alone; "injected" formats only the fenced code blocks
-- (```sql, ```json, ...) using the formatter for that block's language.
local conform = require("conform")
conform.setup({
	formatters_by_ft = {
		sql = { "sql_formatter" },
		javascript = { "prettierd" },
		typescript = { "prettierd" },
		javascriptreact = { "prettierd" },
		typescriptreact = { "prettierd" },
		svelte = { "prettierd" },
		html = { "prettierd" },
		css = { "prettierd" },
		json = { "prettierd" },
		yaml = { "prettierd" },
		markdown = { "prettierd" },
	},
	default_format_opts = { lsp_format = "fallback" },
})
vim.keymap.set({ "n", "x" }, "<leader>ff", function() conform.format({ async = true }) end, { desc = "Format buffer" })


cmp.setup({
	keymap = {
		preset = 'none',
		['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
		['<C-y>'] = { 'select_and_accept' },
		['<C-n>'] = { 'select_next', 'fallback' },
		['<C-p>'] = { 'select_prev', 'fallback' },
		['<C-d>'] = { 'snippet_forward', 'fallback' },
		['<C-s>'] = { 'snippet_backward', 'fallback' },
		['K'] = { 'show_signature', 'fallback' },
	},
	appearance = {
		nerd_font_variant = 'mono',
	},
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 500 }
	},
	sources = {
		default = { 'lsp', 'buffer', 'path', 'snippets', 'omni' }
	},
	snippets = {
		preset = 'luasnip'
	},
	fuzzy = {
		implementation = 'prefer_rust_with_warning'
	}
})

require("mason").setup()
require("mason-lspconfig").setup({
	automatic_enable = true,
	ensure_installed = {
		"jdtls",
		"rust_analyzer",
		"lua_ls",
	},
});
-- automatic_enable calls vim.lsp.enable() for every installed server, and
-- blink.cmp adds its completion capabilities to all servers by itself.
-- Per-server settings go in vim.lsp.config, e.g.:
-- vim.lsp.config("lua_ls", { settings = { Lua = { ... } } })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client ~= nil then
			client.server_capabilities.semanticTokensProvider = nil
		end
		-- if client.supports_method('textDocument/completion') then
		-- 	vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		-- end
		local opts = { buffer = args.buf, remap = false }
		vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
		vim.keymap.set("n", "gr", function() vim.lsp.buf.references() end, opts)
		vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
		vim.keymap.set("n", "<leader>ss", function() vim.lsp.buf.workspace_symbol() end, opts)
		vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
		vim.keymap.set("n", "<leader>ca", function() vim.lsp.buf.code_action() end, opts)
		vim.keymap.set("n", "<leader>rn", function() vim.lsp.buf.rename() end, opts)
		vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
	end
})

vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = 'E',
			[vim.diagnostic.severity.WARN] = 'W',
			[vim.diagnostic.severity.HINT] = 'H',
			[vim.diagnostic.severity.INFO] = 'I',
		},
	},
})
