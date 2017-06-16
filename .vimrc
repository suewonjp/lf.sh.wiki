set filetype=markdown

setlocal spell spelllang=en_us

nnoremap <f8> :wa \| !./gollumctl start<CR>
nnoremap <f9> :!./gollumctl stop<CR>

