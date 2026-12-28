-- prose-friendly settings for markdown (notes, journal, READMEs)
local o = vim.opt_local
o.wrap = true
o.linebreak = true       -- wrap at word boundaries
o.breakindent = true     -- wrapped lines keep list indentation
o.spell = true
o.spelllang = "en"
o.conceallevel = 2       -- hide link URLs / markup (render-markdown draws them)
o.colorcolumn = ""
o.textwidth = 0

-- move by screen line on wrapped text (counts like 5j still jump real lines)
local map = function(lhs, rhs) vim.keymap.set({ "n", "x" }, lhs, rhs, { buffer = true, expr = true }) end
map("j", "v:count ? 'j' : 'gj'")
map("k", "v:count ? 'k' : 'gk'")

-- quick fix for the word under cursor: first spelling suggestion
vim.keymap.set("n", "<leader>zs", "1z=", { buffer = true, desc = "Fix spelling (first suggestion)" })
