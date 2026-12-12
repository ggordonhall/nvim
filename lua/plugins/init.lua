return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- format on save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "mrcjkb/rustaceanvim",
    version = "^6", -- Recommended
    lazy = false, -- This plugin is already lazy
    config = function()
      vim.g.rustaceanvim = {
        server = {
          settings = {
            ["rust-analyzer"] = {
              check = {
                command = "clippy",
              },
              inlayHints = {
                enable = true,
                showParameterNames = true,
                parameterHintsPrefix = "<- ",
                otherHintsPrefix = "=> ",
              },
            },
          },
        },
      }
    end,
  },

  {
    "rust-lang/rust.vim",
    ft = "rust",
    init = function()
      -- Disabled autosave as we're using conform.nvim for formatting
      vim.g.rustfmt_autosave = 0
    end,
  },

  {
    "saecki/crates.nvim",
    tag = "stable",
    ft = { "toml" },
    config = function()
      require("crates").setup {
        completion = {
          cmp = {
            enabled = true,
          },
        },
      }

      require("cmp").setup.buffer {
        sources = { { name = "crates" } },
      }
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup {
        ensure_installed = { "basedpyright" },
        automatic_installation = true,
      }
    end,
  },

  -- Copilot setup with cmp integration
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup {
        panel = {
          enabled = true,
          auto_refresh = false,
          keymap = {
            jump_prev = "[[",
            jump_next = "]]",
            accept = "<CR>",
            refresh = "gr",
            open = "<M-CR>",
          },
          layout = {
            position = "bottom", -- | top | left | right
            ratio = 0.4,
          },
        },
        suggestion = {
          enabled = true,
          auto_trigger = true,
          debounce = 300,
          keymap = {
            -- Disable built-in accept; handled by smart <Tab> mapping below
            accept = false,
            accept_word = false,
            accept_line = false,
            next = "<M-]>",
            prev = "<M-[>",
            dismiss = "<C-]>",
          },
        },
        filetypes = {
          yaml = false,
          markdown = false,
          help = false,
          gitcommit = false,
          gitrebase = false,
          hgcommit = false,
          svn = false,
          cvs = false,
          ["."] = false,
        },
        copilot_node_command = "node", -- Node.js version must be > 18.x
        server_opts_overrides = {},
      }

      local function feed_tab()
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", false)
      end

      -- Smart <Tab>: accept a visible Copilot suggestion, otherwise a real tab.
      -- When Copilot is disabled or no suggestion is shown, nothing is visible,
      -- so <Tab> always falls back to inserting a literal tab.
      vim.keymap.set("i", "<Tab>", function()
        local suggestion = require "copilot.suggestion"
        if suggestion.is_visible() then
          suggestion.accept()
        else
          feed_tab()
        end
      end, { desc = "Copilot accept or literal Tab", silent = true })

      -- Escape hatch: force a literal tab even when a suggestion is visible.
      vim.keymap.set("i", "<S-Tab>", feed_tab, { desc = "Insert literal Tab", silent = true })
    end,
  },

  -- Override default cmp configuration
  {
    "hrsh7th/nvim-cmp",
    opts = function()
      return require "configs.cmp"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "python",
        "rust",
        "toml",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
      },
    },
  },

  {
    "okuuva/auto-save.nvim",
    event = { "InsertLeave" },
    opts = {
      enabled = true,
      trigger_events = {
        immediate_save = { "BufLeave", "FocusLost" },
        defer_save = { "InsertLeave" },
        cancel_deferred_save = { "InsertEnter" },
      },
      write_all_buffers = false,
      debounce_delay = 2000,
      condition = function(buf)
        local fn = vim.fn
        local utils = require "auto-save.utils.data"

        if fn.getbufvar(buf, "&modifiable") == 1 and utils.not_in(fn.getbufvar(buf, "&filetype"), {}) then
          return true
        end
        return false
      end,
      callbacks = {
        before_saving = function()
          -- Disable format on save for auto-save
          vim.g.disable_autoformat = true
        end,
        after_saving = function()
          -- Re-enable format on save after auto-save
          vim.g.disable_autoformat = false
        end,
      },
    },
  },
}
