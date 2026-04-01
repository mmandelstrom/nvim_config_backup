return {
  "neovim/nvim-lspconfig",
  dependencies = { "Aietes/esp32.nvim" },
  opts = function(_, opts)
    opts.servers = opts.servers or {}

    local util = require("lspconfig.util")
    local esp = require("esp32")

    local esp_root = function(fname)
      return util.root_pattern("sdkconfig", "sdkconfig.defaults", ".idf-python-env")(fname)
    end

    local normal_clangd = opts.servers.clangd or {}

    opts.servers.clangd = vim.tbl_deep_extend("force", normal_clangd, {
      root_dir = function(fname)
        return esp_root(fname) or util.root_pattern(".git", "compile_commands.json", "compile_flags.txt")(fname)
      end,

      cmd = function(dispatchers, config)
        local root = config.root_dir

        if root and esp_root(root) then
          return {
            "/home/marcus/.espressif/tools/esp-clang/esp-20.1.1_20250829/esp-clang/bin/clangd",
            "--header-insertion=never",
          }
        end

        return {
          "clangd",
          "--header-insertion=never",
        }
      end,

      on_new_config = function(new_config, new_root_dir)
        if esp_root(new_root_dir) then
          local esp_cfg = esp.lsp_config()
          new_config = vim.tbl_deep_extend("force", new_config, esp_cfg)
          new_config.cmd = {
            "/home/marcus/.espressif/tools/esp-clang/esp-20.1.1_20250829/esp-clang/bin/clangd",
            "--header-insertion=never",
          }
        end
      end,
    })

    return opts
  end,
}
