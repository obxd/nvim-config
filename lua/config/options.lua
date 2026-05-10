local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.shiftround = true
opt.expandtab = true
opt.smartindent = true

opt.wrap = false
opt.linebreak = true

opt.undofile = true
opt.swapfile = false
opt.backup = false

opt.updatetime = 250
opt.timeoutlen = 300

opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"

opt.clipboard = "unnamedplus"

opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true

opt.scrolloff = 8
opt.sidescrolloff = 8

opt.completeopt = "menu,menuone,noselect"

opt.pumheight = 10

opt.list = true
opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }

opt.mouse = "a"

opt.virtualedit = "block"

opt.inccommand = "split"

opt.confirm = true

opt.laststatus = 3
opt.showmode = false
