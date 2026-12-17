"----------------------------------------
" init
"----------------------------------------
" init {{{
" encoding
set encoding=utf8
scriptencoding utf-8

" set MYVIMDIR
let s:is_win = has('win32')
let $MYVIMDIR = s:is_win ? expand('~/vimfiles') : expand('~/.vim')

let s:plug_path = $MYVIMDIR . '/autoload/plug.vim'
let s:plug_dir  = fnamemodify(s:plug_path, ':h')
let s:url = 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'

if empty(glob(s:plug_path))
  call mkdir(s:plug_dir, 'p')
  silent execute '!curl -fLo ' . shellescape(s:plug_path) . ' --create-dirs ' . s:url

  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" Startup time.
if !v:vim_did_enter && has('reltime')
  let g:startuptime = reltime()
  augroup vimrc-startuptime
    autocmd! VimEnter * let g:startuptime = reltime(g:startuptime)
          \ | redraw
          \ | echomsg 'startuptime: ' . reltimestr(g:startuptime)
  augroup END
endif

" All autocmd reset
augroup vimrc
  autocmd!
augroup END
" }}}

"----------------------------------------
" Option Settings
"----------------------------------------
" set plugin stop {{{
let g:loaded_matchparen        = 1
let g:loaded_gzip              = 1
let g:loaded_tar               = 1
let g:loaded_tarPlugin         = 1
let g:loaded_zip               = 1
let g:loaded_zipPlugin         = 1
let g:loaded_rrhelper          = 1
let g:loaded_2html_plugin      = 1
let g:loaded_vimball           = 1
let g:loaded_vimballPlugin     = 1
let g:loaded_getscript         = 1
let g:loaded_getscriptPlugin   = 1
let g:loaded_netrw             = 1
let g:loaded_netrwPlugin       = 1
let g:loaded_netrwSettings     = 1
let g:loaded_netrwFileHandlers = 1
" }}}
" Encoding {{{
set fileencodings=ucs-bom,utf-8,iso-2022-jp,euc-jp,cp932,utf-16le,utf-16,default,latin1,utf-8
" }}}
" set opt {{{
set autoread
set backspace=indent,eol,start
set backupcopy=yes
set belloff=all
set colorcolumn=100
set cmdheight=2
set completeopt-=preview
set completeopt+=noinsert,menuone,noselect
if !has('nvim')
  set completeopt+=popup
endif
if has('nvim-0.3.2') || has('patch-8.1.0360')
  set diffopt+=internal,filler,iblank,closeoff,algorithm:histogram,indent-heuristic
endif
set display=lastline
set expandtab
set fileformat=unix
set foldmethod=marker
if executable('rg')
  set grepprg=rg\ -H\ --no-heading\ --vimgrep
  set grepformat=%f:%l:%c:%m
endif
set helplang=ja,en
set hidden
set hlsearch
set ignorecase
set imdisable
set incsearch
set isfname-==
set laststatus=2
set lazyredraw
set list
set listchars=tab:»-,eol:\ ,extends:»,precedes:«,nbsp:%,trail:-
set noautoindent
set nobackup
set nowritebackup
set nofixeol
set nojoinspaces
set noequalalways
set noshowmode
set nosmartindent
set nostartofline
set noswapfile
set novisualbell
set nowrap
set maxmempattern=200000
set nrformats-=octal
set nrformats+=unsigned
set pumheight=10
set scrolloff=9999
set shiftround
set shiftwidth=2
set shortmess=atTOIc
set showtabline=0
set signcolumn=yes
set smartcase
set softtabstop=2
set splitbelow splitright
set switchbuf=useopen
set synmaxcol=512
set tabstop=2
set tags=./tags;
if !has('nvim')
  set termwinsize=15x0
endif
set title
set ttyfast
set ttimeout
set ttimeoutlen=100
set updatetime=50
set whichwrap=b,s,[,],<,>
set wildmenu
set wildmode=full
set wildoptions=fuzzy,pum
if has('conceal')
  set conceallevel=2 concealcursor=i
endif
if exists('+breakindent')
  set breakindent
  set breakindentopt=sbr
  set showbreak=<
endif
let g:is_posix=1
" }}}
" Keybind {{{
let g:mapleader = ','
let g:maplocalleader = ','

