local M = {}

-- TODO: Improve settings.
local map = require("utils").map
local which_key = require("utils").wk_add

-- WARN: Do not touch this table.
M.extra_which_keys = {}

-- Which-key group and descriptions for the Markdown preview keymaps
-- defined in maps.lua (mdkite.nvim lazy-loads on first use).
which_key({
  m = {
    name = "Markdown",
    p = {
      name = "Preview (browser)",
      s = { "<cmd>MdKite start<cr>", "Start browser preview" },
      S = { "<cmd>MdKite stop<cr>", "Stop browser preview" },
      r = { "<cmd>MdKite refresh<cr>", "Refresh browser preview" },
      t = { "<cmd>MdKite toggle<cr>", "Toggle browser preview" },
    },
    r = { "<cmd>RenderMarkdown toggle<cr>", "Render: toggle all" },
    R = { "<cmd>RenderMarkdown buf_toggle<cr>", "Render: toggle this buffer" },
  },
}, { prefix = "<leader>" }, M.extra_which_keys)

M.disable_plugins = {
  -- NOTE: Many plugins use this plugin as a dependency.
  -- I suggest to not remove this plugins.
  plenary = false,

  -- NOTE: These plugins are colorscheme. By default only
  -- enfocado is enabled. you can enable other by changing
  -- true to false.
  tokyonight = false,
  nightfly = false,
  moonfly = false,
  nord = false,
  onedark = false,
  nvim_enfocado = false,

  -- NOTE: These plugins are for debugging. You can install
  -- Some debug servers with dap_install but the list of those
  -- Are realy small. You can install debugger by your self and
  -- then configure it by your self so you can use nvim_dap and nvim_dap_ui
  -- without dap_install
  nvim_dap = false,
  dap_install = false,
  nvim_dap_ui = false,
  mason_nvim_dap = false,

  -- NOTE: these plugins are telescope and telescope extensions. fzf is for
  -- better searching experince and you can fuzzy find directories with
  -- telescope_find_directories
  telescope_fzf_native = false,
  telescope_find_directories = false,
  telescope = false,

  -- NOTE: scrollview is builtin scrollbar for CodeArt and
  -- And neoscroll is for scroll animation.
  scrollview = false,
  neoscroll = false,

  -- NOTE: nvim-cmp and luasnip are for code completion.
  nvim_cmp = false,
  luasnip = false,
  friendly_snippets = false,
  cmp_buffer = false,
  cmp_path = false,
  cmp_nvim_lsp = false,
  cmp_luasnip = false,
  cmp_nvim_lua = false,

  nvim_web_devicons = false,
  lualine = false,
  nvim_bufferline = false,
  indent_blankline = false,

  better_escape = true, -- For exiting from insert mode with jj and jk

  truezen = false,
  nvim_tree = false,
  treesitter = false,
  nvim_colorizer = false,
  alpha = false,
  nvim_lspconfig = false,
  mason = false,
  mason_lspconfig = false,
  lsp_installer = false,
  aerial = false,
  lsp_signature = false,
  toggleterm = false,
  fugitive = false,
  gitsigns = false,
  autopairs = false,
  nvim_ts_autotag = false,
  todo_comments = false,
  which_key = false,
  mkdir = false,
  comment = false,
  kommentary = false,
  ts_context_commentstring = false,
  vim_matchup = false,
  vim_resize = false,
}

