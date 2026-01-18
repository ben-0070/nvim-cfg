:set relativenumber
:set autoindent
:set tabstop=4
:set shiftwidth=4
:set smarttab
:set softtabstop=4
:set mouse=a
:set cc=120
call plug#begin()

Plug 'https://github.com/vim-airline/vim-airline' " Status Bar
Plug 'http://github.com/tpope/vim-surround' " Surrounding ysw)
Plug 'https://github.com/preservim/nerdtree' " NerdTree
"Plug 'https://github.com/tpope/vim-commentary' " For Commenting gcc & gc
Plug 'https://github.com/ap/vim-css-color' " CSS Color Preview
Plug 'https://github.com/rafi/awesome-vim-colorschemes' " Retro Scheme
Plug 'https://github.com/ryanoasis/vim-devicons' " Developer Icons
"Plug 'https://github.com/tc50cal/vim-terminal' " Vim Terminal
"Plug 'https://github.com/terryma/vim-multiple-cursors' " CTRL + N for multiple cursors
Plug 'https://github.com/preservim/tagbar' " Tagbar for code navigation
Plug 'https://github.com/neoclide/coc.nvim'  " Auto Completion
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}  " We recommend updating the parsers on update
call plug#end()

nmap <F8> :TagbarToggle<CR>

:set completeopt-=preview " For No Previews

" ==========================
" Colorscheme Setup
" ==========================
if has("termguicolors")
  set termguicolors
endif

" Sonokai config
let g:sonokai_style = 'shusia'            " choose your favorite style
let g:sonokai_transparent_background = 1  " make background match terminal
colorscheme sonokai

nnoremap <C-f> :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTree<CR>
nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-l> :call CocActionAsync('jumpDefinition')<CR>
command! -nargs=0 Prettier :CocCommand prettier.forceFormatDocument

" air-line
let g:airline_powerline_fonts = 1

if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

" airline symbols
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ''

" Setting cursor to underline
" for all other modes no blinking
set guicursor=n-v-c:hor20-Cursor/lCursor-blinkon0
" blinking for insert mode
set guicursor+=i:hor20-Cursor/lCursor-blinkwait300-blinkoff200-blinkon200
" blinking for replace mode
set guicursor+=r:hor20-Cursor/lCursor-blinkwait300-blinkoff200-blinkon200

inoremap <expr> <Tab> pumvisible() ? coc#_select_confirm() : "<Tab>"
lua << EOF
require'nvim-treesitter.configs'.setup {
  highlight = { enable = true },
}
EOF
