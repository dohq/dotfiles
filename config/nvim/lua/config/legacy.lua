vim.g.gruvbox_material_disable_italic_comment = 1
vim.g.gruvbox_material_statusline_style = "original"
vim.g.gruvbox_material_palette = "original"
vim.g.gruvbox_material_background = "medium"
vim.g.lsp_log_file = ""
vim.g.lsp_use_native_client = 1
vim.g.lsp_diagnostics_virtual_text_enabled = 0
vim.g.lsp_diagnostics_float_cursor = 1
vim.g.lsp_diagnostics_float_insert_mode_enabled = 0
vim.g.lsp_document_code_action_signs_enabled = 0
vim.g.lsp_semantic_enabled = 1
vim.g.lsp_document_highlight_enabled = 1
vim.g.lsp_format_sync_timeout = 1000
vim.g.vsnip_snippet_dir = vim.fn.expand("$HOME/dotfiles/vsnip")
vim.g.codeium_no_map_tab = 1
vim.g.signify_priority = 5
vim.g.quickrun_no_default_key_mappings = 1
vim.g.memolist_ex_cmd = "CtrlP"
vim.g.memolist_memo_suffix = "md"
vim.g.memolist_path = "~/memo"
vim.g.fruzzy = vim.g.fruzzy or {}
vim.g["fruzzy#usenative"] = 1
vim.g["fruzzy#sortonempty"] = 1
vim.g.ctrlp_match_current_file = 1
vim.g.ctrlp_match_func = { match = "ctrlp_matchfuzzy#matcher" }
vim.g.ctrlp_use_caching = 0
vim.g.ctrlp_working_path_mode = "ra"
vim.g.ctrlp_map = "<Nop>"
vim.g.ctrlp_open_new_file = "r"
vim.g.ctrlp_match_window = "order:ttb,max:10"
vim.g.ctrlp_smarttabs_modify_tabline = 0
vim.g.ctrlp_smarttabs_exclude_quickfix = 1
vim.g.NERDCreateDefaultMappings = 0
vim.g.NERDSpaceDelims = 1
vim.g.NERDDefaultAlign = "left"
vim.g.extra_whitespace_ignored_filetypes = { "markdown", "J6uil", "vim-plug", "tweetvim", "help" }
vim.g.grepper = {
  tools = { "rg", "ag", "pt", "git" },
  jump = 0,
  open = 1,
  switch = 1,
  repo = { ".git", ".hg", ".svn" },
  quickfix = 1,
  highlight = 1,
}
vim.g.terraform_align = 1
vim.g.terraform_fmt_on_save = 1
vim.g.neoformat_try_formatprg = 1
vim.g.neoformat_basic_format_align = 1
vim.g.neoformat_basic_format_retab = 1
vim.g.neoformat_basic_format_trim = 1
vim.g.neoformat_only_msg_on_error = 1
vim.g["test#strategy"] = "vimterminal"
vim.g.sonictemplate_vim_template_dir = { "~/dotfiles/vim/template" }
vim.g.vim_svelte_plugin_load_full_syntax = 1
vim.g.vim_svelte_plugin_use_typescript = 1
vim.g.vim_svelte_plugin_has_init_indent = 1
vim.g.NERDCustomDelimiters = {
  ["manifest-yaml"] = { left = "#", right = "" },
  ["concourse-pipeline-yaml"] = { left = "#", right = "" },
}
vim.g.indent_guides_enable_on_vim_startup = 1
vim.g.indent_guides_guide_size = 1
vim.g.indent_guides_start_level = 2
vim.g.sops_args = [[--age age1zejge6902y677khd7czlp0e740hfnkc9j4egyjm8ekkrpqgup4gs227cwx --encrypted-regex "data"]]
vim.g.markdown_fenced_languages = { "ts=typescript" }
vim.g.tweetvim_open_buffer_cmd = "split"
vim.g.tweetvim_display_username = 1

if vim.fn.executable("rg") == 1 then
  vim.g.ctrlp_user_command = "rg --files %s"
  vim.g.ctrlp_switch_buffer = "et"
end

vim.cmd("syntax enable")
vim.o.background = "dark"
pcall(vim.cmd.colorscheme, "gruvbox-material")

