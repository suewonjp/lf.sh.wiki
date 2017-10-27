" vim: sw=2:

set filetype=markdown

set cpt+=k*.md

set wildignore+=.git/**,.trashcan/**

setlocal spell spelllang=en_us

nnoremap <f8> :wa \| !./gollumctl start<CR>
nnoremap <f9> :!./gollumctl stop<CR>

