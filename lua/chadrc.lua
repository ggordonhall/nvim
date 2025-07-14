-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "onedark",

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

-- M.nvdash = { load_on_startup = true }
M.ui = {
  statusline = {
    modules = {
      file = function()
        local utils = require "nvchad.stl.utils"
        local sep_style = require("nvconfig").ui.statusline.separator_style
        local sep_r = utils.separators[sep_style]["right"]

        local icon = "󰈚"
        local path = vim.api.nvim_buf_get_name(utils.stbufnr())
        local name = ""

        if path == "" then
          name = "Empty"
        else
          -- Get relative path from current working directory
          name = vim.fn.fnamemodify(path, ":.")

          local devicons_present, devicons = pcall(require, "nvim-web-devicons")
          if devicons_present then
            local filename = path:match "([^/\\]+)[/\\]*$"
            local ft_icon = devicons.get_icon(filename)
            icon = (ft_icon ~= nil and ft_icon) or icon
          end
        end

        return "%#St_file# " .. icon .. " " .. name .. " %#St_file_sep#" .. sep_r
      end,
    },
  },
}

return M
