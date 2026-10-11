return {
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      {
        "<leader>fp",
        function()
          return require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root })
        end,
        desc = "Find Plugin File",
      },
    },
    opts = {
      defaults = {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
        winblend = 0,
      },
      pickers = {
        find_files = {
          hidden = true,
        },
      },
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "tsx",
        "typescript",
        "vim",
        "yaml",
        "cpp",
        "c",
        "rust",
        "sql",
        "graphql",
        "astro",
        "css",
        "scss",
        "latex",
        "astro",
        "solidity",
      },
    },
  },

  {
    "kdheepak/lazygit.nvim",
    lazy = true,
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },

  {
    "mfussenegger/nvim-dap",
    dependencies = { "rcarriga/nvim-dap-ui" },
    config = function()
      local dap = require("dap")
      local utils = require("dap.utils")
      local keymap = vim.keymap.set

      local adapter_name = "codelldb"

      if not dap.adapters[adapter_name] then
        dap.adapters[adapter_name] = {
          type = "server",
          host = "localhost",
          port = "${port}",
          executable = {
            -- Retaining the fix for NixOS/PATH issues
            command = "bash",
            args = { "-c", "codelldb --port ${port}" },
          },
        }
      end

      local cc_config = {
        {
          type = adapter_name,
          request = "launch",
          name = "Launch file",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
        },
        {
          type = adapter_name,
          request = "attach",
          name = "Attach to process",
          pid = utils.pick_process,
          cwd = "${workspaceFolder}",
        },
      }

      dap.configurations.c = cc_config
      dap.configurations.cpp = cc_config

      keymap({ "n", "v" }, "<Leader>B", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
      keymap("n", "<Leader>C", dap.continue, { desc = "DAP Continue" })
      keymap("n", "<Leader>S", dap.step_over, { desc = "DAP Step Over" })
      keymap("n", "<Leader>s", dap.step_into, { desc = "DAP Step Into" })
    end,
  },

  {
    "akinsho/toggleterm.nvim",
    config = function()
      local toggleterm = require("toggleterm")

      toggleterm.setup({
        direction = "float",
        shell = "fish",
        open_mapping = "<M-\\>",
        float_opts = {
          border = "curved",
          width = function()
            return math.floor(vim.o.columns * 0.8)
          end,
          height = function()
            return math.floor(vim.o.lines * 0.8)
          end,
          winblend = 0,
        },
      })

      local Terminal = require("toggleterm.terminal").Terminal
      local lazygit = Terminal:new({ cmd = "lazygit", hidden = true, direction = "float" })

      vim.keymap.set("n", "<Leader>gl", function()
        lazygit:toggle()
      end, { desc = "Toggle LazyGit Terminal" })
    end,
  },

  {
    "sphamba/smear-cursor.nvim",
    opts = {
      smear_between_buffers = true,
      smear_between_neighbor_lines = true,
      scroll_buffer_space = true,
      legacy_computing_symbols_support = false,

      cursor_color = "#f5f5f5",
      stiffness = 0.6,
      trailing_stiffness = 0.5,
      damping = 0.6,
      trailing_exponent = 5,
      never_draw_over_target = true,
      hide_target_hack = true,
      gamma = 1,
    },
  },

  {
    "mgierada/lazydocker.nvim",
    dependencies = { "akinsho/toggleterm.nvim" },
    config = function()
      require("lazydocker").setup({
        border = "curved", -- valid options are "single" | "double" | "shadow" | "curved"
        width = 0.9, -- width of the floating window (0-1 for percentage, >1 for absolute columns)
        height = 0.9, -- height of the floating window (0-1 for percentage, >1 for absolute rows)
      })
    end,
    event = "BufRead",
    keys = {
      {
        "<leader>ld",
        function()
          require("lazydocker").open()
        end,
        desc = "Open Lazydocker floating window",
      },
    },
  },

  {

    "HakonHarnes/img-clip.nvim",
    event = "VeryLazy",
    opts = {
      -- add options here
      -- or leave it empty to use the default settings
    },
    keys = {
      -- suggested keymap
      { "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste image from system clipboard" },
    },
  },

  {
    "hedyhli/outline.nvim",

    cmd = "Outline",

    keys = {
      {
        "<leader>o",
        "<cmd>Outline<CR>",
        desc = "Outline",
      },
    },

    opts = {
      outline_window = {
        position = "right",

        width = 15,

        auto_width = {
          enabled = false,
          max_width = 20,
        },

        focus_on_open = false,
        auto_close = false,

        show_numbers = false,
        show_relative_numbers = false,
        wrap = false,
      },

      outline_items = {
        show_symbol_details = false,
        show_symbol_lineno = false,
        highlight_hovered_item = true,
        auto_set_cursor = true,
      },

      guides = {
        enabled = true,

        markers = {
          bottom = "└",
          middle = "├",
          vertical = "│",
        },
      },

      symbol_folding = {
        autofold_depth = 1,

        auto_unfold = {
          hovered = true,
          only = true,
        },

        markers = {
          "",
          "",
        },
      },

      providers = {
        priority = {
          "lsp",
          "markdown",
          "norg",
          "man",
        },

        lsp = {
          blacklist_clients = {},
        },

        markdown = {
          filetypes = {
            "markdown",
          },
        },
      },
    },
  },

  {
    "dpezto/obsidian-query.nvim",
    ft = "markdown",
    opts = {
      picker = { style = "rich" }, -- show task text and query columns
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = function(_, opts)
      opts.custom_handlers = opts.custom_handlers or {}
      opts.custom_handlers.markdown = require("obsidian-query").handler
      opts.custom_handlers.markdown_inline = require("obsidian-query.inline").handler
    end,
  },

  {
    "obsidian-nvim/obsidian.nvim",
    lazy = true,
    ft = "markdown",

    version = "*",
    ---@module 'obsidian'
    ---@type obsidian.config

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    opts = {
      legacy_commands = false,

      ui = {
        enable = false,
      },

      workspaces = {
        {
          name = "Plans",
          path = "~/Documents/Notes/Plans/",
        },
      },
    },

    config = function(_, opts)
      require("obsidian").setup(opts)

      -- Mở PDF bằng Zathura
      local original_ui_open = vim.ui.open

      vim.ui.open = function(path, ...)
        if type(path) == "string" and path:lower():match("%.pdf$") then
          vim.fn.jobstart({ "zathura", path }, {
            detach = true,
          })
          return
        end

        return original_ui_open(path, ...)
      end
    end,
  },

  {
    "epwalsh/pomo.nvim",
    version = "*", -- Recommended, use latest release instead of latest commit
    lazy = true,
    cmd = { "TimerStart", "TimerRepeat", "TimerSession" },
    dependencies = {
      -- Optional, but highly recommended if you want to use the "Default" timer
      "rcarriga/nvim-notify",
    },
    opts = {
      -- See below for full list of options 👇
    },
  },

  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false,
    build = "make",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      {
        "ColinKennedy/mega.cmdparse",
        dependencies = {
          "ColinKennedy/mega.logging",
        },
      },
      "folke/snacks.nvim",
      "nvim-tree/nvim-web-devicons",
      {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
          file_types = { "markdown", "Avante" },
        },
        ft = { "markdown", "Avante" },
      },
      {
        "HakonHarnes/img-clip.nvim",
        event = "VeryLazy",
        opts = {
          default = {
            embed_image_as_base64 = false,
            prompt_for_file_name = false,
            drag_and_drop = {
              insert_mode = true,
            },
            use_absolute_path = true,
          },
        },
      },
    },

    opts = {
      provider = "ollama",

      providers = {
        ollama = {
          endpoint = "http://127.0.0.1:11434",
          model = "qwen2.5-coder:3b",
          timeout = 120000,
          extra_request_body = {
            options = {
              num_ctx = 8192,
              temperature = 0.2,
            },
          },
        },
      },

      windows = {
        width = 25,
        sidebar_header = {
          align = "center",
          rounded = true,
        },
      },

      behaviour = {
        auto_suggestions = false,
        auto_set_keymaps = true,
        auto_apply_diff_after_generation = false,
      },

      input = {
        provider = "snacks",
      },
    },
  },
}
