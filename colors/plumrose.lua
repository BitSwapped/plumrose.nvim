-- Sourced by `:colorscheme plumrose` (see :help :colorscheme). The filename of
-- this file is what :colorscheme resolves, so it stays a thin shim; all logic
-- lives in the lua/ module so it can be tested and reused.
--
-- The require() has a self-locating fallback: some setups put the plugin on
-- 'runtimepath' but never mirror its lua/ dir into package.path (stale
-- vim.loader cache, late rtp changes, ...). If the plain require fails,
-- prepend this file's own ../lua/ entries to package.path and retry once.
local ok, mod = pcall(require, "plumrose")

if not ok then
  local src = debug.getinfo(1, "S").source
  if src:sub(1, 1) == "@" then
    local root = vim.fs.dirname(vim.fs.dirname(src:sub(2)))
    package.path = root .. "/lua/?.lua;" .. root .. "/lua/?/init.lua;" .. package.path
    ok, mod = pcall(require, "plumrose")
  end
end

if not ok then
  error(
    "plumrose: cannot load the lua/ module.\n"
      .. tostring(mod)
      .. "\n\nThe colors/ directory alone is not enough: install the FULL plugin "
      .. "(colors/ + lua/ side by side), then restart Neovim.",
    0
  )
end

mod.load()
