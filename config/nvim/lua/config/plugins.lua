local fn = vim.fn
local data_dir = vim.fn.stdpath("data")
local plug_path = data_dir .. "/site/autoload/plug.vim"
local plug_dir = vim.fn.fnamemodify(plug_path, ":h")
local plug_url = "https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim"

if fn.empty(fn.glob(plug_path)) == 1 then
  fn.mkdir(plug_dir, "p")
  fn.system({ "curl", "-fLo", plug_path, "--create-dirs", plug_url })

  vim.api.nvim_create_autocmd("VimEnter", {
    group = vim.api.nvim_create_augroup("bootstrap-vim-plug", { clear = true }),
    callback = function()
      vim.cmd("PlugInstall --sync | source $MYVIMRC")
    end,
  })
end

vim.cmd(string.format(
  [[
call plug#begin('%s')
Plug 'Exafunction/windsurf.vim'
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
Plug 'junegunn/vim-easy-align'
Plug 'kana/vim-fakeclip'
Plug 'kana/vim-operator-replace'
Plug 'kana/vim-operator-user'
Plug 'kana/vim-slacky'
Plug 'kana/vim-textobj-entire'
Plug 'kana/vim-textobj-function'
Plug 'kana/vim-textobj-user'
Plug 'dohq/bufpreview.vim', {'do': 'deno task prepare', 'for': 'markdown', 'branch': 'feat/exclude-bundle-file'}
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
]],
  fn.fnameescape(data_dir .. "/plugged")
))
