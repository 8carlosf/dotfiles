" Minimal vimrc for servers: no plugins, only what ships with vim.
" Install: curl -fsSL https://raw.githubusercontent.com/8carlosf/dotfiles/master/vim-minimal/.vimrc -o ~/.vimrc

set nocompatible
set encoding=utf-8
syntax enable
filetype plugin indent on

" look
set background=dark
silent! colorscheme slate
set number relativenumber
set ruler showcmd showmatch
set laststatus=2
set statusline=\ %f\ %m%r%h%=%y\ %l:%c\ %p%%\  " file, flags, type, position

" editing
set tabstop=4 shiftwidth=4 softtabstop=4 expandtab
set autoindent smartindent
set backspace=indent,eol,start
set scrolloff=4
set autoread
set mouse=a
set foldmethod=indent foldlevel=100

" search and completion
set hlsearch incsearch ignorecase smartcase
set wildmenu wildmode=longest:full,full

" behaviour
set ttimeoutlen=50
set hidden
set noswapfile

" bundled extras: % jumps between if/else and tags; gcc comments (vim 9.1+)
silent! packadd! matchit
silent! packadd! comment

" keys
let mapleader=","
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
map <Leader>h :noh<CR>
map <Leader>c gcc
vmap <Leader>c gc
map <Leader>n :Lexplore<CR>
let g:netrw_banner=0
let g:netrw_winsize=25

" :grep uses ripgrep when available (:grep foo, then :copen)
if executable('rg')
    set grepprg=rg\ --vimgrep\ --smart-case grepformat=%f:%l:%c:%m
endif

command! W w
command! Q q
command! SW w !sudo tee % > /dev/null
command! Spell setlocal spell! spell?
