require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("t", "<C-Space>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- VSCode-like keybindings for common actions
map("n", "<leader>.", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "Find files (VSCode style)" })

-- Terminal toggle (horizontal only)
map("n", "<C-q>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "Toggle horizontal terminal" })

-- Terminal mode mappings
map("t", "<C-q>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "Toggle terminal from terminal mode" })

-- Go to definition/references (LSP + Rustacean)
map("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { desc = "Go to definition" })
map("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", { desc = "Go to declaration" })
map("n", "gr", "<cmd>Telescope lsp_references<CR>", { desc = "Go to references" })
map("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", { desc = "Go to implementation" })
map("n", "gt", "<cmd>lua vim.lsp.buf.type_definition()<CR>", { desc = "Go to type definition" })

-- Project-wide search with ripgrep
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep search" })
map("n", "<leader>fw", "<cmd>Telescope grep_string<CR>", { desc = "Search word under cursor" })

-- Search within current file
map("n", "<leader>ff", "/", { desc = "Search in current file" })

-- Navigation within search results
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

-- Clear search highlighting
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "Clear search highlighting" })

-- File navigation (VSCode-style)
map("n", "<C-w>", "<cmd>bd<CR>", { desc = "Close current buffer" })
map("n", "<C-S-w>", "<cmd>bd!<CR>", { desc = "Force close current buffer" })
map("n", "<C-tab>", "<cmd>bn<CR>", { desc = "Next buffer" })
map("n", "<C-S-tab>", "<cmd>bp<CR>", { desc = "Previous buffer" })

-- Quick save (VSCode Ctrl+S)
map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
map("i", "<C-s>", "<Esc><cmd>w<CR>a", { desc = "Save file (insert mode)" })

-- Rename (VSCode F2)
map("n", "<F2>", "<cmd>lua vim.lsp.buf.rename()<CR>", { desc = "Rename symbol" })
map("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", { desc = "Rename symbol" })

-- Format code (VSCode Shift+Alt+F)
map("n", "<S-A-f>", "<cmd>lua vim.lsp.buf.format()<CR>", { desc = "Format code" })
map("n", "<leader>fm", "<cmd>lua vim.lsp.buf.format()<CR>", { desc = "Format code" })

-- Toggle inlay hints
map("n", "<leader>ih", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

-- Copilot commands
map("n", "<leader>cs", "<cmd>Copilot status<CR>", { desc = "Copilot status" })
map("n", "<leader>cp", "<cmd>Copilot panel<CR>", { desc = "Copilot panel" })


-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
