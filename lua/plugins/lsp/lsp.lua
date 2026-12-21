local lsp_config = {
  on_attach = function(client, bufnr)
    if require("utils").is_plugin_installed("lsp_signature.nvim") then
      require("lsp_signature").on_attach({
        hint_prefix = "",
      })
    end

    -- If there is a code formatter installed with null-ls
    -- use that as default formatter.
    -- null-ls is archived, so guard the require in case it is missing.
    local ok, formatters = pcall(require, "plugins.lsp.utils")
    if ok then
      local client_filetypes = client.config.filetypes or {}
      for _, filetype in ipairs(client_filetypes) do
        if #vim.tbl_keys(formatters.list_registered_formatters(filetype)) > 0 then
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end
      end
    end
  end,
}

-- NOTE: Neovim 0.11 removed vim.lsp.with() and
-- vim.lsp.diagnostic.on_publish_diagnostics. Inline diagnostic text is now
-- configured globally with vim.diagnostic.config().
vim.diagnostic.config({
  virtual_text = false,
})

if require("utils").is_plugin_installed("cmp-nvim-lsp") then
  lsp_config["capabilities"] = require("cmp_nvim_lsp").default_capabilities()
end

-- NOTE: Neovim 0.11 replaced the require("lspconfig") setup framework with
-- vim.lsp.config()/vim.lsp.enable(). Settings shared by every server go into
-- the "*" config, and servers installed with mason are enabled by name.
vim.lsp.config("*", lsp_config)

local present, mason_lspconfig = pcall(require, "plugins.mason_lspconfig")
if present then
  for _, server in pairs(mason_lspconfig.get_installed_servers()) do
    vim.lsp.enable(server)
  end
end

if require("user_settings").config.lsp ~= nil then
  require("user_settings").config.lsp()
end