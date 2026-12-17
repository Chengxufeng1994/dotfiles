return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true, -- 顯示 .gitignore、.claude 等 . 開頭的檔案
            ignored = true, -- 顯示 Git ignored files（如 .env）
          },
        },
      },
    },
  },
}
