-- :fennel:1761431262
local lazypath = (vim.fn.stdpath("data") .. "/lazy/lazy.nvim")
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({"git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath})
else
end
vim.opt.rtp:prepend(lazypath)
local lazy = require("lazy")
if not vim.g.lazy_did_setup then
  lazy.setup({{name = "fennel", url = "https://github.com/bakpakin/Fennel", lazy = false}, {name = "tangerine", url = "https://github.com/eric-zhu-2019/tangerine.nvim", lazy = false}})
else
end
do
  local mods = {"core.options", "core.mappings", "core.autocmds"}
  for _, m in ipairs(mods) do
    pcall(require, m)
  end
end
local function safe_setup(modsym)
  local ok, mod = pcall(require, modsym)
  if ok then
    local setup = mod.setup
    if setup then
      setup()
    else
    end
  else
  end
  return print(("no setup:" .. modsym))
end
safe_setup("core.options")
safe_setup("core.mappings")
return safe_setup("core.autocmds")