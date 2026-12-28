vim.pack.add({ 'https://github.com/nvim-mini/mini.nvim' })

local _ = require 'mini.tabline'.setup()
local _ = require 'mini.icons'.setup()
-- stand in for nvim-web-devicons, so neo-tree/telescope/lualine/diffview still get icons
MiniIcons.mock_nvim_web_devicons()
local _ = require 'mini.comment'.setup()
local _ = require 'mini.pairs'.setup()
local _ = require 'mini.git'.setup()
local _ = require 'mini.diff'.setup {
	view = {
		signs = {
			add = "+",
			change = "|",
			delete = "-",
		}
	}
}

local _ = require 'mini.starter'.setup {
	header = [[                                                                                
=================     ===============     ===============   ========  ======== 
\\ . . . . . . .\\   //. . . . . . .\\   //. . . . . . .\\  \\. . .\\// . . // 
||. . ._____. . .|| ||. . ._____. . .|| ||. . ._____. . .|| || . . .\/ . . .|| 
|| . .||   ||. . || || . .||   ||. . || || . .||   ||. . || ||. . . . . . . || 
||. . ||   || . .|| ||. . ||   || . .|| ||. . ||   || . .|| || . | . . . . .|| 
|| . .||   ||. _-|| ||-_ .||   ||. . || || . .||   ||. _-|| ||-_.|\ . . . . || 
||. . ||   ||-'  || ||  `-||   || . .|| ||. . ||   ||-'  || ||  `|\_ . .|. .|| 
|| . _||   ||    || ||    ||   ||_ . || || . _||   ||    || ||   |\ `-_/| . || 
||_-' ||  .|/    || ||    \|.  || `-_|| ||_-' ||  .|/    || ||   | \  / |-_.|| 
||    ||_-'      || ||      `-_||    || ||    ||_-'      || ||   | \  / |  `|| 
||    `'         || ||         `'    || ||    `'         || ||   | \  / |   || 
||            .===' `===.         .==='.`===.         .===' /==. |  \/  |   || 
||         .=='   \_|-_ `===. .==='   _|_   `===. .===' _-|/   `==  \/  |   || 
||      .=='    _-'    `-_  `='    _-'   `-_    `='  _-'   `-_  /|  \/  |   || 
||   .=='    _-'          `-__\._-'         `-_./__-'         `' |. /|  |   || 
||.=='    _-'                                                     `' |  /==.|| 
=='    _-'                                                            \/   `== 
\   _-'                                                                `-_   / 
 `''                                                                      ``'  
                                                                               ]],

	items = nil,
	footer = "",
}

local _ = require 'mini.indentscope'.setup {
	draw = { delay = 0, animation = function()
		return 0
	end }
}

-- popup listing the next possible keys after a prefix (<leader>, g, z, <C-w>, ...)
local miniclue = require 'mini.clue'
miniclue.setup {
	triggers = {
		{ mode = 'n', keys = '<Leader>' }, { mode = 'x', keys = '<Leader>' },
		{ mode = 'n', keys = 'g' },        { mode = 'x', keys = 'g' },
		{ mode = 'n', keys = 'z' },        { mode = 'x', keys = 'z' },
		{ mode = 'n', keys = '[' },        { mode = 'n', keys = ']' },
		{ mode = 'n', keys = "'" },        { mode = 'n', keys = '`' },
		{ mode = 'n', keys = '"' },        { mode = 'x', keys = '"' },
		{ mode = 'i', keys = '<C-r>' },    { mode = 'c', keys = '<C-r>' },
		{ mode = 'n', keys = '<C-w>' },
	},
	clues = {
		{ mode = 'n', keys = '<Leader>z', desc = '+zk notes' },
		{ mode = 'x', keys = '<Leader>z', desc = '+zk notes' },
		{ mode = 'n', keys = '<Leader>t', desc = '+telescope' },
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
	window = { delay = 300 },
}
