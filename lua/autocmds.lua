require "nvchad.autocmds"

local autocmd = vim.api.nvim_create_autocmd

-- Restore cursor position on file open
autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local line = vim.fn.line "'\""
    if
      line > 1
      and line <= vim.fn.line "$"
      and vim.bo.filetype ~= "commit"
      and vim.fn.index({ "xxd", "gitrebase" }, vim.bo.filetype) == -1
    then
      vim.cmd 'normal! g`"'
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
