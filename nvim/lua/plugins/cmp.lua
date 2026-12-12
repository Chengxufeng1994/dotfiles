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
}
