return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true, -- 顯示 .env、.gitignore、.claude
            ignored = false, -- 不顯示 Git ignored files
          },
        },
      },
    },
  },
}