M.additional_plugins = {
  -- You can put your additional plugins here.
  -- Syntax is like normal packer.nvim Syntax.
  -- If you need to set some settings for your plugins
  -- you must put configs in config = function() like below examples

  -- { "famiu/feline.nvim", branch = "develop" },

  -- "mhartington/formatter.nvim",

  -- { "crispgm/nvim-go", ft = "go" },

  -- {
  --   "iamcco/markdown-preview.nvim",
  --   ft = "markdown",
  --   run = ":call mkdp#util#install()",
  --   config = function()
  --     vim.g.mkdp_auto_close = 0
  --   end,
  -- },

  -- {
  --   "andweeb/presence.nvim",
  --   config = function()
  --     require("presence"):setup({
  --       log_level = "info", -- Log messages (one of the following: "debug", "info", "warn", "error")
  --       debounce_timeout = 5,
  --       blacklist = {}, -- file name, path, or workspace matches
  --     })
  --   end,
  "Mofiqul/vscode.nvim",
  -- },

  -- Render Markdown directly inside nvim buffers: headings, code blocks,
  -- tables, checkboxes, quotes, links, LaTeX. No browser needed.
  -- Mermaid diagrams are not rendered here: use mdkite.nvim (below) for those.
  -- Useful commands: :RenderMarkdown toggle / buf_toggle / preview.
  -- Docs: https://github.com/MeanderingProgrammer/render-markdown.nvim
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    cmd = "RenderMarkdown",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {},
  },

  -- Live Markdown preview in the browser: Mermaid diagrams, KaTeX math,
  -- scroll sync, syntax highlighting. Pure Lua, no npm/node needed.
  -- Complements render-markdown.nvim above: browser preview for Mermaid
  -- diagrams and heavy documents (<leader>mps to start, mpS to stop).
  -- Docs: https://github.com/selimacerbas/mdkite.nvim
  {
    "selimacerbas/mdkite.nvim",
    ft = { "markdown", "mermaid" },
    cmd = "MdKite",
    dependencies = { "selimacerbas/kitehost.nvim" },
    config = function()
      require("mdkite").setup({
        -- All options are optional, defaults shown:
        -- instance_mode = "takeover", -- "takeover" (one shared tab) or "multi" (tab per instance)
        -- port = 0,                   -- 0 = auto (8421 for takeover)
        -- open_browser = true,
        -- default_theme = "dark",     -- "dark" or "light"
        -- mermaid_renderer = "js",    -- "rust" needs the mmdr CLI (~400x faster diagrams)
      })

      -- The <leader>m* keymaps are defined in maps.lua (they lazy-load this
      -- plugin on first use) and described via user_settings.extra_which_keys.
    end,
  },
}

-- NOTE: here
-- Name of functions is exactly like config file in nvim/lua/plugins directory
-- the only diffrence is if in file name you have hifen(-) here you must
-- replace it with underline.
M.config = {
  -- NOTE: The null_ls() config function was removed along with null-ls.nvim
  -- (archived, broken on Neovim 0.11+). See :h vim.lsp.buf.format() and
  -- consider conform.nvim / nvim-lint for formatting and linting.

  lsp = function()
    -- NOTE: Servers installed through mason (clangd, pyright, ruff, ...) are
    -- enabled automatically by mason-lspconfig, so there is no need to set
    -- them up here anymore. The old require("lspconfig").<server>.setup()
    -- framework is deprecated; use vim.lsp.config()/vim.lsp.enable() instead.
    --
    -- Enable here the servers installed outside mason. Example: perlnavigator
    -- for Perl, installed with: npm i -g perlnavigator-server
    vim.lsp.enable("perlnavigator")
  end,
  -- treesitter = {
  --   highlight = {
  --     enable = true,
  --   },
  -- },

  -- user_lualine_style = 3, -- You can choose between predefined 1, 2, 3, 4 and 5
  -- or you can define your custome seperator like this.
  -- first item is for component seperator and second item is
  -- for section seperator.
  -- user_lualine_style = { { left = " ", right = " " }, { left = "", right = "" } },
  -- Obviously you can configure lualine entierly by your own like other plugins.

  -- user_indent_blankline_style = 3, -- You can choose between predefined 1, 2, 3, 4,5 and 6
  -- or you can use your favorite character.
  -- user_indent_blankline_style = "",
  -- TODO: Find a way to use configs without rerun of function more and more.
  other_configs = function()
    vim.cmd("colorscheme enfocado")
    -- Other settings here
    -- For examples for disabling line number:
    -- vim.opt.number = false
    -- vim.opt.relativenumber = false

    -- Or for changing terminal toggle mapping:
    -- first argument is mode of mapping. second argument is keymap.
    -- third argument is command. and last argument is optional argument like {expr = true}.
    -- map("n", "<C-t>", ":ToggleTerm<CR>")
    -- map("t", "<C-t>", ":ToggleTerm<CR>")

    -- This is example of how to make keymap and add it to
    -- which_keys(that pop of window on bottom of NeoVim that help you to find keymaps)
    -- This will make new group of keymaps names Something with two commands and they're describtions.
    -- with pressing `<leader> + s` you can trigger which keys to show you
    -- Something commands. with pressing e it will echo hello on command prompt at the end of NeoVim
    -- and with pressing f it will echo Goodbye on command prompt at the end of NeoVim
    -- wk_add(
    --   {
    --     s = {
    --       name = "Something",
    --       e = { ":echo 'Hello'<CR>", "Echo Hello" },
    --       f = { ":echo 'Goodbye'<CR>", "Echo Goodbye" },
    --     },
    --   },
    --   { prefix = "<leader>", mode = "v" } -- mode = "v" means it only works on visual mode.
    --   extra_which_keys
    -- )
  end,
}

-- return config
return M
