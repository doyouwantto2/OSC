return {
  {
    "tribela/transparent.nvim",
    event = "VimEnter",
    opts = {
      auto = true,
      extra_groups = {
        "NormalFloat",
        "FloatBorder",
      },
    },
    config = function(_, opts)
      require("transparent").setup(opts)

      vim.api.nvim_create_autocmd("User", {
        pattern = "AvanteSetup",
        callback = function()
          require("transparent").clear_prefix("Avante")
        end,
      })
    end,
  },

  {
    "neanias/everforest-nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("everforest").setup({
        background = "soft",
        transparent_background_level = 1,
      })
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },

  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        enabled = true,
        width = 60,
        preset = {
          header = [[
___________       .__                ________    _____    _________________ 
\_   _____/ _____ |__|___.__._____   \_____  \  /  |  |  /  _____/\______  \
 |    __)_ /     \|  <   |  |\__  \   /  ____/ /   |  |_/   __  \     /    /
 |        \  Y Y  \  |\___  | / __ \_/       \/    ^   /\  |__\  \   /    / 
/_______  /__|_|  /__|/ ____|(____  /\_______ \____   |  \_____  /  /____/  
        \/      \/    \/          \/         \/    |__|        \/           
          ]],
          keys = {},
        },
        sections = {
          { section = "header", padding = 2 },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup", padding = 1 },
        },
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, {
        function()
          return "😄"
        end,
      })
    end,
  },
}
