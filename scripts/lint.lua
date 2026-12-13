-- lua-language-server's command line reads only .luarc.json, and the Neovim
-- runtime can't go there: lazydev.nvim gives the editor its library through
-- the client's settings, which a workspace.library in .luarc.json overrides.
-- So the check builds its config from the editor's own, after/lsp/lua_ls.lua.

local lua = dofile("after/lsp/lua_ls.lua").settings.Lua
local config =
    vim.json.decode(table.concat(vim.fn.readfile(".luarc.json"), "\n"))
config["runtime.version"] = lua.runtime.version
config["workspace.library"] = lua.workspace.library
config["workspace.checkThirdParty"] = lua.workspace.checkThirdParty

local path = vim.fn.tempname() .. ".json"
vim.fn.writefile({ vim.json.encode(config) }, path)

local result = vim.system({
    vim.fn.stdpath("data") .. "/mason/bin/lua-language-server",
    "--check=.",
    "--checklevel=Warning",
    "--check_format=pretty",
    "--configpath=" .. path,
    "--logpath=" .. vim.fn.tempname(),
}, { text = true }):wait()

io.write(result.stdout or "", result.stderr or "")
os.exit(result.code)
