let s:plugin_dir = expand('~/vim/plugged')

function! s:ensure(repo)
  let name = split(a:repo, '/')[-1]
  let path = s:plugin_dir . '/' . name

  if !isdirectory(path)
    if !isdirectory(s:plugin_dir)
      call mkdir(s:plugin_dir, 'p')
    endif
    execute '!git clone --depth=1 https://github.com/' . a:repo . ' ' . shellescape(path)
  endif

  execute 'set runtimepath+=' . fnameescape(path)
endfunction

" Your plugins
call s:ensure('junegunn/fzf')           " Fuzzy finder
call s:ensure('junegunn/fzf.vim')       " Fuzzy finder
call s:ensure('itchyny/lightline.vim')  " Status line
call s:ensure('itchyny/vim-gitbranch')  " Git branch info
call s:ensure('yegappan/lsp')           " LSP
call s:ensure('chase/focuspoint-vim')   " Color theme
call s:ensure('ajmwagar/vim-deus')      " Color theme
call s:ensure('cocopon/iceberg.vim')    " Color theme
call s:ensure('rakr/vim-two-firewatch') " Color theme
call s:ensure('prettier/vim-prettier')  " Prettier formatting
