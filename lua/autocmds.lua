require "nvchad.autocmds"

-- Cargo check on save for Rust files
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.rs",
  callback = function()
    -- Run cargo check asynchronously
    vim.fn.jobstart({"cargo", "check", "--message-format=short"}, {
      on_stdout = function(_, data)
        if data then
          -- Filter out empty lines
          local messages = {}
          for _, line in ipairs(data) do
            if line ~= "" then
              table.insert(messages, line)
            end
          end
          
          -- Display messages if any
          if #messages > 0 then
            vim.notify(table.concat(messages, "\n"), vim.log.levels.INFO, { title = "Cargo Check" })
          end
        end
      end,
      on_stderr = function(_, data)
        if data then
          -- Filter out empty lines
          local errors = {}
          for _, line in ipairs(data) do
            if line ~= "" then
              table.insert(errors, line)
            end
          end
          
          -- Display errors if any
          if #errors > 0 then
            vim.notify(table.concat(errors, "\n"), vim.log.levels.ERROR, { title = "Cargo Check Error" })
          end
        end
      end,
      on_exit = function(_, exit_code)
        if exit_code == 0 then
          vim.notify("✓ Cargo check passed", vim.log.levels.INFO, { title = "Cargo Check" })
        end
      end,
    })
  end,
  desc = "Run cargo check on Rust file save",
})
