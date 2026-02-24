-- lazy nvim - a nvim plugin installer
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
vim.o.updatetime = 700

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    -- Only show the diagnostic if there's not already one open
    if not vim.b.diagnostics_float_open then
      vim.diagnostic.open_float(nil, {
        focusable = false,
        close_events = { "CursorMoved", "InsertEnter", "BufLeave" },
        scope = "cursor",
      })
      vim.b.diagnostics_float_open = true
    end
  end,
})

vim.api.nvim_create_autocmd({ "CursorMoved", "InsertEnter", "BufLeave" }, {
  callback = function()
    vim.b.diagnostics_float_open = false
  end,
})

require("vim-options")
require("lazy").setup("plugins")
require("plugins.rust_config")

-- move indent
local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<Tab>", ">>", opts)
vim.keymap.set("n", "<S-Tab>", "<<", opts)
vim.keymap.set("v", "<Tab>", ">gv", opts)
vim.keymap.set("v", "<S-Tab>", "<gv", opts)

-- use ctrl+hjkl to move between split/vsplit panels
vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

-- tab navigate config
vim.keymap.set("n", "<leader>t", ":tabe %<cr>", opts)
vim.keymap.set("n", "tk", ":tabnext<cr>", opts)
vim.keymap.set("n", "tj", ":tabprev<cr>", opts)
vim.keymap.set("n", "th", ":tabfirst<cr>", opts)
vim.keymap.set("n", "tl", ":tablast<cr>", opts)
vim.keymap.set("n", "<leader>1", ":1tabnext<cr>", opts)
vim.keymap.set("n", "<leader>2", ":2tabnext<cr>", opts)
vim.keymap.set("n", "<leader>3", ":3tabnext<cr>", opts)
vim.keymap.set("n", "<leader>4", ":4tabnext<cr>", opts)
vim.keymap.set("i", "<S-Tab>", "<esc>la", opts)

-- copy visual mode to clipboard
vim.keymap.set({ "v" }, "<leader>y", '"*y')
vim.keymap.set({ "v" }, "<leader>p", '"*p')
vim.keymap.set({ "v" }, "<leader>Y", '"+y')
vim.keymap.set({ "v" }, "<leader>P", '"+p')

-- resize window
vim.keymap.set("n", "=", [[<cmd>vertical resize +5<cr>]])   -- make the window biger vertically
vim.keymap.set("n", "-", [[<cmd>vertical resize -5<cr>]])   -- make the window smaller vertically
vim.keymap.set("n", "+", [[<cmd>horizontal resize +5<cr>]]) -- make the window bigger horizontally by pressing shift and =
vim.keymap.set("n", "_", [[<cmd>horizontal resize -5<cr>]]) -- make the window smaller horizontally by pressing shift and -
