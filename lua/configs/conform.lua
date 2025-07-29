local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    rust = { "rustfmt" },
    python = {
      "ruff_fix",
      "ruff_format",
      "ruff_organize_imports",
    },
  
    javascript = { "prettier" },
    typescript = { "prettier" },
    javascriptreact = { "prettier" },
    typescriptreact = { "prettier" },

    json = { "prettier" },
    css = { "prettier" },
    html = { "prettier" },
  },

  format_on_save = function(bufnr)
    -- Disable format on save during auto-save
    if vim.g.disable_autoformat then
      return
    end
    -- Only format on manual save
    return {
      timeout_ms = 500,
      lsp_fallback = true,
    }
  end,
}

return options
