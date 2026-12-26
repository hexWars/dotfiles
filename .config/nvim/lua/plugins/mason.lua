local tools = { "lua-language-server", "stylua", "tree-sitter-cli" }
if vim.fn.executable "python3" == 1 then
  local py = vim.system({ "python3", "--version" }, { text = true }):wait(2000)
  local version = vim.version.parse(py.stdout or "")
  if version and vim.version.ge(version, "3.10.0") then table.insert(tools, "debugpy") end
end
if vim.fn.executable "npm" == 1 then table.insert(tools, "prettier") end

return {
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = tools } },
}
