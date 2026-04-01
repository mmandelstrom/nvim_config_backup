-- ~/.config/nvim/lua/plugins/clangd.lua
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
        -- behåll fallback-style=none om du hade det
        cmd = { "clangd", "--fallback-style=none" },
        on_attach = function(client, bufnr)
          if vim.lsp.inlay_hint then
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr }) -- ✅ på igen
          end
        end,
      },
    },
  },
}
