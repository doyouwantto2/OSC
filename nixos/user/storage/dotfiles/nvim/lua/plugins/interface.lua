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
        pane_gap = 4,
        preset = {
          header = {
            [[
███████╗███╗   ███╗██╗██╗   ██╗ █████╗ ██████╗ ██╗  ██╗ ██████╗███████╗
██╔════╝████╗ ████║██║╚██╗ ██╔╝██╔══██╗╚════██╗██║  ██║██╔════╝╚════██║
█████╗  ██╔████╔██║██║ ╚████╔╝ ███████║ █████╔╝███████║███████╗    ██╔╝
██╔══╝  ██║╚██╔╝██║██║  ╚██╔╝  ██╔══██║██╔═══╝ ╚════██║██╔═══██╗  ██╔╝ 
███████╗██║ ╚═╝ ██║██║   ██║   ██║  ██║███████╗     ██║╚██████╔╝  ██║  
╚══════╝╚═╝     ╚═╝╚═╝   ╚═╝   ╚═╝  ╚═╝╚══════╝     ╚═╝ ╚═════╝   ╚═╝  
            ]],
          },
          keys = {
            {
              icon = " ",
              key = "f",
              desc = "Find File",
              action = ":lua Snacks.dashboard.pick('files')",
            },
            {
              icon = "󰱼 ",
              key = "g",
              desc = "Find Text",
              action = ":lua Snacks.dashboard.pick('live_grep')",
            },
            {
              icon = " ",
              key = "r",
              desc = "Recent Files",
              action = ":lua Snacks.dashboard.pick('oldfiles')",
            },
            {
              icon = " ",
              key = "n",
              desc = "New File",
              action = ":ene | startinsert",
            },
            {
              icon = " ",
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            {
              icon = "󰒲 ",
              key = "l",
              desc = "Lazy",
              action = ":Lazy",
            },
            {
              icon = " ",
              key = "q",
              desc = "Quit",
              action = ":qa",
            },
          },
        },
        sections = {
          {
            section = "terminal",
            cmd = "chafa "
              .. vim.fn.shellescape(vim.fn.expand("~/.config/wallpapers/Shigatsu.jpg"))
              .. " --format symbols --symbols vhalf --size 40x20 --stretch; sleep .1",
            height = 22,
            padding = 1,
          },
          {
            pane = 2,
            {
              section = "keys",
              gap = 1,
              padding = 1,
            },
            {
              section = "startup",
            },
          },
        },
      },
    },
  },
}
