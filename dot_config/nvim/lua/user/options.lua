local o = vim.opt
local g = vim.g

-- Leader
g.mapleader = " "
g.maplocalleader = " "

-- General options
o.clipboard = "unnamedplus" -- Use the system clipboard
o.swapfile = false -- Disable swap files
o.writebackup = false -- Do not create a backup before overwriting a file
o.undofile = true -- Enable persistent undo between sessions
o.wrap = true -- Wrap lines at the end of the screen
o.linebreak = true -- Wrap long lines at characters in 'breakat'
o.breakindent = true -- Indent wrapped lines
o.showbreak = "↳ " -- Shown at the start of wrapped lines

-- Performance
o.updatetime = 200 -- Faster CursorHold events
o.timeoutlen = 300 -- Faster key sequence completion

-- Indentation and whitespace
o.expandtab = true -- Convert tabs to spaces
o.shiftwidth = 3 -- Number of spaces inserted for indentation
o.tabstop = 3 -- Number of spaces a tab counts for
o.softtabstop = 3 -- Number of spaces in a tab when editing

-- UI options
o.cursorline = true -- Highlight the line under the cursor
o.number = true -- Show line numbers
o.numberwidth = 2 -- Minimum width for line numbers
o.signcolumn = "yes" -- Always show the sign column
o.showmode = false -- Do not show the current mode in the command line
o.laststatus = 3 -- Global statusline always on
o.colorcolumn = "80" -- PEP8 like character limit vertical bar.
o.whichwrap:append "<>[]hl" -- Move to the next line when the cursor reaches the end of the line
o.winblend = 10 -- Make floating windows slightly transparent
o.sidescrolloff = 8 -- Keep 8 columns left/right of cursor
o.winborder = "rounded" -- Default border for floating windows (LSP floats, etc.)
o.splitbelow = true -- Open horizontal splits below
o.splitright = true -- Open vertical splits right
o.splitkeep = "screen" -- Reduce scroll during window split
o.wildmode = "noselect"

-- Folding (treesitter, everything open by default)
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldtext = ""
o.foldlevel = 99

-- Search options
o.ignorecase = true -- Ignore case when searching
o.smartcase = true -- Case sensitive if uppercase letters are used
o.hlsearch = false -- Do not highlight all search matches
o.inccommand = "split" -- Live preview of substitute commands

-- OSC 52 only over SSH, local paste through it is slow or unsupported
if vim.env.SSH_TTY then
	g.clipboard = "osc52"
end

-- Disable some default providers
g.loaded_node_provider = 0
g.loaded_python3_provider = 0
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
