" 基本设置
set nocompatible
set number
set relativenumber
set showcmd
set showmode
set cursorline
set wildmenu
set showmatch

" 缩进设置
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set expandtab
set softtabstop=4

" 搜索设置
set incsearch
set hlsearch
set ignorecase
set smartcase

" 其他设置
set backspace=indent,eol,start
set hidden
set history=1000
set undolevels=1000
set title
set visualbell
set noerrorbells

" 颜色方案
syntax enable
set background=dark
colorscheme desert

" 键映射
let mapleader=","
nnoremap <leader><space> :nohlsearch<CR>
nnoremap j gj
nnoremap k gk

" 插件管理 (如果需要)
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
