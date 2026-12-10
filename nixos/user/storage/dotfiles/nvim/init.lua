require("config.lazy")

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  once = true,
  callback = function()
    vim.schedule(function()
      local ok = pcall(vim.cmd, "Opencode")
      if not ok then
        vim.notify("Không mở được opencode.nvim", vim.log.levels.WARN)
      end

      vim.defer_fn(function()
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<leader>e", true, false, true), "m", false)
      end, 250)
    end)
  end,
})
