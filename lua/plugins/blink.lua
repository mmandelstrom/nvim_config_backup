-- ~/.config/nvim/lua/plugins/blink.lua
return {
  {
    "saghen/blink.cmp",
    opts = {
      -- bara LSP-källa (inga buffer/path/snippets/ai)
      sources = {
        default = { "lsp" },
      },
      completion = {
        ghost_text = { enabled = false },
        documentation = { auto_show = false },
      },
      signature = { enabled = false },
    },
  },

  -- (ofarligt att ha med även om de inte är installerade)
  { "supermaven-inc/supermaven-nvim", enabled = false },
  { "zbirenbaum/copilot.lua", enabled = false },
  { "Exafunction/codeium.nvim", enabled = false },
}
