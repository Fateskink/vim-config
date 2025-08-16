#!/bin/sh

echo "Fix FZF và Vim cho Alpine Linux iPhone"

echo "1. Cài fzf phiên bản mới..."
rm -rf ~/.fzf
mkdir -p ~/.fzf
cd ~/.fzf

curl -L "https://github.com/junegunn/fzf/releases/download/0.44.1/fzf-0.44.1-linux_arm64.tar.gz" -o fzf.tar.gz
tar -xzf fzf.tar.gz
chmod +x fzf
rm fzf.tar.gz

echo "2. Copy fzf vào vim plugin..."
mkdir -p ~/.vim/plugged/fzf/bin/
cp fzf ~/.vim/plugged/fzf/bin/

echo "3. Thêm PATH..."
echo 'export PATH="$HOME/.fzf:$PATH"' >> ~/.zshrc

echo "4. Fix vim config..."
cp ~/.vimrc ~/.vimrc.backup
cat > ~/.vimrc << 'EOF'
set nocompatible
syntax on
filetype plugin indent on
let mapleader=" "

if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
endif

call plug#begin('~/.vim/plugged')
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
call plug#end()

if executable('fzf')
  nnoremap <leader>ff :Files<CR>
  nnoremap <leader>fb :Buffers<CR>
endif

nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
EOF

echo "Done! Restart terminal và gõ: vim rồi <space>ff"
