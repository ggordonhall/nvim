return {
  "nvim-tree/nvim-tree.lua",
  config = function()
    require("nvim-tree").setup({
      -- Only enable diagnostics, keep default icons
      diagnostics = {
        enable = true,
      },
      -- Disable window picker to open files in current window
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
        },
      },
    })
  end,
}
