return {
  "mason-org/mason.nvim",
  dependencies = {
    "mason-org/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- import de mason
    local mason = require("mason")
    -- import de mason-lspconfig
    local mason_lspconfig = require("mason-lspconfig")
    -- impoer de mason_tool_installer
    local mason_tool_installer = require("mason-tool-installer")

    -- Active mason et personnalise les icônes
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    mason_lspconfig.setup({
      automatic_enable = true,
      -- Liste des serveurs à installer par défaut
      -- List des serveurs possibles : https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md
      -- Vous pouvez ne pas en mettre ici et tout installer en utilisant :Mason
      -- Mais au lieu de passer par :Mason pour installer, je vous recommande d'ajouter une entrée à cette liste
      -- Ça permettra à votre configuration d'être plus portable
      ensure_installed = {
        "pylsp",      -- Python
        "ts_ls",        -- JS/TS
        "html",         -- HTML
        "cssls",        -- CSS
        "yamlls",       -- YAML
        "jsonls",       -- JSON
      },
    })
  
    -- Configuration de l'installateur pour les formatters et linters
    mason_tool_installer.setup({
      ensure_installed = {
        "prettier", -- Formatter multi-langage (JS, HTML, CSS, etc.)
        "black",    -- Formatter Python
        "ruff",     -- Linter et Formatter Python ultra-rapide
      },
    }) 

  end,
}

