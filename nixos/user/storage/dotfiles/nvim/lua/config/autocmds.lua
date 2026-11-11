vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  once = true,
  callback = function()
    vim.schedule(function()
      local keys = vim.api.nvim_replace_termcodes("<leader>e", true, false, true)

      vim.api.nvim_feedkeys(keys, "m", false)
    end)
  end,
})
