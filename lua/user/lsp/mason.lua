local status_ok, mason = pcall(require, "mason")
if not status_ok then
  return
end

local status_ok_config, mason_lspconfig = pcall(require, "mason-lspconfig")
if not status_ok_config then
  return
end

local status_ok_installer, mason_tool_installer = pcall(require, "mason-tool-installer")
if not status_ok_installer then
  return
end

-- Setup mason
mason.setup({
  ui = {
    border = "rounded",
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗",
    },
  },
})

-- LSP servers for your tech stack
local servers = {
  "jdtls",        -- Java
  "ts_ls",        -- TypeScript/JavaScript
  "gopls",        -- Golang
  "pyright",      -- Python
  "bashls",       -- Bash
  "lua_ls",       -- Lua (for Neovim config)
  "html",         -- HTML
  "cssls",        -- CSS
  "jsonls",       -- JSON
  "vimls",        -- Vimscript
}

mason_lspconfig.setup({
  ensure_installed = servers,
  automatic_installation = true,
})

-- Additional tools (formatters, linters, debuggers)
mason_tool_installer.setup({
  ensure_installed = {
    -- Formatters
    "prettier",       -- TypeScript/JavaScript/CSS/HTML
    "stylua",         -- Lua
    "gofumpt",        -- Go
    "goimports",      -- Go imports
    "black",          -- Python
    "isort",          -- Python imports
    "google-java-format", -- Java
    "shfmt",          -- Shell/Bash

    -- Linters
    "eslint_d",       -- TypeScript/JavaScript
    "golangci-lint",  -- Go
    "pylint",         -- Python
    "shellcheck",     -- Bash
    "checkstyle",     -- Java

    -- Debuggers
    "delve",          -- Go
    "debugpy",        -- Python
    "java-debug-adapter", -- Java
  },
  auto_update = false,
  run_on_start = true,
})

-- Setup handlers for automatic LSP configuration
mason_lspconfig.setup_handlers({
  -- Default handler for all servers
  function(server_name)
    local opts = {
      on_attach = require("user.lsp.handlers").on_attach,
      capabilities = require("user.lsp.handlers").capabilities,
    }

    -- Server-specific settings
    if server_name == "lua_ls" then
      local lua_opts = require("user.lsp.settings.lua_ls")
      opts = vim.tbl_deep_extend("force", lua_opts, opts)
    end

    if server_name == "ts_ls" then
      local ts_opts = require("user.lsp.settings.ts_ls")
      opts = vim.tbl_deep_extend("force", ts_opts, opts)
    end

    if server_name == "jsonls" then
      local json_opts = require("user.lsp.settings.jsonls")
      opts = vim.tbl_deep_extend("force", json_opts, opts)
    end

    if server_name == "gopls" then
      local go_opts = require("user.lsp.settings.gopls")
      opts = vim.tbl_deep_extend("force", go_opts, opts)
    end

    if server_name == "pyright" then
      local python_opts = require("user.lsp.settings.pyright")
      opts = vim.tbl_deep_extend("force", python_opts, opts)
    end

    -- Skip jdtls as it needs special handling (will be setup in ftplugin/java.lua)
    if server_name == "jdtls" then
      return
    end

    require("lspconfig")[server_name].setup(opts)
  end,
})