vim.cmd([=[
if exists('*asyncomplete#register_source')
call asyncomplete#register_source(asyncomplete#sources#file#get_source_options({
\  'name': 'file',
\  'allowlist': ['*'],
\  'priority': 10,
\  'completor': function('asyncomplete#sources#file#completor')
\  }))
call asyncomplete#register_source(asyncomplete#sources#buffer#get_source_options({
\  'name': 'buffer',
\  'allowlist': ['*'],
\  'blocklist': ['go'],
\  'completor': function('asyncomplete#sources#buffer#completor'),
\  'config': {
\     'max_buffer_size': 5000000,
\   },
\  }))
endif

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  setlocal signcolumn=yes
  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif
  nmap <buffer> ga <plug>(lsp-code-action)
  vmap <buffer> ga <plug>(lsp-code-action)
  nmap <buffer> gd <plug>(lsp-definition)
  nmap <buffer> gs <plug>(lsp-document-symbol-search)
  nmap <buffer> gS <plug>(lsp-workspace-symbol-search)
  nmap <buffer> gR <plug>(lsp-references)
  nmap <buffer> gi <plug>(lsp-implementation)
  nmap <buffer> gt <plug>(lsp-type-definition)
  nmap <buffer> gr <plug>(lsp-rename)
  nmap <buffer> [g <plug>(lsp-previous-diagnostic)
  nmap <buffer> ]g <plug>(lsp-next-diagnostic)
  nmap <buffer> K <plug>(lsp-hover)
  nnoremap <buffer> <expr> <C-d> lsp#document_hover_preview_winid() != v:null ? lsp#scroll(+4) : "\<C-d>"
  nnoremap <buffer> <expr> <C-u> lsp#document_hover_preview_winid() != v:null ? lsp#scroll(-4) : "\<C-u>"

  let g:lsp_format_sync_timeout = 1000
  autocmd! BufWritePre *.rs,*.tf,*.tfvars,*.dart,*.go call execute('LspDocumentFormatSync')
endfunction

augroup lsp_install
  au!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

if exists('*lsp#register_server') && executable('concourse-language-server')
  au User lsp_setup call lsp#register_server({
    \ 'name': 'concourse-language-server',
    \ 'cmd': {server_info->['concourse-language-server']},
    \ 'allowlist': ['concourse-pipeline-yaml'],
    \ })
endif

if exists('*lsp#register_server') && executable('manifest-yaml-language-server')
  au User lsp_setup call lsp#register_server({
    \ 'name': 'manifest-yaml-language-server',
    \ 'cmd': {server_info->['manifest-yaml-language-server']},
    \ 'allowlist': ['manifest-yaml'],
    \ })
endif

let g:quickrun_config = {
      \   '_' : {
      \       'runner' : 'job',
      \       'outputter' : 'error',
      \       'hook/time/dest' : 'buffer',
      \       'outputter/error/success' : 'buffer',
      \       'outputter/error/error' : 'quickfix',
      \       'outputter/buffer/opener' : ':botright 15split',
      \       'outputter/buffer/close_on_empty' : 1,
      \       'outputter/buffer/into' : 0,
      \       'outputter/quickfix/into' : 0,
      \   },
      \}
let g:quickrun_config['go'] = {'command': 'go', 'exec': ['%C run .']}
let g:quickrun_config['terraform'] = {'command': 'terraform', 'exec': ['%C plan -out plan -no-color']}
let g:quickrun_config['typescript'] = {
      \ 'command': 'npx tsc',
      \ 'exec': ['%C --project . --noEmit'],
      \ 'outputter/quickfix/errorformat' : '%+A %#%f %#(%l\,%c): %m,%C%m',
      \}
let g:quickrun_config['python'] = {
      \ 'command': 'python',
      \ 'exec': ['%C %s'],
      \ 'hook/shebang/enable': 0,
      \ 'outputter/quickfix/errorformat' : '%C %.%#,%A  File "%f"\, line %l%.%#,%Z%[%^ ]%@=%m',
      \ }
command! -nargs=+ -complete=command Capture QuickRun -type vim -src <q-args>

let g:lightline = {}
let g:lightline.colorscheme = "gruvbox_material"
let g:lightline.active = {
      \   'left': [['mode', 'paste', 'skk_mode'],
      \            ['gitbranch', 'absolutepath']],
      \   'right': [['lineinfo'],
      \             [ 'error', 'warning', 'info', 'hint', 'fix' ],
      \             ['fileformat', 'fileencoding', 'filetype']]
      \}
