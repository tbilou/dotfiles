return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers.kotlin_language_server = { enabled = false }
      opts.servers.kotlin_lsp = {
        enabled = true,
        single_file_support = false,
      }
    end,
  },
  -- Prefer the LPS formatter instead of ktlint
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.kotlin = { lsp_format = "prefer" }
    end,
  },
}
