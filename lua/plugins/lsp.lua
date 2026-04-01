return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          cmd = {
            "clangd",
            "--header-insertion=never",
          },
          on_attach = function(client, bufnr)
            client.server_capabilities.documentFormattingProvider = true

            -- Format on save
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = bufnr,
              callback = function()
                vim.lsp.buf.format({
                  async = false,
                  filter = function(c)
                    return c.name == "clangd"
                  end,
                })
              end,
            })
          end,
        },
      },
    },
  },
}