let g:lightline.component_function = {
      \   'gitbranch': 'Branch',
      \   'skk_mode': 'g:lightline_skk#mode',
      \}
let g:lightline.component_expand = {
      \ 'error'       : 'LightlineErrors',
      \ 'warning'     : 'LightlineWarnings',
      \ 'info'        : 'LightlineInfos',
      \ 'hint'        : 'LightlineHints',
      \ 'fix'         : 'LightlineFixes',
      \}
let g:lightline.component_type = {
      \ 'error'       : 'error',
      \ 'warning'     : 'warning',
      \ 'info'        : 'info',
      \ 'hint'        : 'middle',
      \ 'fix'         : 'middle',
      \}
function! LightlineErrors() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(l:qflist, {index, dict -> dict['bufnr'] == l:current_buf_number && dict['type'] == 'E'})
  let l:count = len(l:current_buf_diagnostics)
  return l:count > 0 ? 'E:' . l:count : ''
endfunction
function! LightlineWarnings() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(l:qflist, {index, dict -> dict['bufnr'] == l:current_buf_number && dict['type'] == 'W'})
  let l:count = len(l:current_buf_diagnostics)
  return l:count > 0 ? 'W:' . l:count : ''
endfunction
function! LightlineInfos() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(l:qflist, {index, dict -> dict['bufnr'] == l:current_buf_number && dict['type'] == 'I'})
  let l:count = len(l:current_buf_diagnostics)
  return l:count > 0 ? 'I:' . l:count : ''
endfunction
function! LightlineHints() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(l:qflist, {index, dict -> dict['bufnr'] == l:current_buf_number && dict['type'] == 'H'})
  let l:count = len(l:current_buf_diagnostics)
  return l:count > 0 ? 'H:' . l:count : ''
endfunction
function! LightlineFixes() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(l:qflist, {index, dict -> dict['bufnr'] == l:current_buf_number && dict['type'] == 'F'})
  let l:count = len(l:current_buf_diagnostics)
  return l:count > 0 ? 'F:' . l:count : ''
endfunction
function! Branch() abort
  try
    if &filetype !~? 'vimfiler\|gundo' && exists('*gitbranch#name') && strlen(gitbranch#name())
      return gitbranch#name()
    endif
  endtry
  return ''
endfunction

if exists('*skkeleton#config')
  if filereadable('/usr/share/skk/SKK-JISYO.L')
    let s:skk_dic = '/usr/share/skk/SKK-JISYO.L'
  else
    let s:skk_dic = expand($MYVIMDIR.'/eskk/SKK-JISYO.L')
    if !filereadable(s:skk_dic)
      execute 'silent !curl -fLo '.s:skk_dic.' --create-dirs "http://openlab.jp/skk/skk/dic/SKK-JISYO.L"'
    endif
  endif
  call skkeleton#config({
        \ 'eggLikeNewline': v:true,
        \ 'globalDictionaries': [[s:skk_dic, "euc-jp"]],
        \ })
endif

let s:PATH_RULES = [
      \   ['\.log$', ':elasticsearch:'],
      \ ]
let s:FILETYPE_RULE_MAP = {
      \   'git': ':git:',
      \   'gitcommit': ':git:',
      \   'gitconfig': ':git:',
      \   'gitrebase': ':git:',
      \   'help': ':p-hatena:',
      \   'markdown': ':markdown:',
      \   'sql': ':mysql:',
      \   'vim': ':vim:',
      \   'yaml.concourse': ':concourse_circle:',
      \   'sh': ':shell:',
      \   'terraform': ':terraform:',
      \   'txt': ':file-txt:',
      \   'yaml.docker-compose': ':party_docker:',
      \}
let s:FALLBACK_EMOJIS = [
      \   ':vim:',
      \   ':eagles:',
      \ ]
