local status_ok, configs = pcall(require, "nvim-treesitter.configs")
if not status_ok then
  return
end

configs.setup({
  -- Install parsers for your tech stack
  ensure_installed = {
    "java",
    "typescript",
    "tsx",
    "javascript",
    "go",
    "python",
    "bash",
    "lua",
    "vim",
    "vimdoc",
    "html",
    "css",
    "json",
    "yaml",
    "markdown",
    "markdown_inline",
    "regex",
    "comment",
  },

  sync_install = false,
  auto_install = true,
  ignore_install = { "phpdoc" },

  highlight = {
    enable = true,
    disable = {},
    additional_vim_regex_highlighting = false,
  },

  indent = {
    enable = true,
    disable = { "yaml", "python" },
  },

  autopairs = {
    enable = true,
  },

  context_commentstring = {
    enable = true,
    enable_autocmd = false,
  },

  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<C-space>",
      node_incremental = "<C-space>",
      scope_incremental = false,
      node_decremental = "<bs>",
    },
  },
})
