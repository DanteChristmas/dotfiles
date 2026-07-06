" =============================================================================
" Josh's Vim Configuration
" =============================================================================
set nocompatible
set encoding=utf-8

" =============================================================================
" Plugin Manager (vim-plug)
" =============================================================================
call plug#begin('~/.vim/plugged')

" Fuzzy finder
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" LSP / Intellisense
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" File explorer
Plug 'preservim/nerdtree'

" Git
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'

" Editing helpers
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'

" Rails
Plug 'tpope/vim-rails'

" Rust
Plug 'rust-lang/rust.vim'

" Markdown preview
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }

" Status bar
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Color scheme
Plug 'morhetz/gruvbox'

call plug#end()

" =============================================================================
" General Settings
" =============================================================================
set backspace=indent,eol,start
set history=200
set ruler
set showcmd
set incsearch
set hlsearch
set number
set relativenumber
set hidden
set mouse=a
set tabstop=4 softtabstop=0 expandtab shiftwidth=2 smarttab
set nobackup
set nowritebackup
set noswapfile
set undofile
set undodir=~/.vim/undo
set signcolumn=yes
set updatetime=300
set shortmess+=c
set laststatus=2
set wildmenu
set wildmode=list:longest,full
set scrolloff=8
set splitbelow
set splitright
set cursorline

syntax on
filetype plugin indent on

" =============================================================================
" Color Scheme
" =============================================================================
set background=dark
let g:gruvbox_contrast_dark = 'medium'
silent! colorscheme gruvbox

" =============================================================================
" Key Mappings
" =============================================================================
let mapleader = "\<Space>"

" Fuzzy find files with ;
map ; :Files<CR>

" Project-wide text search
nnoremap <leader>f :Rg<CR>

" Clear search highlighting
nnoremap <leader><space> :nohlsearch<CR>

" NERDTree
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <leader>n :NERDTreeFind<CR>

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer navigation
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>] :bnext<CR>
nnoremap <leader>[ :bprev<CR>

" Mouse back/forward buttons — navigate jump list (like VS Code)
nmap <X1Mouse> <C-o>
nmap <X2Mouse> <C-i>

" Markdown preview
nnoremap <leader>mp :MarkdownPreviewToggle<CR>

" Rust cargo shortcuts
nnoremap <leader>rc :!cargo check<CR>
nnoremap <leader>rb :!cargo build<CR>
nnoremap <leader>rr :!cargo run<CR>
nnoremap <leader>rt :!cargo test<CR>

" Git shortcuts
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gb :Git blame<CR>
nnoremap <leader>gd :Gdiffsplit<CR>
nnoremap <leader>gl :Git log --oneline<CR>

" =============================================================================
" coc.nvim Configuration
" =============================================================================
let g:coc_global_extensions = [
  \ 'coc-rust-analyzer',
  \ 'coc-tsserver',
  \ 'coc-pyright',
  \ 'coc-json',
  \ ]

" Use tab for trigger completion
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Make <CR> accept selected completion item
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Use <c-space> to trigger completion
inoremap <silent><expr> <c-space> coc#refresh()

" Go-to-definition and related navigation
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Hover documentation with K
nnoremap <silent> K :call ShowDocumentation()<CR>

function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Symbol renaming
nmap <leader>rn <Plug>(coc-rename)

" Diagnostics navigation
nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)

" Code actions
nmap <leader>ca <Plug>(coc-codeaction-cursor)
nmap <leader>qf <Plug>(coc-fix-current)

" =============================================================================
" fzf Configuration
" =============================================================================
" fzf managed by vim-plug above; no extra rtp needed on Linux
let g:fzf_layout = { 'down': '40%' }

" Use ripgrep for :Rg if available
if executable('rg')
  let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --glob "!.git"'
endif

" =============================================================================
" NERDTree Configuration
" =============================================================================
let g:NERDTreeShowHidden = 1
let g:NERDTreeIgnore = ['\.git$', 'node_modules', '__pycache__', '\.pyc$']
let g:NERDTreeMinimalUI = 1

" Close vim if NERDTree is the only window remaining
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" =============================================================================
" GitGutter Configuration
" =============================================================================
let g:gitgutter_sign_added = '+'
let g:gitgutter_sign_modified = '~'
let g:gitgutter_sign_removed = '-'

" =============================================================================
" Airline Configuration
" =============================================================================
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#branch#enabled = 1
let g:airline_theme = 'gruvbox'

" =============================================================================
" System Clipboard (yank -> OS clipboard)
" =============================================================================
if system('uname -r') =~# 'microsoft'
  " WSL: pipe yanks to Windows clip.exe
  let s:clip = '/mnt/c/Windows/System32/clip.exe'
  if executable(s:clip)
    augroup WSLYank
      autocmd!
      autocmd TextYankPost * if v:event.operator ==# 'y' | call system(s:clip, @0) | endif
    augroup END
  endif
elseif has('mac') && executable('pbcopy')
  " macOS: pipe yanks to pbcopy
  augroup MacYank
    autocmd!
    autocmd TextYankPost * if v:event.operator ==# 'y' | call system('pbcopy', @0) | endif
  augroup END
endif

" =============================================================================
" Autocommands
" =============================================================================
augroup vimrcEx
  au!
  " Return to last edit position when opening files
  autocmd BufReadPost *
    \ if line("'\"") >= 1 && line("'\"") <= line("$") |
    \   exe "normal! g`\"" |
    \ endif
  " Language-specific indentation
  autocmd FileType ruby setlocal tabstop=2 shiftwidth=2
  autocmd FileType python setlocal tabstop=4 shiftwidth=4
  autocmd FileType rust setlocal tabstop=4 shiftwidth=4
  autocmd FileType text setlocal textwidth=78
augroup END

" Auto-format Rust on save via rust.vim
let g:rustfmt_autosave = 1

" =============================================================================
" Cheat Sheet
" =============================================================================
command! Cheatsheet execute 'tabnew ~/.vim/cheatsheet.md' | MarkdownPreview