" escape
inoremap jj <ESC>

" replace ; to :
nnoremap ; :
nnoremap : ;
vnoremap ; :
vnoremap : ;

" open under cursor file
nnoremap gf :<C-u>e <cfile><cr>

" sandwich
nmap s <Nop>
xmap s <Nop>

" moving nextline
nnoremap <expr> j v:count == 0 ? 'gj' : 'j'
nnoremap <expr> k v:count == 0 ? 'gk' : 'k'

" redraw and nohl
nnoremap <silent> <C-l> :nohlsearch<cr>:diffupdate<cr>:syntax sync fromstart<cr>:redraw!<cr>

" sudo write
cnoremap w!! w !sudo tee > /dev/null %<CR> :e!<CR>

" yanky
nnoremap Y y$
vnoremap y y`>

" Centering search word
nnoremap n nzz
nnoremap N Nzz

" disable space keymap
nnoremap <Space> <Nop>

" clean register for x X
nnoremap x "_x
nnoremap X "_X
xnoremap x "_x
xnoremap X "_X
" }}}

"----------------------------------------
" Plugin list
"----------------------------------------
call plug#begin($MYVIMDIR.'/plugins')
" completion/AI
Plug 'Exafunction/windsurf.vim'

" syntax/tools
Plug 'JAErvin/logstash.vim'
Plug 'andymass/vim-matchup'
Plug 'bfrg/vim-jqplay', {'on': ['Jqplay', 'JqplayScratch']}
Plug 'bronson/vim-trailing-whitespace', {'on': 'FixWhitespace'}
Plug 'buoto/gotests-vim', {'for': 'go'}
Plug 'chrisbra/csv.vim'
Plug 'cohama/lexima.vim'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'dart-lang/dart-vim-plugin'
Plug 'deris/vim-textobj-ipmac'
Plug 'diepm/vim-rest-console'
Plug 'dohq/sops.vim'
Plug 'Einenlum/yaml-revealer', {'for': 'yaml'}
Plug 'glidenote/memolist.vim', {'on': ['MemoNew', 'MemoList' ,'MemoGrep']}
Plug 'hashivim/vim-terraform', {'for': 'terraform'}
Plug 'haya14busa/vim-operator-flashy'
Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'
Plug 'isobit/vim-caddyfile'
Plug 'itchyny/lightline.vim'
Plug 'itchyny/vim-gitbranch'
Plug 'janko/vim-test'
Plug 'jasonccox/vim-wayland-clipboard'
Plug 'junegunn/vim-easy-align'
Plug 'kana/vim-fakeclip'
Plug 'kana/vim-operator-replace'
Plug 'kana/vim-operator-user'
Plug 'kana/vim-slacky'
Plug 'kana/vim-textobj-entire'
Plug 'kana/vim-textobj-function'
Plug 'kana/vim-textobj-user'
Plug 'kat0h/bufpreview.vim', {'do': 'deno task prepare', 'for': 'markdown'}
Plug 'lambdalisue/gin.vim'
Plug 'lambdalisue/vim-gista'
Plug 'lepture/vim-jinja'
Plug 'machakann/vim-sandwich'
Plug 'markonm/traces.vim'
Plug 'mattn/ctrlp-ghq'
Plug 'mattn/ctrlp-matchfuzzy'
Plug 'mattn/ctrlp-register'
Plug 'mattn/sonictemplate-vim'
Plug 'mattn/vim-goaddtags', {'for': 'go'}
Plug 'mattn/vim-godoc', {'for': 'go'}
Plug 'mattn/vim-goimports', {'for': 'go'}
Plug 'mattn/vim-gomod', {'for': 'go'}
Plug 'mattn/vim-gotmpl', {'for': 'go'}
Plug 'mattn/vim-lsp-settings'
Plug 'mattn/vim-molder'
Plug 'mattn/vim-textobj-url'
Plug 'mattn/vim-sqlfmt'
Plug 'mattn/webapi-vim'
Plug 'mhinz/vim-grepper', {'on': ['Grepper', '<plug>(GrepperOperator)']}
Plug 'mhinz/vim-signify'
Plug 'nathanaelkane/vim-indent-guides'
Plug 'pearofducks/ansible-vim'
Plug 'powerman/vim-plugin-AnsiEsc'
Plug 'pprovost/vim-ps1'
Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-file.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/vim-lsp'
Plug 'preservim/nerdcommenter'
Plug 'rafamadriz/friendly-snippets'
Plug 'rbtnn/vim-ambiwidth'
Plug 'rbtnn/vim-pterm'
Plug 'rhysd/try-colorscheme.vim'
Plug 'sainnhe/gruvbox-material'
Plug 'sbdchd/neoformat', {'on': ['Neoformat']}
Plug 'sgur/vim-editorconfig'
Plug 'suy/vim-ctrlp-commandline'
Plug 'tacahiroy/ctrlp-funky'
Plug 'thinca/vim-qfreplace'
Plug 'thinca/vim-quickrun'
Plug 'thosakwe/vim-flutter'
Plug 'tyru/open-browser.vim'
Plug 'vim-denops/denops.vim'
Plug 'vim-jp/vimdoc-ja'
Plug 'vim-skk/denops-skkeleton.vim'
Plug 'wakatime/vim-wakatime'
Plug 'yasufum/vim-deepl'
Plug 'yasunori0418/statusline_skk.vim', {'tag': 'lightline'}
Plug 'zeero/vim-ctrlp-help'
call plug#end()

"----------------------------------------
" color settings
"----------------------------------------
" color {{{
if exists('+termguicolors')
  set termguicolors
endif
if $TMUX != ""
  let &t_8f = "\<Esc>[38:2:%lu:%lu:%lum"
  let &t_8b = "\<Esc>[48:2:%lu:%lu:%lum"
endif
syntax enable
set background=dark
let g:gruvbox_material_disable_italic_comment = 1
let g:gruvbox_material_statusline_style = 'original'
let g:gruvbox_material_palette = 'original'
let g:gruvbox_material_background = 'medium'
colorscheme gruvbox-material
"}}}

"----------------------------------------
" Plugin Settings
"----------------------------------------
" manual filetype {{{
autocmd BufRead,BufNewFile .envrc set filetype=sh
autocmd BufRead,BufNewFile *.nomad set filetype=hcl
autocmd BufRead,BufNewFile terraform.tfvars set filetype=terraform-vars syntax=terraform

augroup concourse-pipeline-yaml
  autocmd!
  autocmd BufRead,BufNewFile **/pipeline-*.yml call SetConcoursePipelineYamlOptions()
  autocmd BufRead,BufNewFile **/pipeline.yml call SetConcoursePipelineYamlOptions()
augroup END

function! SetConcoursePipelineYamlOptions()
  set filetype=concourse-pipeline-yaml
  set syntax=yaml
endfunction

augroup manifest-yaml
  autocmd!
  autocmd BufRead,BufNewFile **/*manifest*.yml call SetManifestYamlOptions()
augroup END

function! SetManifestYamlOptions()
  set filetype=manifest-yaml
  set syntax=yaml
endfunction

augroup ansible-yaml
  autocmd!
  autocmd BufRead,BufNewFile **/playbooks/*.yml set filetype=yaml.ansible
augroup END

" }}}
" AsyncComplete {{{
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<cr>"
inoremap <c-space> <Plug>(asyncomplete_force_refresh)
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
" }}}
" vim-lsp {{{
let g:lsp_log_file = ''
let g:lsp_use_native_client = 1
let g:lsp_diagnostics_virtual_text_enabled = 0
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_float_insert_mode_enabled = 0
let g:lsp_document_code_action_signs_enabled = 0
let g:lsp_semantic_enabled = 1
let g:lsp_document_highlight_enabled = 1
let g:lsp_format_sync_timeout = 1000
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
  " call s:on_lsp_buffer_enabled only for languages that has the server registered.
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

if executable('concourse-language-server')
  au User lsp_setup call lsp#register_server({
    \ 'name': 'concourse-language-server',
    \ 'cmd': {server_info->['concourse-language-server']},
    \ 'allowlist': ['concourse-pipeline-yaml'],
    \ })
endif

if executable('manifest-yaml-language-server')
  au User lsp_setup call lsp#register_server({
    \ 'name': 'manifest-yaml-language-server',
    \ 'cmd': {server_info->['manifest-yaml-language-server']},
    \ 'allowlist': ['manifest-yaml'],
    \ })
endif
if executable('emmylua_ls')
  " .emmyrc.json はワークスペースルート基準で読まれるため、
  " cwd ではなくバッファから遡って設定ファイルのある位置をルートにする
  au User lsp_setup call lsp#register_server({
    \ 'name': 'emmylua_ls',
    \ 'cmd': {server_info->['emmylua_ls']},
    \ 'allowlist': ['lua'],
    \ 'root_uri': {server_info->lsp#utils#path_to_uri(
    \   lsp#utils#find_nearest_parent_file_directory(
    \     lsp#utils#get_buffer_path(),
    \     ['.emmyrc.json', '.luarc.json', '.git/']))},
    \ })
endif
" }}}
" vsnip {{{
let g:vsnip_snippet_dir = expand('$HOME/dotfiles/vsnip')
" vsnip は filetype 自身のスニペットを必ず読み込み、g:vsnip_filetypes では除外できないため、マップ側で止める
let s:vsnip_disabled_filetypes = ['terraform', 'terraform-vars']
function! s:vsnip_enabled() abort
  return index(s:vsnip_disabled_filetypes, &filetype) < 0
endfunction
imap <expr> <C-k> <SID>vsnip_enabled() && vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : '<C-k>'
smap <expr> <C-k> <SID>vsnip_enabled() && vsnip#available(1) ? '<Plug>(vsnip-expand-or-jump)' : '<C-k>'
imap <expr> <C-h> <SID>vsnip_enabled() && vsnip#jumpable(-1) ? '<Plug>(vsnip-jump-prev)'      : '<C-h>'
smap <expr> <C-h> <SID>vsnip_enabled() && vsnip#jumpable(-1) ? '<Plug>(vsnip-jump-prev)'      : '<C-h>'
" }}}
" codeium {{{
let g:codeium_no_map_tab = 1
imap <silent><script><expr> <C-f> codeium#Accept()
imap <C-n>   <Cmd>call codeium#CycleCompletions(1)<CR>
imap <C-p>   <Cmd>call codeium#CycleCompletions(-1)<CR>
imap <C-c>   <Cmd>call codeium#Clear()<CR>
" }}}
" vim-signify {{{
let g:signify_priority = 5
" }}}
" Quick-Run {{{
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

let g:quickrun_no_default_key_mappings = 1
" Running with close quickfix and save file
nnoremap <silent><Leader>r :cclose<CR>:write<CR>:QuickRun<CR>
nnoremap <expr><silent> <C-c> quickrun#is_running() ? quickrun#sweep_sessions() : ""
autocmd vimrc FileType qf nnoremap <silent><buffer>q :cclose<CR>
command! -nargs=+ -complete=command Capture QuickRun -type vim -src <q-args>
" }}}
" lightline.vim{{{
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
" Diagnostic error messages count
function! LightlineErrors() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(qflist, {index, dict -> dict['bufnr'] == current_buf_number && dict['type'] == 'E'})
  let l:count = len(current_buf_diagnostics)
  return l:count > 0 ? 'E:' . l:count : ''
endfunction

" Diagnostic warning messages count
function! LightlineWarnings() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(qflist, {index, dict -> dict['bufnr'] == current_buf_number && dict['type'] == 'W'})
  let l:count = len(current_buf_diagnostics)
  return l:count > 0 ? 'W:' . l:count : ''
endfunction

" Diagnostic informational messages count
function! LightlineInfos() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(qflist, {index, dict -> dict['bufnr'] == current_buf_number && dict['type'] == 'I'})
  let l:count = len(current_buf_diagnostics)
  return l:count > 0 ? 'I:' . l:count : ''
endfunction

" Diagnostic hint's count
function! LightlineHints() abort
  let l:current_buf_number = bufnr('%')
  let l:qflist = getloclist(0)
  let l:current_buf_diagnostics = filter(qflist, {index, dict -> dict['bufnr'] == current_buf_number && dict['type'] == 'H'})
  let l:count = len(current_buf_diagnostics)
  return l:count > 0 ? 'H:' . l:count : ''
endfunction

function! Branch() abort
  try
    if &filetype !~? 'vimfiler\|gundo' && exists('*gitbranch#name') && strlen(gitbranch#name())
      return gitbranch#name()
    endif
  endtry
  return ''
endfunction
" }}}
" skkleton {{{
imap <C-j> <Plug>(skkeleton-toggle)
cmap <C-j> <Plug>(skkeleton-toggle)

if filereadable('/usr/share/skk/SKK-JISYO.L')
  let s:skk_dic = '/usr/share/skk/SKK-JISYO.L'
else
  let s:skk_dic = expand($MYVIMDIR.'/eskk/SKK-JISYO.L')
  if !filereadable(s:skk_dic)
    echo s:skk_dic
    execute 'silent !curl -fLo '.s:skk_dic.' --create-dirs "http://openlab.jp/skk/skk/dic/SKK-JISYO.L"'
  endif
endif

call skkeleton#config({
      \ 'eggLikeNewline':v:true,
      \ 'globalDictionaries': [[s:skk_dic, "euc-jp"]],
      \ })
"}}}
" Git {{{
nnoremap          [Git]   <Nop>
nmap     <Space>v [Git]
nnoremap <silent> [Git]g :<C-u>SignifyToggle<CR>
nnoremap <silent> [Git]r :<C-u>SignifyRefresh<CR>
" git command
nnoremap <silent> [Git]a :<C-u>Gin ++wait add -- %<CR>
nnoremap <silent> [Git]m :<C-u>Gin commit -v<CR>
nnoremap <silent> [Git]s :<C-u>GinStatus<CR>
nnoremap <silent> [Git]d :<C-u>GinDiff<CR>
nnoremap <silent> [Git]l :<C-u>GinLog<CR>
nnoremap <silent> [Git]b :<C-u>GinBrowse<CR>
" }}}
" go {{{
" highlight error
augroup hierr
  autocmd!
  autocmd vimrc FileType go :highlight goErr cterm=bold ctermfg=214
  autocmd vimrc FileType go :match goErr /\<err\>/
augroup END
augroup tab
  autocmd!
  autocmd vimrc FileType go set noexpandtab
  autocmd vimrc FileType go set tabstop=2
augroup END
" }}}
" Twit {{{
autocmd vimrc FileType tweetvim call s:tweetvim_my_settings()
function! s:tweetvim_my_settings()
  set wrap
  set signcolumn=no
endfunction

let g:tweetvim_open_buffer_cmd = 'split'
let g:tweetvim_display_username =1

"KeyMapping
nnoremap    [TweetVim]   <Nop>
nmap    <Space>w [TweetVim]
nnoremap <silent> [TweetVim]s :<C-u>TweetVimSay<CR>
nnoremap <silent> [TweetVim]h :<C-u>TweetVimHomeTimeline<CR>
nnoremap <silent> [TweetVim]m :<C-u>TweetVimMentions<CR>
nnoremap <silent> [TweetVim]u :<C-u>TweetVimUserTimeline dohq<CR>
nnoremap <silent> [TweetVim]f :<C-u>TweetVimSearch<Space>
nnoremap <silent> [TweetVim]l :<C-u>TweetVimListStatuses<Space>
" }}}
" Memolist{{{
" The prefix key.
nnoremap    [memo]   <Nop>
nmap    <Space>m [memo]

" memolist keymap
nnoremap <silent> [memo]n :<C-u>MemoNew<CR>
nnoremap <silent> [memo]l :<C-u>MemoList<CR>
nnoremap <silent> [memo]g :<C-u>MemoGrep<CR>

let g:memolist_ex_cmd = 'CtrlP'
let g:memolist_memo_suffix = 'md'
let g:memolist_path = '~/memo'
"}}}
" CtrlP {{{
nnoremap          [CtrlP]   <Nop>
nmap     <Space>  [CtrlP]
nnoremap <silent> [CtrlP]<Space> :<C-u>CtrlP<CR>
nnoremap <silent> [CtrlP]g :<C-u>CtrlPGhq<CR>
nnoremap <silent> [CtrlP]b :<C-u>CtrlPBuffer<CR>
nnoremap <silent> [CtrlP]f :<C-u>CtrlPFunky<CR>
nnoremap <silent> [CtrlP]u :<C-u>CtrlPMRU<CR>
nnoremap <silent> [CtrlP]r :<C-u>CtrlPRegister<CR>
nnoremap <silent> [CtrlP]h :<C-u>CtrlPHelp<CR>
nnoremap <silent> [CtrlP]s :<C-u>CtrlPSmartTabs<CR>
nnoremap <silent> [CtrlP]y :<C-u>CtrlPYankRound<CR>
nnoremap <silent> [CtrlP]c :<C-u>call ctrlp#init(ctrlp#commandline#id())<CR>
nnoremap <silent> [CtrlP]e :<C-u>e $MYVIMRC<CR>

let g:fruzzy#usenative = 1
let g:fruzzy#sortonempty = 1
let g:ctrlp_match_current_file = 1
let g:ctrlp_match_func = {'match': 'ctrlp_matchfuzzy#matcher'}

let g:ctrlp_use_caching = 0
" Guess vcs root dir
let g:ctrlp_working_path_mode = 'ra'
if executable('rg')
  let g:ctrlp_user_command = 'rg --files %s'
  let g:ctrlp_switch_buffer = 'et'
endif

let g:ctrlp_map = '<Nop>'
" Open new file in current window
let g:ctrlp_open_new_file = 'r'
let g:ctrlp_match_window = 'order:ttb,max:10'
let g:ctrlp_smarttabs_modify_tabline = 0
let g:ctrlp_smarttabs_exclude_quickfix = 1
" }}}
" nerdcommenter {{{
let g:NERDCreateDefaultMappings = 0
let g:NERDSpaceDelims = 1
let g:NERDDefaultAlign = 'left'
nmap <leader>c <plug>NERDCommenterToggle
vmap <leader>c <plug>NERDCommenterToggle
" }}}
" FixWhitespace {{{
let g:extra_whitespace_ignored_filetypes = ['markdown', 'J6uil', 'vim-plug', 'tweetvim', 'help']
" }}}
" Grepper {{{
let g:grepper               = {}
let g:grepper.tools         = ['rg', 'ag', 'pt', 'git']
let g:grepper.jump          = 0
let g:grepper.open          = 1
let g:grepper.switch        = 1
let g:grepper.repo          = ['.git', '.hg', '.svn']
let g:grepper.quickfix      = 1
let g:grepper.highlight     = 1
" }}}
" Terrafrom {{{
let g:terraform_align = 1
let g:terraform_fmt_on_save = 1
autocmd FileType terraform setlocal commentstring=#%s
" }}}
" neoformat {{{
let g:neoformat_try_formatprg = 1
" Enable alignment
let g:neoformat_basic_format_align = 1
" Enable tab to spaces conversion
let g:neoformat_basic_format_retab = 1
" Enable trimmming of trailing whitespace
let g:neoformat_basic_format_trim = 1
" Have Neoformat only msg when there is an error
let g:neoformat_only_msg_on_error = 1
" }}}
" vim-test {{{
let test#strategy = "vimterminal"
" }}}
" operator {{{
map y <Plug>(operator-flashy)
nmap Y <Plug>(operator-flashy)$
map mp <Plug>(operator-replace)
vmap p <Plug>(operator-replace)
" }}}
" vim-slackey {{{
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

" Format: [$branch] $path ($line,$col)
" Note that:
" - Head part of $path might be truncated if there is not enough room.
" - Tail part of $branch might be truncated too.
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
" }}}
" sonic-template {{{
let g:sonictemplate_vim_template_dir = [
      \ '~/dotfiles/vim/template'
      \]
" }}}
" svelte {{{
let g:vim_svelte_plugin_load_full_syntax = 1
let g:vim_svelte_plugin_use_typescript = 1
let g:vim_svelte_plugin_has_init_indent = 1
" }}}
" nerdcommenter {{{
let g:NERDCustomDelimiters = {
      \ 'manifest-yaml': {'left': '#','right': ''},
      \ 'concourse-pipeline-yaml': {'left': '#','right': ''}
      \ }
" }}}
" indent-guide {{{
let g:indent_guides_enable_on_vim_startup=1
let g:indent_guides_guide_size=1
let g:indent_guides_start_level=2
" }}}
" vim-easy-align {{{
" Start interactive EasyAlign in visual mode (e.g. vipga)
xmap ga <Plug>(EasyAlign)
" Start interactive EasyAlign for a motion/text object (e.g. gaip)
nmap ga <Plug>(EasyAlign)
" }}}
" dart {{{
" let g:dart_format_on_save = 1
" " }}}
" yaml-revealer {{{
" let g:yaml_revealer_separator = '.'
" }}}
" sops.vim {{{
let g:sops_args = '--age age1zejge6902y677khd7czlp0e740hfnkc9j4egyjm8ekkrpqgup4gs227cwx --encrypted-regex "data"'
" }}}
" user command {{{
" Auto plugin install {{{
augroup pluginstall
  autocmd!
  autocmd VimEnter *
      \  if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
      \|   PlugInstall --sync | q
      \| endif
augroup end
" }}}
" Json-jq {{{
command! -nargs=? Jq call s:Jq(<f-args>)
function! s:Jq(...)
  if 0 == a:0
    let l:arg = '.'
  else
    let l:arg = a:1
  endif
  execute "%! jq \"" . l:arg . "\""
endfunction
" }}}
" Window Size {{{
let g:toggle_window_size = 0
function! ToggleWindowSize()
  if g:toggle_window_size == 1
    exec "normal \<C-w>="
    let g:toggle_window_size = 0
  else
    :resize
    :vertical resize
    let g:toggle_window_size = 1
  endif
endfunction
nnoremap M :call ToggleWindowSize()<CR>
" }}}
" color picker {{{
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
" }}}
" Only use paste mode once {{{
augroup paste
  autocmd!
  autocmd InsertLeave * set nopaste
augroup END
" }}}
" extended quit {{{
" https://zenn.dev/vim_jp/articles/ff6cd224fab0c7
function! s:close_special_windows() abort
  " 現在のウィンドウ番号を取得
  let current_win = winnr()
  " すべてのウィンドウをループして調べる
  for winnr in range(1, winnr('$'))
    " カレント以外を調査
    if winnr != current_win
      let buftype = getbufvar(winbufnr(winnr), '&buftype')
      " buftypeが空文字（通常のバッファ）があればループ終了
      if buftype ==# ''
        return
      endif
    endif
  endfor
  " ここまで来たらカレント以外がすべて特殊ウィンドウということなので
  " カレント以外をすべて閉じる
  only!
  " この後、ウィンドウ1つの状態でquitが実行されるので、Vimが終了する
endfunction
autocmd QuitPre * call s:close_special_windows()
" }}}
" extra restart {{{
command! Restart silent call s:restart()
function s:restart() abort
  " 通常バッファ以外を削除
  for buf in getbufinfo()
    if getbufvar(buf.bufnr, '&buftype') !=# ''
      execute 'bwipeout!' buf.bufnr
    endif
  endfor

  " 環境変数$VIM_RESTART_SESSIONがなければここでreturn
  " wrapped vimから起動しているかの確認
  let restart_session_file = $VIM_RESTART_SESSION
  if empty(restart_session_file) || restart_session_file !~# '\.vim$'
    echomsg 'VIM_RESTART_SESSION is not set'
    return
  endif

  " 既存のセッションの有無を確認
  let has_session = !empty(v:this_session)
  " セッションがあればそれを使用、なければ一時セッションファイルを使用
  let session = has_session ? v:this_session : restart_session_file
  " 保存先ディレクトリを作成
  call mkdir(fnamemodify(session, ':h'), 'p')
  " セッションを保存 bangがあるのですでにファイルがあれば上書き
  execute 'mksession!' session
  if has_session
    " 既存のセッションを使う場合
    " restart_session_fileを「本来のセッションを読み込む」という内容で保存
    call writefile([ 'source ' .. v:this_session ], restart_session_file)
  else
    " 一時セッションを使う場合
    " sessionを読み込んだあと、sessionxでthis_sessionをクリア
    call writefile([ 'let v:this_session = ""' ], substitute(restart_session_file, '\.vim$', 'x.vim', ''))
  endif

  " 返り値42で終了
  cquit 42
endfunction
" }}}
" command result for vsplit {{{
" コマンド実行結果を垂直分割で開くカスタムコマンド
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
" }}}
" }}}
" markdown {{{
let g:markdown_fenced_languages = ["ts=typescript"]
" }}}
