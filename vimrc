colorscheme evening
let mapleader=" "
set backspace=2

" turn on line number
set nu


set guifont=Monospace\ 14

" high lighe syntax
syntax on
filetype on
filetype indent on
filetype plugin on
filetype plugin indent on
set hlsearch
set incsearch
set ignorecase
set smartcase
set scrolloff=5
set relativenumber
set directory=/tmp
set backupdir=/tmp
set encoding=utf-8

" tab key settings
set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2

" show the command typed
set showcmd

" underline 
set cursorline

" wrap the line when there is no enough space
" set wrap

" auto complete command when hit tab key
set wildmenu

" search short cut
" map s <nop>
" seatch down
map <leader>s *N
" book mark, tag mark: mm
map <leader>m 'm

map <S-j> 10j
map <S-k> 10k

" select all
map <C-a> ggVG
" split screen
map <leader>sl :set splitright<CR>:vsplit<CR>
map <leader>sh :set nosplitright<CR>:vsplit<CR>
map <leader>sj :set splitbelow<CR>:split<CR>
map <leader>sk :set nosplitright<CR>:split<CR>

map <leader>h <C-w>h
map <leader>j <C-w>j
map <leader>k <C-w>k
map <leader>l <C-w>l

" tab option
map <leader>tab :tabe<CR>
map <leader>w :+tabnext<CR>
map <leader>q :-tabnext<CR>

map <leader>o ? <CR>vf y<Esc>:tabe<CR>:e <C-r>0<CR>:noh<CR>

map <leader>u ?^[a-zA-z].*<CR>
" exit
" map <leader>q :q<CR>

" exe
map <leader>a @a

" create fold
map <leader>f zf'm

" plug-in coc.nvim
" use tab to complete
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ <SID>check_back_space() ? "\<TAB>" :
      \ coc#refresh()
inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

function! s:check_back_space() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" <CR> to select compliete
" inoremap <silent><expr> <cr> pumvisible() ? coc#_select_confirm()
"                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"


" plug-in  nerdTree
map <F3> :NERDTreeMirror<CR>
map <F3> :NERDTreeToggle<CR>

" goto instance defination
map <leader>d mm:?^[a-zA-Z]<CR>

" delete high light
map <leader>t :set filetype=txt<CR>

vnoremap // y/<c-r>"<cr>

" vim-airline configurations
let g:airlines#extensions#tabline#enabled = 1
let g:airlines#extensions#tabline#formatter = 'unique_tail'

let g:coc_node_path = '/pkg/OSS-node-/12.18.2/x86_64-linux3.10-glibc2.17/bin/node'

call plug#begin('~/.vim/plugged')

Plug 'neoclide/coc.nvim', { 'branch': 'master', 'do': 'yarn install --frozen-lockfile' }
" Initialize plugin system
call plug#end()


" comment
map <leader>c 0i//<Esc>j

" run code with <F5>
map <F5> :call CompileRunGcc()<CR>
    func! CompileRunGcc()
        exec "w"
if &filetype == 'c'
            exec "!g++ % -o %<"
            exec "!time ./%<"
elseif &filetype == 'cpp'
            exec "!g++ % -o %<"
            exec "!time ./%<"
elseif &filetype == 'java'
            exec "!javac %"
            exec "!time java %<"
elseif &filetype == 'sh'
            :!time bash %
elseif &filetype == 'python'
            exec "!time python %"
elseif &filetype == 'html'
            exec "!firefox % &"
elseif &filetype == 'go'
    "        exec "!go build %<"
            exec "!time go run %"
elseif &filetype == 'mkd'
            exec "!~/.vim/markdown.pl % > %.html &"
            exec "!firefox %.html &"
endif
    endfunc
