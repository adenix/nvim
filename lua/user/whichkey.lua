local status_ok, which_key = pcall(require, "which-key")
if not status_ok then
  return
end

which_key.setup({
  plugins = {
    marks = true,
    registers = true,
    spelling = {
      enabled = true,
      suggestions = 20,
    },
    presets = {
      operators = false,
      motions = false,
      text_objects = false,
      windows = true,
      nav = true,
      z = true,
      g = true,
    },
  },
  icons = {
    breadcrumb = "»",
    separator = "➜",
    group = "+",
  },
  window = {
    border = "rounded",
    position = "bottom",
    margin = { 1, 0, 1, 0 },
    padding = { 2, 2, 2, 2 },
    winblend = 0,
  },
  layout = {
    height = { min = 4, max = 25 },
    width = { min = 20, max = 50 },
    spacing = 3,
    align = "left",
  },
})

-- Leader key mappings
local mappings = {
  ["e"] = { ":NvimTreeToggle<CR>", "Explorer" },
  ["w"] = { ":w<CR>", "Save" },
  ["q"] = { ":q<CR>", "Quit" },
  ["c"] = { ":Bdelete!<CR>", "Close Buffer" },
  ["h"] = { ":nohlsearch<CR>", "No Highlight" },
  ["f"] = { ":Format<CR>", "Format" },

  d = {
    name = "Debug",
    b = { "<cmd>lua require'dap'.toggle_breakpoint()<CR>", "Toggle Breakpoint" },
    B = { "<cmd>lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>", "Conditional Breakpoint" },
    c = { "<cmd>lua require'dap'.continue()<CR>", "Continue" },
    i = { "<cmd>lua require'dap'.step_into()<CR>", "Step Into" },
    o = { "<cmd>lua require'dap'.step_over()<CR>", "Step Over" },
    O = { "<cmd>lua require'dap'.step_out()<CR>", "Step Out" },
    r = { "<cmd>lua require'dap'.repl.toggle()<CR>", "REPL" },
    l = { "<cmd>lua require'dap'.run_last()<CR>", "Run Last" },
    u = { "<cmd>lua require'dapui'.toggle()<CR>", "Toggle UI" },
    t = { "<cmd>lua require'dap'.terminate()<CR>", "Terminate" },
  },

  g = {
    name = "Git",
    g = { ":lua _LAZYGIT_TOGGLE()<CR>", "Lazygit" },
    j = { ":lua require 'gitsigns'.next_hunk()<CR>", "Next Hunk" },
    k = { ":lua require 'gitsigns'.prev_hunk()<CR>", "Prev Hunk" },
    l = { ":lua require 'gitsigns'.blame_line()<CR>", "Blame" },
    p = { ":lua require 'gitsigns'.preview_hunk()<CR>", "Preview Hunk" },
    r = { ":lua require 'gitsigns'.reset_hunk()<CR>", "Reset Hunk" },
    R = { ":lua require 'gitsigns'.reset_buffer()<CR>", "Reset Buffer" },
    s = { ":lua require 'gitsigns'.stage_hunk()<CR>", "Stage Hunk" },
    u = { ":lua require 'gitsigns'.undo_stage_hunk()<CR>", "Undo Stage Hunk" },
    o = { ":Telescope git_status<CR>", "Open changed file" },
    b = { ":Telescope git_branches<CR>", "Checkout branch" },
    c = { ":Telescope git_commits<CR>", "Checkout commit" },
    d = { ":Gitsigns diffthis HEAD<CR>", "Diff" },
  },

  j = {
    name = "Java",
    o = { "<cmd>lua require'jdtls'.organize_imports()<CR>", "Organize Imports" },
    v = { "<cmd>lua require('jdtls').extract_variable()<CR>", "Extract Variable" },
    c = { "<cmd>lua require('jdtls').extract_constant()<CR>", "Extract Constant" },
    m = { "<cmd>lua require('jdtls').extract_method(true)<CR>", "Extract Method" },
    t = { "<cmd>lua require'jdtls'.test_class()<CR>", "Test Class" },
    n = { "<cmd>lua require'jdtls'.test_nearest_method()<CR>", "Test Nearest Method" },
  },

  l = {
    name = "LSP",
    a = { "<cmd>lua vim.lsp.buf.code_action()<CR>", "Code Action" },
    d = { "<cmd>Telescope diagnostics bufnr=0<CR>", "Document Diagnostics" },
    w = { "<cmd>Telescope diagnostics<CR>", "Workspace Diagnostics" },
    f = { ":Format<CR>", "Format" },
    i = { "<cmd>LspInfo<CR>", "Info" },
    I = { "<cmd>Mason<CR>", "Mason Info" },
    j = { "<cmd>lua vim.diagnostic.goto_next()<CR>", "Next Diagnostic" },
    k = { "<cmd>lua vim.diagnostic.goto_prev()<CR>", "Prev Diagnostic" },
    l = { "<cmd>lua vim.lsp.codelens.run()<CR>", "CodeLens Action" },
    q = { "<cmd>lua vim.diagnostic.setloclist()<CR>", "Quickfix" },
    r = { "<cmd>lua vim.lsp.buf.rename()<CR>", "Rename" },
    s = { "<cmd>Telescope lsp_document_symbols<CR>", "Document Symbols" },
    S = { "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", "Workspace Symbols" },
  },

  m = {
    name = "Molten (Jupyter)",
    i = { ":MoltenInit<CR>", "Initialize" },
    e = { ":MoltenEvaluateOperator<CR>", "Evaluate" },
    l = { ":MoltenEvaluateLine<CR>", "Evaluate Line" },
    r = { ":MoltenReevaluateCell<CR>", "Re-evaluate Cell" },
    o = { ":MoltenShowOutput<CR>", "Show Output" },
    h = { ":MoltenHideOutput<CR>", "Hide Output" },
    d = { ":MoltenDelete<CR>", "Delete Cell" },
    x = { ":MoltenInterrupt<CR>", "Interrupt" },
  },

  s = {
    name = "Search",
    b = { ":Telescope git_branches<CR>", "Checkout branch" },
    c = { ":Telescope colorscheme<CR>", "Colorscheme" },
    f = { ":Telescope find_files<CR>", "Find File" },
    h = { ":Telescope help_tags<CR>", "Find Help" },
    M = { ":Telescope man_pages<CR>", "Man Pages" },
    r = { ":Telescope oldfiles<CR>", "Open Recent File" },
    R = { ":Telescope registers<CR>", "Registers" },
    k = { ":Telescope keymaps<CR>", "Keymaps" },
    C = { ":Telescope commands<CR>", "Commands" },
    t = { ":Telescope live_grep<CR>", "Text" },
  },

  t = {
    name = "Terminal",
    t = { ":lua _DEFAULT_TOGGLE()<CR>", "Toggle Terminal" },
    g = { ":lua _LAZYGIT_TOGGLE()<CR>", "Lazygit" },
    n = { ":lua _NODE_TOGGLE()<CR>", "Node" },
    h = { ":lua _HTOP_TOGGLE()<CR>", "Htop" },
  },
}

which_key.register(mappings, {
  mode = "n",
  prefix = "<leader>",
  buffer = nil,
  silent = true,
  noremap = true,
  nowait = true,
})
