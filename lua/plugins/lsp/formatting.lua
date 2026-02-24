
return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" }, -- Charge le plugin quand on ouvre un fichier
  config = function()
    local conform = require("conform")

    conform.setup({
      formatters_by_ft = {
        -- Utilise Prettier pour tous ces langages
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        -- Pour Python, on peut enchaîner Ruff puis Black, ou juste un seul
        -- Ruff est souvent utilisé pour organiser les imports et Black pour le style
        python = { "ruff_format", "black" },
      },
      -- Formatage automatique à la sauvegarde
      format_on_save = {
        lsp_fallback = true, -- Si le formatter n'est pas dispo, essaie le LSP
        async = false,
        timeout_ms = 500,
      },
    })

    -- Raccourci clavier pour formater manuellement
    vim.keymap.set({ "n", "v" }, "<leader>mp", function()
      conform.format({
        lsp_fallback = true,
        async = false,
        timeout_ms = 500,
      })
    end, { desc = "Formater le fichier ou la sélection (Prettier/Black/etc.)" })
  end,
}
