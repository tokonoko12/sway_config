-- Initialisation
vim.cmd([[set mouse=]])
vim.cmd([[set noswapfile]])
vim.cmd([[hi @lsp.type.number gui=italic]])

-- Packages
vim.pack.add({
	-- Colorscheme
	{ src = "https://github.com/projekt0n/github-nvim-theme"},

	-- File Explorer
	{ src = "https://github.com/stevearc/oil.nvim" },

	-- Icons
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },

	-- Treesitter
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", build = ':TSUpdate'},

	-- LspConfig
	{ src = "https://github.com/neovim/nvim-lspconfig" },

	-- Telescope Dependency Planery
	{ src = "https://github.com/nvim-lua/plenary.nvim" },

	-- Telescope
	{ src = "https://github.com/nvim-telescope/telescope.nvim"}
})

-- Setting Leader Key(Space)
vim.g.mapleader = " "

-- Options
vim.opt.winborder = "rounded"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 2
vim.opt.showtabline = 2
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.cursorcolumn = false
vim.opt.ignorecase = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.undofile = true
vim.opt.number = true
vim.opt.laststatus = 2
vim.o.updatetime = 250

-- Set ColorScheme
vim.cmd('colorscheme github_dark_default')

-- Make Background Transparent
vim.cmd [[
  hi Normal guibg=NONE ctermbg=NONE
  hi NormalNC guibg=NONE ctermbg=NONE
  hi EndOfBuffer guibg=NONE ctermbg=NONE
  hi SignColumn guibg=NONE
  hi VertSplit guibg=NONE
]]

-- Higlight StatusLine If On Focus
vim.api.nvim_set_hl(0, "StatusLine", {
  bg = "#fcba03",
  fg = "#000000",
  bold = true,
})

-- Inactive statusline (dim)
vim.api.nvim_set_hl(0, "StatusLineNC", {
  bg = "#2a2a2a",
  fg = "#888888",
})

-- Lsp Setup
vim.lsp.enable({
  "pyright",
  "lua_ls",
  "gopls",
})
vim.diagnostic.enable()

-- Oil Nvim Setup
require("oil").setup(
  {
	float = {
	  max_height = 0.7,
	  max_width = 0.7,
	}
  }
)

-- Treesitter Setup
require'nvim-treesitter'.install { 'rust', 'javascript', 'lua', 'python', 'c', 'go'}
require("nvim-treesitter").setup {}
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'rust', 'javascript', 'c', 'go', 'lua' },
  callback = function()
	-- syntax highlighting, provided by Neovim
	vim.treesitter.start()
	-- folds, provided by Neovim
	-- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
	-- vim.wo.foldmethod = 'expr'
	-- -- indentation, provided by nvim-treesitter
	-- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- Keybinds
vim.keymap.set("n", "<leader>w", "<C-w>c") -- close pane
vim.keymap.set("n", "<leader>bw", ":bd<CR>") -- close buffer
vim.keymap.set("n", "<leader>f", ":Oil --float<CR>") -- Open File Explorer

-- Disable Arrow navigation in all modes
for _, mode in ipairs({ "n", "i", "v", "c" }) do
  vim.keymap.set(mode, "<Up>", "<Nop>")
  vim.keymap.set(mode, "<Down>", "<Nop>")
  vim.keymap.set(mode, "<Left>", "<Nop>")
  vim.keymap.set(mode, "<Right>", "<Nop>")
end

-- Telescope Bindings
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files) -- Find Files
vim.keymap.set('n', '<leader>fg', builtin.live_grep) -- Grep Search
vim.keymap.set('n', '<leader>bb', builtin.buffers) -- Buffer List

-- LSP Related Keybinds
vim.keymap.set("n", "<leader>ld", vim.lsp.buf.definition)
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.references)
vim.keymap.set("n", "<leader>lp", vim.diagnostic.goto_prev)
vim.keymap.set("n", "<leader>ln", vim.diagnostic.goto_next)

-- Navigating panels
vim.keymap.set("n", "<leader>h", "<C-w>h") -- Left
vim.keymap.set("n", "<leader>j", "<C-w>j") -- Down
vim.keymap.set("n", "<leader>k", "<C-w>k") -- Up
vim.keymap.set("n", "<leader>l", "<C-w>l") -- Right

-- Resize the Pane
vim.keymap.set("n", "<leader>i", ":resize +5<CR>") -- Increase Size
vim.keymap.set("n", "<leader>d", ":resize -5<CR>") -- Decrease Size


-- Events

-- Highlight on Yanking
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 100})
  end,
})

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      border = "rounded",
      source = "always",
      prefix = "",
    })
  end,
})
