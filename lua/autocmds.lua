require "nvchad.autocmds"

-- Restore cursor position on file open
vim.api.nvim_create_autocmd({ "BufWinLeave", "BufWinEnter" }, {
  callback = function(args)
    if vim.bo.buftype ~= "" or vim.api.nvim_buf_get_name(args.buf) == "" then
      return
    end

    if args.event == "BufWinLeave" then
      vim.cmd("silent! mkview!")
    else
      vim.cmd("silent! loadview")
    end
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*.rs",
  callback = function(args)
    vim.defer_fn(function()
      if vim.api.nvim_get_current_buf() ~= args.buf then
        return
      end

      local view = vim.fn.winsaveview()
      vim.cmd([[silent! keeppatterns g/^\s*mod .*test.* {$/normal! zc]])
      vim.fn.winrestview(view)
    end, 1000)
  end,
})
