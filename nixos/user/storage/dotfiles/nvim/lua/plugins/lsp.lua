local util = require("lspconfig.util")
local capabilities = require("blink.cmp").get_lsp_capabilities()

local function on_attach(_, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format({ async = true })
  end, opts)
end

local function project_bin(root_dir, name)
  if not root_dir then
    return nil
  end
  local path = vim.fs.joinpath(root_dir, "node_modules", ".bin", name)
  return vim.fn.executable(path) == 1 and path or nil
end

local function project_package(root_dir, package)
  if not root_dir then
    return nil
  end
  local path = vim.fs.joinpath(root_dir, "node_modules", package)
  return vim.fn.isdirectory(path) == 1 and path or nil
end

local function base(extra)
  return vim.tbl_deep_extend("force", {
    capabilities = capabilities,
    on_attach = on_attach,
  }, extra or {})
end

local function stdio_cmd(name)
  return function(dispatchers, config)
    local cmd = project_bin(config.root_dir, name) or name
    return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers)
  end
end

return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      for _, name in ipairs({
        "lua_ls",
        "html",
        "jsonls",
        "pyright",
        "ccls",
        "dockerls",
        "yamlls",
        "marksman",
      }) do
        vim.lsp.config(name, base())
      end

      vim.lsp.config(
        "cssls",
        base({
          settings = { css = { lint = { unknownAtRules = "ignore" } } },
        })
      )

      vim.lsp.config(
        "astro",
        base({
          cmd = stdio_cmd("astro-ls"),
          init_options = { typescript = {} },
          before_init = function(_, config)
            if not config.root_dir then
              return
            end
            local tsdk = vim.fs.joinpath(config.root_dir, "node_modules", "typescript", "lib")
            if vim.fn.isdirectory(tsdk) == 1 then
              config.init_options = config.init_options or {}
              config.init_options.typescript = config.init_options.typescript or {}
              config.init_options.typescript.tsdk = tsdk
            end
          end,
        })
      )

      local tsserver_filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
      }

      vim.lsp.config(
        "vtsls",
        base({
          filetypes = tsserver_filetypes,
          root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
          cmd = stdio_cmd("vtsls"),
          settings = { vtsls = { tsserver = { globalPlugins = {} } } },
          before_init = function(_, config)
            if not config.root_dir then
              return
            end
            local vue_ls = project_package(config.root_dir, "@vue/language-server")
            if not vue_ls then
              return
            end
            config.settings = config.settings or {}
            config.settings.vtsls = config.settings.vtsls or {}
            config.settings.vtsls.tsserver = config.settings.vtsls.tsserver or {}
            config.settings.vtsls.tsserver.globalPlugins = {
              {
                name = "@vue/typescript-plugin",
                location = vue_ls,
                languages = { "vue" },
                configNamespace = "typescript",
                enableForWorkspaceTypeScriptVersions = true,
              },
            }
          end,
        })
      )

      vim.lsp.config(
        "vue_ls",
        base({
          cmd = stdio_cmd("vue-language-server"),
          filetypes = { "vue" },
          root_markers = {
            "package.json",
            "nuxt.config.ts",
            "nuxt.config.js",
            "nuxt.config.mjs",
            "vite.config.ts",
            "vite.config.js",
            ".git",
          },
        })
      )

      vim.lsp.config(
        "nixd",
        base({
          settings = { nixd = { formatting = { command = { "nixfmt" } } } },
        })
      )

      vim.lsp.config(
        "ruby_lsp",
        base({
          root_dir = util.root_pattern("Gemfile", ".git"),
        })
      )

      vim.lsp.config(
        "glsl_analyzer",
        base({
          filetypes = { "glsl" },
          root_markers = { ".git" },
        })
      )

      vim.lsp.config(
        "slint_lsp",
        base({
          cmd = { "slint-lsp" },
          filetypes = { "slint" },
          root_markers = { ".git" },
        })
      )

      vim.lsp.config(
        "texlab",
        base({
          settings = {
            texlab = {
              build = {
                executable = "latexmk",
                args = { "-pdfxe", "-interaction=nonstopmode", "-synctex=1", "%f" },
                onSave = true,
              },
              forwardSearch = {
                executable = "zathura",
                args = { "--synctex-forward", "%l:1:%f", "%p" },
              },
            },
          },
        })
      )

      vim.lsp.config(
        "tinymist",
        base({
          cmd = { "tinymist" },
          filetypes = { "typst" },

          root_markers = {
            "main.typ",
            "typst.toml",
            ".git",
          },

          single_file_support = false,

          settings = {
            typstExtraArgs = { "main.typ" },
            formatterMode = "typstyle",
            exportPdf = "onType",
            semanticTokens = "disable",
          },
        })
      )

      vim.lsp.config(
        "tailwindcss",
        base({
          filetypes = {
            "html",
            "css",
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "vue",
            "astro",
            "solid",
          },
          root_markers = {
            "tailwind.config.js",
            "tailwind.config.cjs",
            "tailwind.config.mjs",
            "tailwind.config.ts",
            "postcss.config.js",
            "postcss.config.cjs",
            "postcss.config.mjs",
            "postcss.config.ts",
            "package.json",
            ".git",
          },
        })
      )

      vim.lsp.enable({
        "lua_ls",
        "glsl_analyzer",
        "slint_lsp",
        "html",
        "cssls",
        "jsonls",
        "pyright",
        "ccls",
        "astro",
        "vtsls",
        "nixd",
        "vue_ls",
        "dockerls",
        "yamlls",
        "ruby_lsp",
        "texlab",
        "tinymist",
        "marksman",
        "tailwindcss",
      })
    end,
  },

  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    lazy = false,
  },

  {
    "lervag/vimtex",
    lazy = false,
    init = function()
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        executable = "latexmk",
        options = {
          "-pdfxe",
          "-shell-escape",
          "-synctex=1",
          "-interaction=nonstopmode",
          "-file-line-error",
        },
      }
    end,
  },

  {
    "luckasRanarison/tailwind-tools.nvim",
    name = "tailwind-tools",
    build = ":UpdateRemotePlugins",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-telescope/telescope.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {},
  },

  {
    "chomosuke/typst-preview.nvim",
    ft = "typst",
    version = "1.*",
    opts = {},
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.icons",
    },
    opts = {
      render_modes = { "n", "c", "t" },
      checkbox = {
        enabled = true,
        render_modes = false,
        bullet = false,
        left_pad = 0,
        right_pad = 1,
      },
      anti_conceal = { enabled = true },
      win_options = {
        conceallevel = { default = vim.o.conceallevel, rendered = 3 },
        concealcursor = { default = vim.o.concealcursor, rendered = "" },
      },
      latex = {
        enabled = true,
        render_modes = false,
        converter = { "latex2text" },
        inline = true,
        block = true,
        highlight = "RenderMarkdownMath",
        position = "center",
        top_pad = 0,
        bottom_pad = 0,
      },
    },
  },

  {
    "3rd/diagram.nvim",
    dependencies = { { "3rd/image.nvim", opts = {} } },
    opts = {
      events = {
        render_buffer = { "BufWritePost", "BufWinEnter" },
        clear_buffer = {},
      },
      renderer_options = {
        mermaid = { background = nil, theme = nil, scale = 1, width = nil, height = nil, cli_args = nil },
        plantuml = { charset = nil, cli_args = nil },
        d2 = { theme_id = nil, dark_theme_id = nil, scale = nil, layout = nil, sketch = nil, cli_args = nil },
        gnuplot = { size = nil, font = nil, theme = nil, cli_args = nil },
      },
    },
  },
}
