local capabilities = require("blink.cmp").get_lsp_capabilities()

local function on_attach(_, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }

  for lhs, method in pairs({
    ["K"] = "hover",
    ["gd"] = "definition",
    ["gr"] = "references",
    ["gi"] = "implementation",
    ["<leader>rn"] = "rename",
    ["<leader>ca"] = "code_action",
  }) do
    vim.keymap.set("n", lhs, vim.lsp.buf[method], opts)
  end

  vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format({ async = true })
  end, opts)
end

local function project_path(root_dir, ...)
  if not root_dir then
    return nil
  end

  local path = vim.fs.joinpath(root_dir, ...)

  if vim.fn.isdirectory(path) == 1 then
    return path
  end

  return nil
end

local function project_bin(root_dir, name)
  local path = root_dir and vim.fs.joinpath(root_dir, "node_modules", ".bin", name)

  if path and vim.fn.executable(path) == 1 then
    return path
  end

  return name
end

local function start_server(name)
  return function(dispatchers, config)
    return vim.lsp.rpc.start({
      project_bin(config.root_dir, name),
      "--stdio",
    }, dispatchers)
  end
end

local function base_config(extra)
  return vim.tbl_deep_extend("force", {
    capabilities = capabilities,
    on_attach = on_attach,
  }, extra or {})
end

return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      local servers = {
        lua_ls = {},
        html = {},
        cssls = {
          settings = {
            css = {
              lint = {
                unknownAtRules = "ignore",
              },
            },
          },
        },
        jsonls = {},
        pyright = {},
        ccls = {},
        nixd = {
          settings = {
            nixd = {
              formatting = {
                command = { "nixfmt" },
              },
            },
          },
        },
        dockerls = {},
        yamlls = {},
        marksman = {},
      }

      for name, config in pairs(servers) do
        vim.lsp.config(name, base_config(config))
      end

      vim.lsp.config(
        "astro",
        base_config({
          cmd = start_server("astro-ls"),
          init_options = {
            typescript = {},
          },
          before_init = function(_, config)
            local tsdk = project_path(config.root_dir, "node_modules", "typescript", "lib")

            if tsdk then
              config.init_options = config.init_options or {}
              config.init_options.typescript = config.init_options.typescript or {}
              config.init_options.typescript.tsdk = tsdk
            end
          end,
        })
      )

      vim.lsp.config(
        "vtsls",
        base_config({
          cmd = start_server("vtsls"),
          filetypes = {
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "vue",
          },
          root_markers = {
            "tsconfig.json",
            "jsconfig.json",
            "package.json",
            ".git",
          },
          settings = {
            vtsls = {
              tsserver = {
                globalPlugins = {},
              },
            },
          },
          before_init = function(_, config)
            local plugin_path = project_path(config.root_dir, "node_modules", "@vue", "typescript-plugin")

            if not plugin_path then
              return
            end

            config.settings = config.settings or {}
            config.settings.vtsls = config.settings.vtsls or {}
            config.settings.vtsls.tsserver = config.settings.vtsls.tsserver or {}
            config.settings.vtsls.tsserver.globalPlugins = {
              {
                name = "@vue/typescript-plugin",
                location = plugin_path,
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
        base_config({
          cmd = function(dispatchers, config)
            local tsdk = project_path(config.root_dir, "node_modules", "typescript", "lib")

            local cmd = {
              project_bin(config.root_dir, "vue-language-server"),
              "--stdio",
            }

            if tsdk then
              table.insert(cmd, "--tsdk=" .. tsdk)
            end

            return vim.lsp.rpc.start(cmd, dispatchers)
          end,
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
        "glsl_analyzer",
        base_config({
          filetypes = { "glsl" },
          root_markers = { ".git" },
        })
      )

      vim.lsp.config(
        "ruby_lsp",
        base_config({
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, { "Gemfile", ".git" })

            if root then
              on_dir(root)
            end
          end,
        })
      )

      vim.lsp.config(
        "texlab",
        base_config({
          settings = {
            texlab = {
              build = {
                executable = "latexmk",
                args = {
                  "-pdfxe",
                  "-interaction=nonstopmode",
                  "-synctex=1",
                  "%f",
                },
                onSave = true,
              },
              forwardSearch = {
                executable = "zathura",
                args = {
                  "--synctex-forward",
                  "%l:1:%f",
                  "%p",
                },
              },
            },
          },
        })
      )

      vim.lsp.config(
        "tinymist",
        base_config({
          cmd = { "tinymist" },
          filetypes = { "typst" },
          root_markers = { "typst.toml", ".git" },
          single_file_support = true,
          settings = {
            formatterMode = "typstyle",
            exportPdf = "onType",
            semanticTokens = "disable",
          },
        })
      )

      vim.lsp.config(
        "tailwindcss",
        base_config({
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
        "html",
        "cssls",
        "jsonls",
        "pyright",
        "ccls",
        "astro",
        "vtsls",
        "vue_ls",
        "nixd",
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
}
