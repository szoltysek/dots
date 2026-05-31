local is_vscode = vim.g.vscode ~= nil

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

  {
    "Mofiqul/vscode.nvim",
    lazy = is_vscode,
    priority = 1000,
    config = function()
      if not is_vscode then 
        vim.g.vscode_style = "dark" 
        vim.cmd([[colorscheme vscode]])
      end
    end,
  },

  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    enabled = not is_vscode,
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          diagnostics = "nvim_lsp",
          offsets = {
            {
              filetype = "neo-tree",
              text = "EXPLORER",
              text_align = "left",
              separator = true
            }
          },
        }
      })
      vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>")
      vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>")
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    enabled = not is_vscode,
    config = function()
      require("lualine").setup({
        options = {
          theme = "vscode",
          component_separators = { left = "|", right = "|" },
          section_separators = { left = "", right = "" },
        }
      })
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      
      ts.install({ "lua", "vim", "nix", "python", "c", "markdown" })
    end,
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          if not is_vscode then
            pcall(vim.treesitter.start)
          end
        end,
      })
    end,
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    enabled = not is_vscode,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        window = {
          position = "left",
          width = 30,
        }
      })
      vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { silent = true })
    end
  },

})
