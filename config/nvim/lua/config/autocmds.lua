local api = vim.api

local vimrc = api.nvim_create_augroup("vimrc", { clear = true })
local startup = api.nvim_create_augroup("vimrc-startuptime", { clear = true })
local concourse = api.nvim_create_augroup("concourse-pipeline-yaml", { clear = true })
local manifest = api.nvim_create_augroup("manifest-yaml", { clear = true })
local ansible = api.nvim_create_augroup("ansible-yaml", { clear = true })
local hierr = api.nvim_create_augroup("hierr", { clear = true })
local tab = api.nvim_create_augroup("tab", { clear = true })
local pluginstall = api.nvim_create_augroup("pluginstall", { clear = true })
local paste = api.nvim_create_augroup("paste", { clear = true })

vim.filetype.add({
  filename = {
    [".envrc"] = "sh",
    ["terraform.tfvars"] = "terraform-vars",
  },
  extension = {
    nomad = "hcl",
  },
})

if vim.g.startuptime ~= nil then
  api.nvim_create_autocmd("VimEnter", {
    group = startup,
    callback = function()
      vim.g.startuptime = vim.fn.reltime(vim.g.startuptime)
      vim.cmd("redraw")
      vim.api.nvim_echo({ { "startuptime: " .. vim.fn.reltimestr(vim.g.startuptime) } }, false, {})
    end,
  })
end

api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  group = concourse,
  pattern = { "**/pipeline-*.yml", "**/pipeline.yml" },
  callback = function()
    vim.bo.filetype = "concourse-pipeline-yaml"
    vim.bo.syntax = "yaml"
  end,
})

api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  group = manifest,
  pattern = "**/*manifest*.yml",
  callback = function()
    vim.bo.filetype = "manifest-yaml"
    vim.bo.syntax = "yaml"
  end,
})

api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  group = ansible,
  pattern = "**/playbooks/*.yml",
  callback = function()
    vim.bo.filetype = "yaml.ansible"
  end,
})

api.nvim_create_autocmd("FileType", {
  group = vimrc,
  pattern = "qf",
  callback = function(args)
    vim.keymap.set("n", "q", "<Cmd>cclose<CR>", { buffer = args.buf, silent = true })
  end,
})

api.nvim_create_autocmd("VimEnter", {
  group = pluginstall,
  callback = function()
    local plugs = vim.g.plugs or {}
    for _, plug in pairs(plugs) do
      if plug.dir and vim.fn.isdirectory(plug.dir) == 0 then
        vim.cmd("PlugInstall --sync | q")
        break
      end
    end
  end,
})

api.nvim_create_autocmd("FileType", {
  group = hierr,
  pattern = "go",
  callback = function()
    vim.cmd("highlight goErr cterm=bold ctermfg=214")
    vim.cmd([[match goErr /\<err\>/]])
  end,
})

api.nvim_create_autocmd("FileType", {
  group = tab,
  pattern = "go",
  callback = function()
    vim.bo.expandtab = false
    vim.bo.tabstop = 2
  end,
})

api.nvim_create_autocmd("FileType", {
  group = vimrc,
  pattern = "terraform",
  callback = function()
    vim.bo.commentstring = "#%s"
  end,
})

api.nvim_create_autocmd("FileType", {
  group = vimrc,
  pattern = "tweetvim",
  callback = function()
    vim.wo.wrap = true
    vim.wo.signcolumn = "no"
  end,
})

api.nvim_create_autocmd("InsertLeave", {
  group = paste,
  pattern = "*",
  callback = function()
    vim.opt.paste = false
  end,
})