function! Slacky_build_status_text()
  let branch = Branch()
  let pjname = substitute(getcwd(), '^.*/', '', '')
  let bufname = bufname('')
  if bufname == ''
    let bufname = '[No Name]'
  endif
  let path = fnamemodify(bufname, ':~:.')
  let s_pos = ' (' . line('.') . ',' . col('.') . ')'
  let limit = 100
  let estimated_branch_room = min([16, strchars(branch, 1)]) + 3
  let path_room = limit - strchars(s_pos, 1) - estimated_branch_room
  if strchars(path, 1) <= path_room
    let s_path = path
  else
    let s_path = '…' . path[-(path_room - 1):]
  endif
  let actual_branch_room = limit - 3 - strchars(s_path, 1) - strchars(s_pos, 1)
  if strchars(branch, 1) <= actual_branch_room
    let s_branch = branch
  else
    let s_branch = branch[:actual_branch_room - 1 - 1] . '…'
  endif
  return '{' . pjname . '}' . '[' . s_branch . '] ' . s_path . s_pos
endfunction
function! Slacky_build_status_emoji()
  let path = bufname('')
  for [pattern, emoji] in s:PATH_RULES
    if path =~? pattern
      return emoji
    endif
  endfor
  let emoji = get(s:FILETYPE_RULE_MAP, &l:filetype, 0)
  if emoji isnot 0
    return emoji
  endif
  let hash = s:hash_path(path)
  return s:FALLBACK_EMOJIS[hash % len(s:FALLBACK_EMOJIS)]
endfunction
function! s:hash_path(path)
  let n = len(a:path)
  let m = 4
  let hash = 0
  for i in range(m)
    let hash = xor(hash * 2, char2nr(a:path[n * i / m]))
  endfor
  return hash
endfunction
let g:slacky_build_status_emoji = 'Slacky_build_status_emoji'
let g:slacky_build_status_text = 'Slacky_build_status_text'

command! -nargs=? Jq call s:Jq(<f-args>)
function! s:Jq(...)
  if 0 == a:0
    let l:arg = '.'
  else
    let l:arg = a:1
  endif
  execute "%! jq \"" . l:arg . "\""
endfunction

let g:toggle_window_size = 0
function! ToggleWindowSize()
  if g:toggle_window_size == 1
    exec "normal \<C-w>="
    let g:toggle_window_size = 0
  else
    resize
    vertical resize
    let g:toggle_window_size = 1
  endif
endfunction

function! s:get_syn_id(transparent)
  let synid = synID(line('.'), col('.'), 1)
  return a:transparent ? synIDtrans(synid) : synid
endfunction
function! s:get_syn_name(synid)
  return synIDattr(a:synid, 'name')
endfunction
function! s:get_highlight_info()
  execute 'highlight ' . s:get_syn_name(s:get_syn_id(0))
  execute 'highlight ' . s:get_syn_name(s:get_syn_id(1))
endfunction
command! HighlightInfo call s:get_highlight_info()

function! s:close_special_windows() abort
  let current_win = winnr()
  for winnr in range(1, winnr('$'))
    if winnr != current_win
      let buftype = getbufvar(winbufnr(winnr), '&buftype')
      if buftype ==# ''
        return
      endif
    endif
  endfor
  only!
endfunction
autocmd QuitPre * call s:close_special_windows()

command! Restart silent call s:restart()
function s:restart() abort
  for buf in getbufinfo()
    if getbufvar(buf.bufnr, '&buftype') !=# ''
      execute 'bwipeout!' buf.bufnr
    endif
  endfor

  let restart_session_file = $VIM_RESTART_SESSION
  if empty(restart_session_file) || restart_session_file !~# '\.vim$'
    echomsg 'VIM_RESTART_SESSION is not set'
    return
  endif

  let has_session = !empty(v:this_session)
  let session = has_session ? v:this_session : restart_session_file
  call mkdir(fnamemodify(session, ':h'), 'p')
  execute 'mksession!' session
  if has_session
    call writefile([ 'source ' .. v:this_session ], restart_session_file)
  else
    call writefile([ 'let v:this_session = ""' ], substitute(restart_session_file, '\.vim$', 'x.vim', ''))
  endif

  cquit 42
endfunction

function! s:Vrun(cmd)
  let l:bufname = '__Vrun_Output__'
  let l:winid = bufwinid(l:bufname)
  if l:winid != -1
    call win_gotoid(l:winid)
  else
    execute 'vertical rightbelow new ' . l:bufname
  endif
  setlocal buftype=nofile noswapfile modifiable
  silent %delete _
  execute '0read !' . a:cmd
  1
  setlocal nomodifiable
  nnoremap <buffer> q :close<CR>
endfunction
command! -nargs=1 -complete=shellcmd Vrun call s:Vrun(<q-args>)
]=])
