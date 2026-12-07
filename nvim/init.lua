vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.editorconfig = true

-- Core options
vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.infercase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 250
vim.opt.cursorline = true
vim.opt.colorcolumn = "80"
vim.opt.scrolloff = 8

vim.diagnostic.config({
  float = {
    source = "always",
  },
})

-- Global keymaps
vim.keymap.set("n", "<Esc>", vim.cmd.nohl, { desc = "Clear search highlight" })
vim.keymap.set("n", "<leader>h", vim.cmd.nohl, { desc = "Clear search highlight" })
vim.keymap.set("n", "j", "gj", { desc = "move down by display line, including wrapped lines" })
vim.keymap.set("n", "k", "gk", { desc = "move up by display line, including wrapped lines" })
vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("i", "<C-u>", "<nop>")

vim.keymap.set("n", "<leader>t", vim.cmd.tabnew, { desc = "New tab" })
vim.keymap.set("n", "<leader>d", "<cmd>w !diff % -<cr>", { desc = "Diff the current unsaved changes" })

vim.keymap.set("v", "<", "<gv", { desc = "outdent and keep visual selection" })
vim.keymap.set("v", ">", ">gv", { desc = "indent and keep visual selection" })

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "yank to the system copy-paste buffer" })
vim.keymap.set("v", "y", "ygv<ESC>", { desc = "ygv<ESC> - yank but don't move cursor back to start of selection" })
vim.keymap.set("n", "gV", "`[v`]", { desc = "select the thing you just pasted" })

vim.keymap.set("n", "<C-j>", "<C-w><C-j>")
vim.keymap.set("n", "<C-k>", "<C-w><C-k>")
vim.keymap.set("n", "<C-l>", "<C-w><C-l>")
vim.keymap.set("n", "<C-h>", "<C-w><C-h>")

function _G.statusline_diag()
  local c = vim.diagnostic.count(0)
  local errors = c[vim.diagnostic.severity.ERROR] or 0
  local warns = c[vim.diagnostic.severity.WARN] or 0
  local parts = {}
  if errors > 0 then table.insert(parts, ("E:%d"):format(errors)) end
  if warns > 0 then table.insert(parts, ("W:%d"):format(warns)) end
  if #parts == 0 then return "" end
  return "  " .. table.concat(parts, " ")
end

vim.api.nvim_create_autocmd("DiagnosticChanged", {
  callback = function() vim.cmd("redrawstatus") end,
})

vim.opt.statusline = table.concat({
  "%#warningmsg#",
  "%*",
  "%* %<%f %*",                       --full path
  "%*%m%*",                           --modified flag
  "%*%{v:lua.statusline_diag()}%*",   --diagnostics (errors/warnings)
  "%*%=%5l%*",                        --current line
  "%*/%L%*",                          --total lines
  "%*:%c %*",                         --column in line
  "%*%y%*",                           --file type
})

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
    }, true, {})
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")
