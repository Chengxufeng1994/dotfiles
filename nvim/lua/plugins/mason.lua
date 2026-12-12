return {
  {
    "mason-org/mason.nvim",
    opts = {
      -- LSP servers are installed from lspconfig `servers`, and most tools by the
      -- enabled extras (opts_extend merges this list); add only what nothing else does.
      ensure_installed = {
        "golines", -- conform go formatter
        "debugpy", -- nvim-dap-python adapter
        "yamlfmt", -- conform yaml formatter
        "vim-language-server",
        "rust-analyzer",
        "codespell",
        "misspell",
        "cspell",
      },
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
      max_concurrent_installers = 10,
    },
  },
}
