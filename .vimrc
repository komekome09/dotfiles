"#### show setting ####
set title " show editing file
syntax on " color syntax of editor
colorscheme elflord
set tabstop=4 " indent = space x 4
set softtabstop=4 " To use this param, delete space which number only indent in BS
set shiftwidth=4
set smartindent " auto indent
set autowrite
set expandtab


"#### search setting ####
set ignorecase " case-insensitive(not tell large character from small character) in serach
set wrapscan " if search is end of line, continue the search on the top

"#### basic setting ####
set nocompatible " not vi compatible
set autoindent " if return, next line's indent is same as above line
set number " line number
set noswapfile " not make a swap file
set viminfo= " not make a .viminfo file
set display=lastline " if display size is changed, display character as possible

"#### key map ####
set backspace=start,eol,indent
nnoremap j gj
nnoremap k gk
nnoremap gj j
nnoremap gk k
inoremap <A-j> <Down>
inoremap <A-k> <Up>
inoremap <A-h> <Left>
inoremap <A-l> <Right>
"## QuickFix ##
" 前へ / 次へ / 最初へ / 最後へ
" (map の行末に " コメントを書くとマッピング本体に含まれてしまうので別行に書く)
nnoremap [q :cprevious<CR>
nnoremap ]q :cnext<CR>
nnoremap [Q :<C-u>cfirst<CR>
nnoremap ]Q :<C-u>clast<CR>

"#### character code ####
set encoding=utf-8 

"#### plugins (vim-plug) ####
" vim-plug が無ければ取ってきて、プラグインもインストールする
let s:plug_vim = expand('~/.vim/autoload/plug.vim')
if empty(glob(s:plug_vim)) && executable('curl')
    silent execute '!curl -fsLo ' . s:plug_vim . ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

if filereadable(s:plug_vim)
    call plug#begin('~/.vim/plugged')
    Plug 'itchyny/lightline.vim'
    Plug 'thinca/vim-quickrun'
    Plug 'previm/previm'
    Plug 'rust-lang/rust.vim'
    call plug#end() " filetype plugin indent on と syntax enable もここで行われる
endif

"#### lightline ####
set laststatus=2
set t_Co=256
let g:lightline = {
	\ 'colorscheme': 'wombat',
	\ 'component': {
	\ 	'readonly': '%{&readonly?"":""}',
	\ },
	\ 'separator': {'left': '>', 'right': '<'},
	\ 'subseparator': {'left': '>', 'right': '<'},
	\ }

"#### vim-quickrun ####
let g:quickrun_config = {
	\ "_" : {
	\ 	"outputter/buffer/split": ":botright",
	\	"outputter/buffer/close_on_empty": 1
	\ },
	\}
let g:quickrun_config['tex'] = {
	\ 'command': 'latexmk',
	\ 'outputter': 'error',
	\ 'outputter/error/error': 'quickfix',
	\ 'cmdopt': '-pdfdvi',
	\ 'exec': ['%c %o %s']
	\ }

"#### Transparancy ####
highlight Normal ctermbg=none
highlight NonText ctermbg=none
highlight LineNr ctermbg=none
highlight Folded ctermbg=none
highlight EndOfBuffer ctermbg=none

"#### autogroup ####
augroup BinaryXXD
  autocmd!
  autocmd BufReadPre  *.bin let &binary =1
  " :%! の後ろの | はシェルに渡ってしまうので execute で包む
  autocmd BufReadPost  * if &binary | execute 'silent %!xxd -g 1' | set ft=xxd | endif
  autocmd BufWritePre  * if &binary | execute '%!xxd -r' | endif
  autocmd BufWritePost * if &binary | execute 'silent %!xxd -g 1' | set nomod | endif
augroup END

"#### マシン固有の設定 (dotfiles 管理外) ####
if filereadable(expand('~/.vimrc.local'))
    source ~/.vimrc.local
endif
