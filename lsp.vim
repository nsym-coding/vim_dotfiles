" Enable diagnostics highlighting
let lspOpts = #{autoHighlightDiags: v:true}
autocmd User LspSetup call LspOptionsSet(lspOpts)
let lspServers = [
      \ #{
      \   name: 'rust-analyzer',
      \   filetype: ['rust'],
      \   path: 'rust-analyzer',
      \   args: []
      \ },
      \ #{
      \   name: 'tsserver',
      \   filetype: ['typescript', 'typescriptreact', 'javascript', 'javascriptreact'],
      \   path: 'typescript-language-server',
      \   args: ['--stdio']
      \ },
       \ #{
      \   name: 'gopls',
      \   filetype: ['go'],
      \   path: 'gopls',
      \   args: []
      \ },
      \ #{
      \   name: 'pyright',
      \   filetype: ['python'],
      \   path: 'pyright-langserver',
      \   args: ['--stdio']
      \ },
      \ #{
      \   name: 'clangd',
      \   filetype: ['c', 'cpp', 'objc', 'objcpp'],
      \   path: 'clangd',
      \   args: []
      \ },
      \ #{
      \   name: 'zls',
      \   filetype: ['zig'],
      \   path: 'zls',
      \   args: []
      \ }
      \ ]

autocmd User LspSetup call LspAddServer(lspServers)

" Key mappings
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap gl :LspDiag current<CR>
nnoremap <leader>nd :LspDiag next \| LspDiag current<CR>
nnoremap <leader>pd :LspDiag prev \| LspDiag current<CR>
inoremap <silent> <C-Space> <C-x><C-o>

" Set omnifunc for completion
autocmd FileType rust setlocal omnifunc=lsp#complete
autocmd FileType go           setlocal omnifunc=lsp#complete
autocmd FileType python       setlocal omnifunc=lsp#complete
autocmd FileType zig          setlocal omnifunc=lsp#complete
autocmd FileType c,cpp,objc,objcpp setlocal omnifunc=lsp#complete
autocmd FileType javascript,typescript,javascriptreact,typescriptreact setlocal omnifunc=lsp#complete

" Custom diagnostic sign characters
autocmd User LspSetup call LspOptionsSet(#{
    \   diagSignErrorText: '✘',
    \   diagSignWarningText: '▲',
    \   diagSignInfoText: '»',
    \   diagSignHintText: '⚑',
    \ })
