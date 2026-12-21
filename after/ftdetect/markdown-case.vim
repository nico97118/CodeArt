" Neovim's built-in markdown detection is case-sensitive: *.MD and *.Md files
" match nothing and fall through to the content-based scripts.vim heuristic,
" which guesses 'conf' for files starting with '#' (a markdown heading!).
" Map the uppercase markdown extensions explicitly.
"
" Use :set (not :setf) so this rule wins even when scripts.vim already ran
" and assigned a filetype first.
augroup markdown_case_ftdetect
  autocmd!
  autocmd BufRead,BufNewFile *.MD,*.Md,*.MARKDOWN set filetype=markdown
augroup END