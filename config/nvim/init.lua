vim.g.loaded_matchparen = 1
vim.g.loaded_gzip = 1
vim.g.loaded_tar = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_zip = 1
vim.g.loaded_zipPlugin = 1
vim.g.loaded_rrhelper = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_vimball = 1
vim.g.loaded_vimballPlugin = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrwSettings = 1
vim.g.loaded_netrwFileHandlers = 1

vim.g.is_posix = 1
vim.g.mapleader = ","
vim.g.maplocalleader = ","

local has_reltime = vim.fn.has("reltime") == 1
if has_reltime then
  vim.g.startuptime = vim.fn.reltime()
end

vim.api.nvim_create_augroup("vimrc", { clear = true })

require("config.options")
require("config.keymaps")
require("config.plugins")
require("config.autocmds")
require("config.legacy")
