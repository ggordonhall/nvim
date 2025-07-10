return {
  "nvim-tree/nvim-tree.lua",
  config = function()
    require("nvim-tree").setup({
      -- Only enable diagnostics, keep default icons
      diagnostics = {
        enable = true,
      },
    })
  end,
}
