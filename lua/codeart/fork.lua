-- Customizations of nico97118/CodeArt. Keep upstream's core intact so future
-- merges only have to preserve the two small hooks in defaults.lua and init.lua.
local M = {}

function M.apply_defaults(defaults)
  defaults.disable_plugins.outline = true
  defaults.config.lsp = function()
    vim.lsp.enable("perlnavigator")
  end
  defaults.config.dashboard = {
    config = {
      header = {
        "██████                        ██████",
        "██████████  ████████████████  ██████████",
        "██████████████                ██████████████",
        "████████                            ████████",
        "██████                                ██████",
        "██                                    ██",
        "██                                    ██",
        "██        ██████            ██████        ██",
        "██      ██████████        ██████████      ██",
        "██    ████████  ██        ██  ████████    ██",
        "██    ████████  ██        ██  ████████    ██",
        "██    ██████████            ██████████    ██",
        "██      ██████      ████      ██████      ██",
        "██                ████                ██",
        "████████  ▒▒▒▒▒▒        ▒▒▒▒▒▒  ████████",
        "████████████▒▒▒▒▒▒▒▒    ▒▒▒▒▒▒▒▒████████████",
        "██████████████▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒██████████████",
        "██████████████▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒██████████████",
        "██████████████▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒██████████████",
        "████████████▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒████████████",
        "████████  ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒  ████████",
        "▒▒▒▒▒▒▒▒▒▒▒▒",
        "▒▒▒▒▒▒▒▒",
        "▒▒▒▒",
      },
    },
  }

  vim.list_extend(defaults.additional_plugins, {
    {
      "MeanderingProgrammer/render-markdown.nvim",
      ft = "markdown",
      cmd = "RenderMarkdown",
      dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
      keys = {
        { "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", desc = "Render: toggle all" },
        { "<leader>mR", "<cmd>RenderMarkdown buf_toggle<cr>", desc = "Render: toggle this buffer" },
      },
      opts = {},
    },
    {
      "selimacerbas/mdkite.nvim",
      ft = { "markdown", "mermaid" },
      cmd = "MdKite",
      dependencies = { "selimacerbas/kitehost.nvim" },
      keys = {
        { "<leader>mps", "<cmd>MdKite start<cr>", desc = "Start browser preview" },
        { "<leader>mpS", "<cmd>MdKite stop<cr>", desc = "Stop browser preview" },
        { "<leader>mpr", "<cmd>MdKite refresh<cr>", desc = "Refresh browser preview" },
        { "<leader>mpt", "<cmd>MdKite toggle<cr>", desc = "Toggle browser preview" },
      },
      opts = {},
    },
    {
      "stevearc/aerial.nvim",
      cmd = {
        "AerialToggle",
        "AerialOpen",
        "AerialOpenAll",
        "AerialClose",
        "AerialNavOpen",
        "AerialNavToggle",
        "AerialNavClose",
        "AerialShowQuery",
        "AerialFocus",
        "AerialNext",
        "AerialPrev",
        "AerialFirst",
        "AerialLast",
        "AerialBack",
        "AerialForward",
        "AerialInfo",
      },
      keys = { { "<leader>lo", "<cmd>AerialToggle<cr>", desc = "Symbol outline" } },
      opts = {
        layout = { default_direction = "right", min_width = 30 },
        show_guides = true,
        highlight_on_hover = true,
      },
    },
  })
  table.insert(defaults.extra_which_keys, {
    {
      { "<leader>m", group = "Markdown" },
      { "<leader>mp", group = "Preview (browser)" },
    },
    { mode = "n" },
  })
end

function M.setup_filetypes()
  vim.filetype.add({
    extension = { MD = "markdown", Md = "markdown", MARKDOWN = "markdown" },
  })
end

return M
