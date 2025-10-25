-- Tangerine bootstrap executed before compiled Fennel runs

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

if not vim.g.lazy_did_setup then
  require("lazy").setup({
    { name = "fennel", url = "https://github.com/bakpakin/Fennel", lazy = false },
    { name = "tangerine", url = "https://github.com/eric-zhu-2019/tangerine.nvim", lazy = false },
  })
end

local tanpath = vim.fn.stdpath("config") .. "/tan"
require("tangerine").setup({
  target = tanpath,
  rtpdirs = {
    "plugin",
    "colors",
  },
  compiler = {
    verbose = true,
    hooks = { "onsave", "oninit" },
  },
})

-- Make sure Neovim can see compiled files
if not string.find(vim.o.runtimepath, tanpath, 1, true) then
  vim.opt.runtimepath:append(tanpath)
end
