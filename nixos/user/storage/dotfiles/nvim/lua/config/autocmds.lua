vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  once = true,
  callback = function()
    vim.notify("VeryLazy triggered!")
    vim.schedule(function()
      vim.notify("Opening explorer...")
      Snacks.explorer()
    end)
  end,
})
