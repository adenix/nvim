# Modern Neovim Configuration

A modern, fully-featured Neovim configuration optimized for Java, TypeScript, Golang, Python, and Bash development.

## Features

### Core
- **lazy.nvim** - Modern, fast plugin manager
- **mason.nvim** - Easy LSP/DAP/formatter installer
- **Treesitter** - Advanced syntax highlighting
- **Telescope** - Fuzzy finder and navigation
- **Which-key** - Keybinding helper

### Language Support
- **Java** - Spring Boot & Gradle with nvim-jdtls
- **TypeScript/JavaScript** - React & Vite with ts_ls
- **Golang** - Full LSP support with gopls and vim-go
- **Python** - Pyright LSP + Jupyter notebooks (molten-nvim)
- **Bash** - Shell scripting with bashls

### Development Tools
- **LSP** - Language servers for all supported languages
- **DAP** - Debugging for Go, Python, and Java
- **Linting** - nvim-lint with language-specific linters
- **Formatting** - conform.nvim with auto-format on save
- **Git Integration** - Gitsigns and Lazygit
- **File Explorer** - nvim-tree with VS Code-like sidebar
- **Terminal** - toggleterm with bottom horizontal layout (VS Code style)

## Installation

1. Backup your existing config:
```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

2. Clone this repository:
```bash
git clone <your-repo-url> ~/.config/nvim
```

3. Start Neovim:
```bash
nvim
```

4. lazy.nvim will automatically install all plugins. Once complete, run:
```
:Mason
```

All LSP servers, formatters, and linters will be automatically installed by mason-tool-installer.

## Key Bindings

Leader key: `Space`

### General
- `<leader>e` - Toggle file explorer
- `<leader>w` - Save file
- `<leader>q` - Quit
- `<leader>c` - Close buffer
- `<leader>h` - Clear search highlight
- `<leader>f` - Format file
- `Ctrl+p` - Find files (Telescope)
- `Ctrl+f` - Search text (Telescope)
- `Ctrl+\` - Toggle terminal

### Window Navigation
- `Ctrl+h/j/k/l` - Navigate between windows
- `Shift+h/l` - Navigate between buffers
- `Shift+arrows` - Resize windows

### LSP
- `gd` - Go to definition
- `gD` - Go to declaration
- `gr` - References
- `gi` - Go to implementation
- `K` - Show hover documentation
- `<leader>la` - Code action
- `<leader>lr` - Rename
- `<leader>lf` - Format
- `<leader>ld` - Show diagnostics
- `<leader>lj/k` - Next/previous diagnostic

### Debugging (DAP)
- `<leader>db` - Toggle breakpoint
- `<leader>dB` - Conditional breakpoint
- `<leader>dc` - Continue
- `<leader>di` - Step into
- `<leader>do` - Step over
- `<leader>dO` - Step out
- `<leader>du` - Toggle DAP UI
- `<leader>dt` - Terminate debug session

### Java-specific (Spring Boot)
- `<leader>jo` - Organize imports
- `<leader>jv` - Extract variable
- `<leader>jc` - Extract constant
- `<leader>jm` - Extract method
- `<leader>jt` - Test class
- `<leader>jn` - Test nearest method

### Jupyter Notebooks (Python)
- `<leader>mi` - Initialize Molten
- `<leader>me` - Evaluate selection
- `<leader>ml` - Evaluate line
- `<leader>mr` - Re-evaluate cell
- `<leader>mo` - Show output
- `<leader>mh` - Hide output

### Git
- `<leader>gg` - Lazygit
- `<leader>gj/k` - Next/previous hunk
- `<leader>gl` - Blame line
- `<leader>gp` - Preview hunk
- `<leader>gs` - Stage hunk
- `<leader>gr` - Reset hunk

### Search (Telescope)
- `<leader>sf` - Find files
- `<leader>st` - Live grep (search text)
- `<leader>sb` - Git branches
- `<leader>sc` - Colorschemes
- `<leader>sh` - Help tags
- `<leader>sr` - Recent files
- `<leader>sk` - Keymaps

### Terminal
- `<leader>tt` - Toggle terminal
- `<leader>tg` - Lazygit
- `<leader>tn` - Node REPL
- `<leader>th` - Htop

## Language Setup Notes

### Java (Spring Boot)
- Requires Java 17+ installed
- Set `JAVA_HOME` environment variable
- Gradle/Maven projects auto-detected
- Run tests: `<leader>jt` or `<leader>jn`

### TypeScript/React
- Install Node.js and npm
- Works with Vite, Create React App, and Next.js
- ESLint/Prettier auto-formatting on save

### Golang
- Install Go 1.21+
- Auto-formatting with gofumpt and goimports
- Run tests with vim-go: `:GoTest`
- Debug with DAP: `<leader>dc`

### Python (Jupyter)
- Install Python 3.8+
- Jupyter support via molten-nvim
- Initialize kernel: `<leader>mi`
- Evaluate cells: `<leader>me` or `<leader>ml`

### Bash
- Shell script linting with shellcheck
- Formatting with shfmt
- Full LSP support

## Customization

All configuration files are in `~/.config/nvim/lua/user/`:

- `options.lua` - General Neovim settings
- `keymaps.lua` - Custom keybindings
- `lazy.lua` - Plugin specifications
- `lsp/` - LSP configuration
- `conform.lua` - Formatter configuration
- `lint.lua` - Linter configuration
- `dap.lua` - Debugger configuration

## Troubleshooting

### LSP not working
1. Check installed servers: `:Mason`
2. Check LSP status: `:LspInfo`
3. Restart LSP: `:LspRestart`

### Formatters not working
1. Check Mason: `:Mason`
2. Check conform: `:ConformInfo`
3. Manually format: `<leader>f` or `:Format`

### Java not working
1. Verify JAVA_HOME: `echo $JAVA_HOME`
2. Check jdtls: `:LspInfo` in a .java file
3. Restart Neovim

### Jupyter notebooks not working
1. Install Python plugin: `:UpdateRemotePlugins`
2. Initialize molten: `<leader>mi`
3. Select kernel: `:MoltenInit python3`

## Requirements

- Neovim >= 0.9.0
- Git
- Node.js >= 18 (for TypeScript/JavaScript)
- Python >= 3.8 (for Python development)
- Go >= 1.21 (for Golang development)
- Java >= 17 (for Java development)
- A Nerd Font (for icons)
- ripgrep (for Telescope text search)
- fd (for Telescope file search)

## Credits

This configuration is built with these excellent plugins:
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [mason.nvim](https://github.com/williamboman/mason.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [nvim-dap](https://github.com/mfussenegger/nvim-dap)
- [nvim-jdtls](https://github.com/mfussenegger/nvim-jdtls)
- [molten-nvim](https://github.com/benlubas/molten-nvim)

And many more!
