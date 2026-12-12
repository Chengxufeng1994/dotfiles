return {

  -- tokyonight
  {
    "folke/tokyonight.nvim",
    lazy = true,
    priority = 1000,
    opts = {
      style = "storm",
      transparent = false,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_highlights = function(hl, c)
        -- 自訂 mini.cursorword 高亮，讓效果更明顯
        hl.MiniCursorword = { bg = c.bg_highlight, underline = true }
        hl.MiniCursorwordCurrent = { bg = c.bg_highlight, underline = true }
      end,
    },
  },

  -- catppuccin (base spec + integrations come from LazyVim)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "macchiato",
      custom_highlights = function(c)
        -- 自訂 mini.cursorword 高亮，讓效果更明顯
        return {
          MiniCursorword = { bg = c.surface0, style = { "underline" } },
          MiniCursorwordCurrent = { bg = c.surface0, style = { "underline" } },
        }
      end,
    },
  },

  -- Configure LazyVim to load catppuccin
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-macchiato",
    },
  },
}
