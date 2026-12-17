local opt = vim.opt

vim.cmd("scriptencoding utf-8")

if vim.fn.has("win32") == 1 then
  vim.env.MYVIMDIR = vim.fn.expand("~/vimfiles")
else
  vim.env.MYVIMDIR = vim.fn.expand("~/.vim")
end

opt.encoding = "utf-8"
opt.fileencodings = {
  "ucs-bom",
  "utf-8",
  "iso-2022-jp",
  "euc-jp",
  "cp932",
  "utf-16le",
  "utf-16",
  "default",
  "latin1",
  "utf-8",
}
opt.autoread = true
opt.backspace = { "indent", "eol", "start" }
opt.backupcopy = "yes"
opt.belloff = "all"
opt.colorcolumn = "100"
opt.cmdheight = 2
opt.completeopt = { "menuone", "noinsert", "noselect" }
opt.diffopt:append({ "internal", "filler", "iblank", "closeoff", "algorithm:histogram", "indent-heuristic" })
opt.display = "lastline"
opt.expandtab = true
opt.fileformat = "unix"
opt.foldmethod = "marker"
opt.helplang = { "ja", "en" }
opt.hidden = true
opt.hlsearch = true
opt.ignorecase = true
opt.incsearch = true
opt.isfname:remove("=")
opt.laststatus = 2
opt.lazyredraw = true
opt.list = true
opt.listchars = {
  tab = "»-",
  eol = " ",
  extends = "»",
  precedes = "«",
  nbsp = "%",
  trail = "-",
}
opt.autoindent = false
opt.backup = false
opt.writebackup = false
opt.fixeol = false
opt.joinspaces = false
opt.equalalways = false
opt.showmode = false
opt.smartindent = false
opt.startofline = false
opt.swapfile = false
opt.visualbell = false
opt.wrap = false
opt.maxmempattern = 200000
opt.nrformats:remove("octal")
opt.nrformats:append("unsigned")
opt.pumheight = 10
opt.scrolloff = 9999
opt.shiftround = true
opt.shiftwidth = 2
opt.shortmess = "atTOIc"
opt.showtabline = 0
opt.signcolumn = "yes"
opt.smartcase = true
opt.softtabstop = 2
opt.splitbelow = true
opt.splitright = true
opt.switchbuf = "useopen"
opt.synmaxcol = 512
opt.tabstop = 2
opt.tags = "./tags;"
opt.title = true
opt.ttimeout = true
opt.ttimeoutlen = 100
opt.updatetime = 50
opt.whichwrap = "b,s,[,],<,>"
opt.wildmenu = true
opt.wildmode = { "full" }
opt.wildoptions = { "fuzzy", "pum" }
opt.termguicolors = vim.fn.has("termguicolors") == 1

if vim.fn.has("conceal") == 1 then
  opt.conceallevel = 2
  opt.concealcursor = "i"
end

if vim.fn.exists("+breakindent") == 1 then
  opt.breakindent = true
  opt.breakindentopt = "sbr"
  opt.showbreak = "<"
end

if vim.env.TMUX and vim.env.TMUX ~= "" and vim.fn.exists("&t_8f") == 1 then
  vim.opt.t_8f = [[\<Esc>[38:2:%lu:%lu:%lum]]
  vim.opt.t_8b = [[\<Esc>[48:2:%lu:%lu:%lum]]
end
