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
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    -- The second, empty lualine entry was merged into this one.
    opts = function(_, opts)
      -- This ensures that the original lualine configuration is modified,
      -- rather than being completely overwritten by an empty table.
      table.insert(opts.sections.lualine_x, {
        function()
          return "😄"
        end,
      })
    end,
  },

  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = {
      { "juansalvatore/git-dashboard-nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    },
    opts = function()
      local git_dashboard = require("git-dashboard-nvim").setup({})

      local opts = {
        theme = "doom",
        config = {
          header = git_dashboard,
          center = {
            { action = "", desc = "", icon = "", key = "n" },
          },
          footer = function()
            return {}
          end,
        },
      }

      -- extra dashboard nvim config ...

      return opts
    end,
  },
}
