" Set leader key
let mapleader = " "

" Open netrw with cd
nnoremap <leader>cd :Ex<CR>

" Turn off highlighting after search
nnoremap <leader>nh :nohl<CR>

" Bracket pairing - ensures cursor is in the middle of brackets
inoremap <> <><Left>
inoremap () ()<Left>
inoremap {} {}<Left>
inoremap [] []<Left>
inoremap "" ""<Left>
inoremap '' ''<Left>
inoremap `` ``<Left>
