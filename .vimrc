"""""""""""""""""""""""""""""""
"          (__)         (__)
"          (oo)         (oo)
"   /-------\/   /-------\/
"  / |     ||   / |     ||
" *  ||----||  *  ||----||
"    ^^    ^^     ^^    ^^
"""""""""""""""""""""""""""""""

" CORE BEHAVIOR ---------------------------------------------------------------- {{{
" Use modern Vim behaviors instead of old vi compatibility
set nocompatible

" Enable syntax highlighting and filetype-specific plugins/indent
syntax on
filetype plugin indent on

" Always use UTF-8 for consistent text handling
set encoding=utf-8
" set fileencoding=utf-8

" Keep buffers in the background without being forced to save
set hidden

" Security: ignore modelines from files
set nomodeline
" }}}

" PERFORMANCE & STORAGE --------------------------------------------------------- {{{
" Reduce redraws during macros/scroll for speed on low resources
set lazyredraw

" Decrease background write/diagnostic frequency to reduce CPU wakeups
set updatetime=1000

" Avoid disk I/O and extra files on constrained storage
set noswapfile
set nobackup
set nowritebackup
set noundofile

" Keep command history without using too much memory
set history=1000

" Shorten startup messages
set shortmess+=I

" Folding off for speed and simplicity
set nofoldenable
" }}}

" UI & DISPLAY ------------------------------------------------------------------ {{{
" Show line numbers for navigation
set number

" Highlight cursor line underneath the cursor horizontally
set cursorline

" Use wrapping suitable for small mobile screens and break at word boundaries
set wrap
set linebreak

" Keep context around the cursor when scrolling
set scrolloff=10
set sidescrolloff=2

" Highlight matching brackets briefly
set showmatch

" Prefer splits that feel natural on wide phones
set splitbelow
set splitright

" Optional truecolor if the terminal supports it
if has('termguicolors')
  set termguicolors
endif

" Keep UI minimal; signs column off unless needed by other tools
if has('signs')
  set signcolumn=no
endif

" Silence beeps and avoid visual noise
set noerrorbells
set visualbell
set t_vb=
set title
" }}}

" SEARCH BEHAVIOR --------------------------------------------------------------- {{{
" Smarter searching: case-insensitive until uppercase is used
set ignorecase
set smartcase

" While searching through a file incrementally highlight matching characters
set incsearch

" When searching, highlight all matches
set hlsearch
" }}}

" INDENTATION & EDITING --------------------------------------------------------- {{{
" Indentation: spaces with 4-width for readable code
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set autoindent
set smartindent
" }}}

" COMPLETION & WILDCARDS -------------------------------------------------------- {{{
" Command-line completion that is fast and predictable
set wildmenu
set wildmode=list:longest

" Wildmenu will ignore files with these extensions
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx
" }}}

" MOBILE & ALPINE SPECIFIC ------------------------------------------------------ {{{
" Disable mouse to avoid accidental selections in mobile terminals
set mouse=

" Avoid using system clipboard by default (often unavailable on Alpine/mobile)
set clipboard=
" }}}

" STATUS LINE ------------------------------------------------------------------- {{{
" Clear status line when vimrc is reloaded.
set statusline=

" Status line left side.
set statusline+=\ %f\ %M\ %Y\ %R

" Use a divider to separate the left side from the right side.
set statusline+=%=

" Status line right side.
set statusline+=\ row:\ %l\ col:\ %c

" Show the status on the second to last line.
set laststatus=2
" }}}

" FOLDING ------------------------------------------------------------------- {{{
" Enable marker folds only for this vimrc so {{{ }}} work here
augroup VimrcLocalFolds
  autocmd!
  autocmd BufRead,BufNewFile ~/.vimrc setlocal foldmethod=marker foldenable foldlevel=0
augroup END
" }}}

" LEADER/ KEY MAPPINGS ---------------------------------------------------------- {{{
" Leader and key mappings designed for keyboards without function keys
" Use Space as leader and disable it from inserting in normal mode
let mapleader=" "
set timeout
set ttimeout
set timeoutlen=1500
set ttimeoutlen=50

nnoremap <Space> <Nop>

" Quick save/quit operations
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>Q :q!<CR>

" Buffer and tab management without function keys
nnoremap <leader>bd :bdelete<CR>
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>

nnoremap <leader>tn :tabnew<CR>
nnoremap <leader>to :tabonly<CR>
nnoremap <leader>tc :tabclose<CR>
nnoremap <leader>tp :tabprevious<CR>
nnoremap <leader>tN :tabnext<CR>

