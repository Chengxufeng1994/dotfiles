-- blink.cmp comes from the coding.blink extra; only diffs from LazyVim's defaults here.
return {
  {
    "saghen/blink.cmp",
    dependencies = {
      "saghen/blink.compat", -- the extra marks it optional; listing it here enables it
      { "petertriho/cmp-git", opts = {} }, -- lang.git only wires cmp-git into nvim-cmp
    },
    opts = {
      completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" } },
      },
      signature = {
        enabled = true,
        window = { border = "rounded" },
      },
      sources = {
        compat = { "git" }, -- cmp-git: commits/issues/mentions in gitcommit buffers
      },
    },
  },

  -- Let blink own insert-mode <C-k> (toggle signature). LazyVim's LSP map steals it
  -- whenever a server attaches after blink set its buffer keymaps. Append via a
  -- function: a `servers["*"].keys` table would replace every default LSP key.
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      table.insert(opts.servers["*"].keys, { "<c-k>", false, mode = "i" })
    end,
  },
}
