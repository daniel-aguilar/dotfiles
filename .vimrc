set undofile
set directory=~/.vim/swap//
set backupdir=~/.vim/backup//
set undodir=~/.vim/undo//
for s:d in [&directory, &backupdir, &undodir]
  call mkdir(expand(s:d), 'p', 0700)
endfor

syntax on
set hidden
set showcmd
set autoread
set backspace=indent,eol,start
set laststatus=2
set noshowmode
set number
set nowrap
set ignorecase smartcase incsearch
set expandtab shiftwidth=2 tabstop=2
filetype plugin indent on
