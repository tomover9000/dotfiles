" Vim themes settings
set number
set termguicolors
syntax enable

if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')

Plug 'vim-airline/vim-airline'
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'vim-airline/vim-airline-themes'
Plug 'morhetz/gruvbox'
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'chriskempson/base16-vim'
Plug 'catppuccin/vim', { 'as': 'catppuccin', 'branch': 'main' }

call plug#end()

colorscheme catppuccin_latte
colorscheme catppuccin_mocha

function! SyncCatppuccinTheme()
  call system('defaults read -g AppleInterfaceStyle 2>/dev/null')
  if v:shell_error == 0
    if get(g:, 'colors_name', '') !=# 'catppuccin_mocha'
      set background=dark
      colorscheme catppuccin_mocha
    endif
  else
    if get(g:, 'colors_name', '') !=# 'catppuccin_latte'
      set background=light
      colorscheme catppuccin_latte
    endif
  endif
endfunction

call SyncCatppuccinTheme()


filetype plugin indent on
" show existing tab with 4 spaces width
set tabstop=2
" when indenting with '>', use 4 spaces width
set shiftwidth=2
" On pressing tab, insert 4 spaces
set expandtab
set relativenumber
" Set 256 colors
set term=xterm-256color
set t_Co=256
