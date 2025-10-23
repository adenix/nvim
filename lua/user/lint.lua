local status_ok, lint = pcall(require, "lint")
if not status_ok then
  return
end

lint.linters_by_ft = {
  typescript = { "eslint_d" },
  javascript = { "eslint_d" },
  typescriptreact = { "eslint_d" },
  javascriptreact = { "eslint_d" },
  go = { "golangcilint" },
  python = { "pylint" },
  sh = { "shellcheck" },
  bash = { "shellcheck" },
  java = { "checkstyle" },
}

-- Auto-lint on save and text change
local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = lint_augroup,
  callback = function()
    lint.try_lint()
  end,
})
