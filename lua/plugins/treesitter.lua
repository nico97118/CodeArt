local present, treesitter = pcall(require, "nvim-treesitter")
if not present then
  return
end

-- NOTE: The nvim-treesitter main branch removed the `nvim-treesitter.configs`
-- module that older CodeArt versions relied on. Highlighting and folding are
-- now provided by Neovim itself: we only need to start treesitter for buffers
-- that have a parser installed.
--
-- Install parsers with :TSInstall (e.g. :TSInstall c lua bash).
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    -- vim.treesitter.start() raises an error when no parser is available for
    -- the buffer's filetype, so guard it with pcall.
    if pcall(vim.treesitter.start, ev.buf) then
      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo.foldmethod = "expr"

      -- Tree-sitter based indentation (experimental in nvim-treesitter).
      -- The old CodeArt config disabled it for python, keep that behavior.
      if ev.match ~= "python" then
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end
  end,
})
