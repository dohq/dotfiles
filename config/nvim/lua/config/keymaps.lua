local map = vim.keymap.set
local expr = { expr = true }
local silent = { silent = true }
local expr_silent = { expr = true, silent = true }

map("i", "jj", "<Esc>")

map("n", ";", ":")
map("n", ":", ";")
map("v", ";", ":")
map("v", ":", ";")

map("n", "gf", ":<C-u>e <cfile><cr>")
map({ "n", "x" }, "s", "<Nop>")

map("n", "j", function()
  return vim.v.count == 0 and "gj" or "j"
end, expr)
map("n", "k", function()
  return vim.v.count == 0 and "gk" or "k"
end, expr)

map("n", "<C-l>", "<Cmd>nohlsearch<CR><Cmd>diffupdate<CR><Cmd>syntax sync fromstart<CR><Cmd>redraw!<CR>", silent)
vim.cmd([[cnoremap w!! w !sudo tee > /dev/null %<CR> :e!<CR>]])

map("n", "Y", "y$")
map("v", "y", "y`>")
map("n", "n", "nzz")
map("n", "N", "Nzz")
map("n", "<Space>", "<Nop>")

map({ "n", "x" }, "x", '"_x')
map({ "n", "x" }, "X", '"_X')

map("i", "<Tab>", [[pumvisible() ? "\<C-n>" : "\<Tab>"]], expr)
map("i", "<S-Tab>", [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]], expr)
map("i", "<CR>", [[pumvisible() ? asyncomplete#close_popup() : "\<CR>"]], expr)
map("i", "<C-Space>", "<Plug>(asyncomplete_force_refresh)")

map("i", "<C-k>", [[vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : '<C-k>']], expr)
map("s", "<C-k>", [[vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : '<C-k>']], expr)
map("i", "<C-h>", [[vsnip#jumpable(-1) ? '<Plug>(vsnip-jump-prev)' : '<C-h>']], expr)
map("s", "<C-h>", [[vsnip#jumpable(-1) ? '<Plug>(vsnip-jump-prev)' : '<C-h>']], expr)

map("i", "<C-f>", "codeium#Accept()", expr_silent)
map("i", "<C-n>", "<Cmd>call codeium#CycleCompletions(1)<CR>")
map("i", "<C-p>", "<Cmd>call codeium#CycleCompletions(-1)<CR>")
map("i", "<C-c>", "<Cmd>call codeium#Clear()<CR>")

map("i", "<C-j>", "<Plug>(skkeleton-toggle)")
map("c", "<C-j>", "<Plug>(skkeleton-toggle)")

map("n", "<Leader>r", "<Cmd>cclose<CR><Cmd>write<CR><Cmd>QuickRun<CR>", silent)
map("n", "<C-c>", [[quickrun#is_running() ? quickrun#sweep_sessions() : ""]], expr_silent)

map("n", "[Git]", "<Nop>")
map("n", "<Space>v", "[Git]")
map("n", "[Git]g", "<Cmd>SignifyToggle<CR>", silent)
map("n", "[Git]r", "<Cmd>SignifyRefresh<CR>", silent)
map("n", "[Git]a", "<Cmd>Gin ++wait add -- %<CR>", silent)
map("n", "[Git]m", "<Cmd>Gin commit -v<CR>", silent)
map("n", "[Git]s", "<Cmd>GinStatus<CR>", silent)
map("n", "[Git]d", "<Cmd>GinDiff<CR>", silent)
map("n", "[Git]l", "<Cmd>GinLog<CR>", silent)
map("n", "[Git]b", "<Cmd>GinBrowse<CR>", silent)

map("n", "[memo]", "<Nop>")
map("n", "<Space>m", "[memo]")
map("n", "[memo]n", "<Cmd>MemoNew<CR>", silent)
map("n", "[memo]l", "<Cmd>MemoList<CR>", silent)
map("n", "[memo]g", "<Cmd>MemoGrep<CR>", silent)

map("n", "[TweetVim]", "<Nop>")
map("n", "<Space>w", "[TweetVim]")
map("n", "[TweetVim]s", "<Cmd>TweetVimSay<CR>", silent)
map("n", "[TweetVim]h", "<Cmd>TweetVimHomeTimeline<CR>", silent)
map("n", "[TweetVim]m", "<Cmd>TweetVimMentions<CR>", silent)
map("n", "[TweetVim]u", "<Cmd>TweetVimUserTimeline dohq<CR>", silent)
map("n", "[TweetVim]f", "<Cmd>TweetVimSearch ", silent)
map("n", "[TweetVim]l", "<Cmd>TweetVimListStatuses ", silent)

map("n", "[CtrlP]", "<Nop>")
map("n", "<Space>", "[CtrlP]")
map("n", "[CtrlP]<Space>", "<Cmd>CtrlP<CR>", silent)
map("n", "[CtrlP]g", "<Cmd>CtrlPGhq<CR>", silent)
map("n", "[CtrlP]b", "<Cmd>CtrlPBuffer<CR>", silent)
map("n", "[CtrlP]f", "<Cmd>CtrlPFunky<CR>", silent)
map("n", "[CtrlP]u", "<Cmd>CtrlPMRU<CR>", silent)
map("n", "[CtrlP]r", "<Cmd>CtrlPRegister<CR>", silent)
map("n", "[CtrlP]h", "<Cmd>CtrlPHelp<CR>", silent)
map("n", "[CtrlP]s", "<Cmd>CtrlPSmartTabs<CR>", silent)
map("n", "[CtrlP]y", "<Cmd>CtrlPYankRound<CR>", silent)
map("n", "[CtrlP]c", "<Cmd>call ctrlp#init(ctrlp#commandline#id())<CR>", silent)
map("n", "[CtrlP]e", "<Cmd>edit $MYVIMRC<CR>", silent)

map("n", "<leader>c", "<Plug>NERDCommenterToggle")
map("v", "<leader>c", "<Plug>NERDCommenterToggle")

map({ "n", "x" }, "ga", "<Plug>(EasyAlign)")

map({ "n", "x", "o" }, "y", "<Plug>(operator-flashy)")
map("n", "Y", "<Plug>(operator-flashy)$")
map({ "n", "x" }, "mp", "<Plug>(operator-replace)")
map("v", "p", "<Plug>(operator-replace)")

map("n", "M", "<Cmd>ToggleWindowSize<CR>")
