require "nvchad.options"

-- add yours here!

local o = vim.o

-- Better search experience
o.ignorecase = true     -- Ignore case when searching
o.smartcase = true      -- Unless uppercase is used
o.inccommand = "split"  -- Preview substitutions live

-- Performance
o.updatetime = 100      -- Faster completion
o.timeoutlen = 400      -- Faster key sequence completion

-- Better editing experience
o.scrolloff = 8         -- Keep 8 lines visible when scrolling
o.sidescrolloff = 8     -- Keep 8 columns visible when scrolling
o.wrap = false          -- Don't wrap lines

-- Persistent undo
o.undofile = true       -- Save undo history

-- Split behavior
o.splitright = true     -- Split windows to the right
o.splitbelow = true     -- Split windows below
