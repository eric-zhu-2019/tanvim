-- :fennel:1761431538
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
      return setup()
    else
      return nil
    end
  else
    return nil
  end
end
safe_setup("core.options")
safe_setup("core.mappings")
return safe_setup("core.autocmds")