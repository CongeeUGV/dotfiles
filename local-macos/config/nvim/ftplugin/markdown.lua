vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.conceallevel = 2
vim.opt_local.spell = false
vim.opt_local.number = false
vim.opt_local.relativenumber = false
vim.opt_local.signcolumn = "yes:1"
vim.opt_local.colorcolumn = ""
vim.opt_local.textwidth = 0

vim.keymap.set("n", "<localleader>p", "<cmd>MarkdownPreviewToggle<cr>", {
  buffer = true,
  desc = "Markdown Preview",
})

vim.keymap.set("n", "<localleader>r", "<cmd>RenderMarkdown toggle<cr>", {
  buffer = true,
  desc = "Markdown Render Toggle",
})

vim.keymap.set("n", "<localleader>z", "<cmd>ZenMode<cr>", {
  buffer = true,
  desc = "Zen Mode",
})
