require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

-- Unmap Ctrl+C from yank all
vim.keymap.del("n", "<C-c>")

map("n", "<leader>ya", ":%y+<CR>", { desc = "Yank all to clipboard" })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Close current buffer" })
map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Delete lines without yanking
map("n", "<leader>d", '"_dd', { desc = "Delete without yanking" })
map("v", "<leader>d", '"_d', { desc = "Delete selection without yanking" })
map("n", "<leader>dw", '"_dw', { desc = "Delete word without yanking" })
map("n", "<leader>df", '"_ggdG', { desc = "Delete entire file without yanking" })

-- Terminal toggle (horizontal only)
map("n", "<C-q>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "Toggle horizontal terminal" })

-- Terminal mode mappings
map("t", "<C-Space>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
map("t", "<C-w>", "<C-\\><C-n><C-w>", { desc = "Exit terminal and enter window mode" })

-- Exit terminal mode and resize
map("t", "<C-S-Up>", "<C-\\><C-n>:resize +4<CR>", { desc = "Increase window height" })
map("t", "<C-S-Down>", "<C-\\><C-n>:resize -2<CR>", { desc = "Decrease window height" })
map("t", "<C-S-Right>", "<C-\\><C-n>:vertical resize -2<CR>", { desc = "Decrease window width" })
map("t", "<C-S-Left>", "<C-\\><C-n>:vertical resize +2<CR>", { desc = "Increase window width" })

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
map("n", "<leader>.", "<cmd>Telescope find_files hidden=true<CR>", { desc = "Find files including hidden" })

-- Search within current file
map("n", "<leader>ff", "/", { desc = "Search in current file" })

-- Toggle comment lines and selections
map("n", "<C-/>", "gcc", { desc = "Toggle comment line", remap = true })
map("v", "<C-/>", "gc", { desc = "Toggle comment selection", remap = true })

-- Navigation within search results
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

-- Clear search highlighting
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "Clear search highlighting" })

-- File navigation (VSCode-style)
map("n", "<C-S-w>", "<cmd>bd!<CR>", { desc = "Force close current buffer" })
map("n", "<S-tab>", "<cmd>bp<CR>", { desc = "Previous buffer" })

-- Quick save (VSCode Cmd+S)
map("n", "<D-s>", "<cmd>w<CR>", { desc = "Save file" })
map("i", "<D-s>", "<Esc><cmd>w<CR>a", { desc = "Save file (insert mode)" })

-- Rename (VSCode F2)
map("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", { desc = "Rename symbol" })

-- Toggle inlay hints
map("n", "<leader>ih", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

-- Copilot commands
map("n", "<leader>cs", "<cmd>Copilot status<CR>", { desc = "Copilot status" })
map("n", "<leader>cp", "<cmd>Copilot panel<CR>", { desc = "Copilot panel" })

-- Resize windows (Option + arrows work well on macOS)
map("n", "<C-S-Up>", ":resize +4<CR>", { desc = "Increase window height" })
map("n", "<C-S-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-S-Right>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-S-Left>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Better indenting
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Quickfix navigation
map("n", "<leader>qp", ":cprevious<CR>", { desc = "Previous quickfix" })
map("n", "<leader>qn", ":cnext<CR>", { desc = "Next quickfix" })

-- Diagnostic navigation
map("n", "<leader>dp", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "<leader>dn", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- Move lines with Ctrl+j/k (vim-style movement)
map("n", "<C-k>", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<C-j>", ":m .-2<CR>==", { desc = "Move line up" })

-- Move multiple lines in visual mode
map("v", "<C-k>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<C-j>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Manual formatting
map("n", "<leader>fm", function()
  require("conform").format { async = true, lsp_fallback = true }
end, { desc = "Format file" })
