local present, aerial = pcall(require, "aerial")
if not present then
  return
end

-- NOTE: aerial.nvim replaces the archived symbols-outline.nvim. It keeps the
-- old CodeArt behavior: outline on the right, indent guides and highlighting
-- of the symbol under the cursor. The backend is chosen automatically
-- (LSP when a server is attached, treesitter otherwise).
aerial.setup({
  layout = {
    default_direction = "right",
    min_width = 30,
  },
  show_guides = true,
  highlight_on_hover = true,
})