" Window navigation and resizing using leader + hjkl/<>/+-
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l

nnoremap <leader>= :resize +2<CR>
nnoremap <leader>- :resize -2<CR>
nnoremap <leader>> :vertical resize +2<CR>
nnoremap <leader>< :vertical resize -2<CR>

" Quickly clear search highlight
nnoremap <leader>/ :nohlsearch<CR>
" }}}

" PLUGINS ------------------------------------------------------------------- {{{
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" Plugin loading with error handling
try
  call plug#begin('~/.vim/plugged')

  Plug 'dense-analysis/ale'
  Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
  Plug 'junegunn/fzf.vim'
  Plug 'preservim/nerdtree'
  Plug 'tomasr/molokai'

  call plug#end()
catch
  " Plugin loading failed, continue without plugins
endtry
" }}}

" COLORSCHEME --------------------------------------------------------------- {{{
" Set colorscheme with fallback
silent! colorscheme molokai
if !exists('g:colors_name') || g:colors_name !=# 'molokai'
  colorscheme default
endif
" }}}

" NERDTREE ------------------------------------------------------------------ {{{
" NERDTree configuration and mappings
if exists(':NERDTreeToggle')
  " Basic settings for mobile-friendly NERDTree
  let g:NERDTreeWinSize=30
  let g:NERDTreeMinimalUI=1
  let g:NERDTreeDirArrows=1
  let g:NERDTreeShowHidden=1
  let g:NERDTreeIgnore=['.DS_Store', '\.pyc$', '\.pyo$', '\.rbc$', '\.rbo$', '\.class$', '\.o$', '\~$']
  let g:NERDTreeSortOrder=['^__\.py$', '\/$', '*', '\.swp$', '\.bak$', '\~$']
  let g:NERDTreeShowBookmarks=1
  let g:NERDTreeCascadeOpenSingleChildDir=1
  let g:NERDTreeAutoDeleteBuffer=1
  let g:NERDTreeBookmarksFile=expand('~/.vim/.NERDTreeBookmarks')

  " Mobile-friendly mappings (avoid iOS autocorrect)
  nnoremap <leader>e :NERDTreeToggle<CR>
  nnoremap <leader>nf :NERDTreeFind<CR>
  nnoremap <leader>nr :NERDTreeRefresh<CR>
  nnoremap <leader>nb :NERDTreeFromBookmark<Space>

  " Auto-close NERDTree when it's the only window left
  autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

  " Auto-open NERDTree when opening a directory
  autocmd StdinReadPre * let s:std_in=1
  autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists('s:std_in') | execute 'NERDTree' argv()[0] | wincmd p | enew | execute 'cd '.argv()[0] | endif
endif
" }}}

" FZF ----------------------------------------------------------------------- {{{
" Optional FZF integration: fast file search scoped to current folder
" Activates only if fzf.vim (or legacy :FZF) is available. Enter opens with :edit
if exists(':Files') || exists(':FZF')
  let g:fzf_preview_window=[]
  let g:fzf_layout={'down':'40%'}
  let g:fzf_action={'enter':'edit','ctrl-s':'split','ctrl-v':'vsplit','ctrl-t':'tabedit'}

  function! s:FzfFilesCwd()
    if exists(':Files')
      execute 'Files ' . getcwd()
    else
      execute 'FZF ' . getcwd()
    endif
  endfunction

  function! s:FzfFilesBufDir()
    let l:dir = expand('%:p:h')
    if empty(l:dir)
      let l:dir = getcwd()
    endif
    if exists(':Files')
      execute 'Files ' . fnameescape(l:dir)
    else
      execute 'FZF ' . fnameescape(l:dir)
    endif
  endfunction

  nnoremap <silent> <leader>ff :call <SID>FzfFilesCwd()<CR>
  nnoremap <silent> <leader>fd :call <SID>FzfFilesBufDir()<CR>
endif

" Additional FZF pickers for fast navigation (active when fzf.vim is loaded)
if exists(':Buffers')
  nnoremap <leader>fb :Buffers<CR>
  nnoremap <leader>fl :BLines<CR>
  nnoremap <leader>fL :Lines<CR>
  nnoremap <leader>fg :GFiles<CR>
  nnoremap <leader>fG :GFiles?<CR>
  nnoremap <leader>fm :Marks<CR>
  nnoremap <leader>fc :Commands<CR>
  nnoremap <leader>fh :History<CR>
  nnoremap <leader>ft :BTags<CR>
  if executable('rg')
    nnoremap <leader>fr :Rg<CR>
  endif
endif
" }}}
