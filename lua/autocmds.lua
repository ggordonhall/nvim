require "nvchad.autocmds"

-- Add any custom autocmds here

vim.api.nvim_create_user_command("TSRestart", function()
  local bufnr = vim.api.nvim_get_current_buf()
  vim.treesitter.stop(bufnr)
  pcall(vim.treesitter.start, bufnr)
end, { desc = "Restart Tree-sitter highlighting for the current buffer" })

local auto_reload_group = vim.api.nvim_create_augroup("auto_reload_files", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = auto_reload_group,
  callback = function()
    if vim.bo.buftype == "" then
      vim.cmd.checktime()
    end
  end,
})

-- Enable inlay hints globally on startup
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client.server_capabilities.inlayHintProvider then
      vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
    end
  end,
})
