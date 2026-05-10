local augroup = vim.api.nvim_create_augroup("config_autocmds", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  pattern = "*",
  callback = function(args)
    if vim.bo[args.buf].filetype ~= "oil" then
      local curr_line = vim.fn.line(".")
      vim.cmd([[%s/\s\+$//e]])
      vim.fn.cursor(curr_line, 1)
    end
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function(args)
    local valid_line = vim.fn.line([['"]]) >= 1
    local is_first_line = vim.fn.line([['"]]) <= vim.fn.line("$")
    local is_not_commit = vim.bo[args.buf].filetype ~= "commit"
    if valid_line and is_first_line and is_not_commit then
      vim.cmd([[normal! g`"]])
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "gitcommit", "markdown" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

vim.api.nvim_create_autocmd("VimResized", {
  group = augroup,
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})
