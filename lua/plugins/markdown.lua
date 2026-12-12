return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "norg", "rmd", "org", "codecompanion" },
    opts = {
      -- Mimics LazyVim's markdown configuration (see
      -- lazyvim.org/extras/lang/markdown) and stays in sync with it
      preset = "lazy",
    },
    config = function(_, opts)
      require("render-markdown").setup(opts)

      -- Toggle rendered view: <leader>um
      vim.keymap.set("n", "<leader>um", require("render-markdown").toggle, {
        desc = "Toggle Render Markdown",
      })
    end,
  },
}