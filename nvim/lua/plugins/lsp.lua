-- Only diffs on top of LazyVim core + lang extras (go, python, typescript, yaml,
-- helm, markdown, terraform, docker). Server settings deep-merge, so don't
-- restate what an extra sets. Exception: a server's `keys` list replaces the extra's.
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      bashls = {},
      gopls = {
        settings = {
          gopls = {
            analyses = {
              shadow = true, -- 偵測變數遮蔽問題
            },
          },
        },
      },
      ruff = {
        keys = {
          {
            "<leader>co",
            LazyVim.lsp.action["source.organizeImports"],
            desc = "Organize Imports",
          },
        },
      },
      pyright = {
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              diagnosticMode = "workspace",
              useLibraryCodeForTypes = true,
              typeCheckingMode = "basic",
            },
          },
        },
      },
      -- settings + moveToFile refactoring come from the lang.typescript extra.
      -- Server keys REPLACE (not merge), so restate all keys here to keep the
      -- extra's gD/gR/cM/cD/cV plus our own <leader>co / <leader>cu.
      vtsls = {
        keys = {
          {
            "gD",
            function()
              local win = vim.api.nvim_get_current_win()
              local params = vim.lsp.util.make_position_params(win, "utf-16")
              LazyVim.lsp.execute({
                command = "typescript.goToSourceDefinition",
                arguments = { params.textDocument.uri, params.position },
                open = true,
              })
            end,
            desc = "Goto Source Definition",
          },
          {
            "gR",
            function()
              LazyVim.lsp.execute({
                command = "typescript.findAllFileReferences",
                arguments = { vim.uri_from_bufnr(0) },
                open = true,
              })
            end,
            desc = "File References",
          },
          { "<leader>co", LazyVim.lsp.action["source.organizeImports"], desc = "Organize Imports" },
          { "<leader>cM", LazyVim.lsp.action["source.addMissingImports.ts"], desc = "Add missing imports" },
          { "<leader>cu", LazyVim.lsp.action["source.removeUnused.ts"], desc = "Remove unused imports" },
          { "<leader>cD", LazyVim.lsp.action["source.fixAll.ts"], desc = "Fix all diagnostics" },
          {
            "<leader>cV",
            function()
              LazyVim.lsp.execute({
                title = "Select TypeScript Version",
                filter = "vtsls",
                command = "typescript.selectTypeScriptVersion",
              })
            end,
            desc = "Select TS workspace version",
          },
        },
      },
    },
    setup = {
      yamlls = function()
        Snacks.util.lsp.on({ name = "yamlls" }, function(buffer, _)
          if vim.bo[buffer].filetype == "helm" then
            vim.schedule(function()
              vim.cmd("LspStop ++force yamlls")
            end)
          end
        end)
      end,
    },
  },
}
