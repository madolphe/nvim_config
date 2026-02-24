return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        { "antosha417/nvim-lsp-file-operations", config = true },
        { "folke/lazydev.nvim",                  opts = {} },
    },
    keys = {
        { "<leader>ca", vim.lsp.buf.code_action,                                          desc = "Code Action",               mode = { "n", "v" } },
        { "gR",         "<cmd>Telescope lsp_references<CR>",                              desc = "Show LSP references",       mode = "n" },
        { "gD",         vim.lsp.buf.declaration,                                          desc = "Go to declaration",         mode = "n" },
        { "gd",         "<cmd>Telescope lsp_definitions<CR>",                             desc = "Show LSP definitions",      mode = "n" },
        { "gi",         "<cmd>Telescope lsp_implementations<CR>",                         desc = "Show LSP implementations",  mode = "n" },
        { "gt",         "<cmd>Telescope lsp_type_definitions<CR>",                        desc = "Show LSP type definitions", mode = "n" },
        { "gs",         vim.lsp.buf.signature_help,                                       desc = "Show LSP signature help",   mode = "n" },
        { "<leader>rn", vim.lsp.buf.rename,                                               desc = "Smart rename",              mode = "n" },
        { "<leader>D",  "<cmd>Telescope diagnostics bufnr=0<CR>",                         desc = "Show buffer diagnostics",   mode = "n" },
        { "<leader>d",  vim.diagnostic.open_float,                                        desc = "Show line diagnostics",     mode = "n" },
        { "[d",         function() vim.diagnostic.jump({ count = -1, float = true }) end, desc = "Go to previous diagnostic", mode = "n" },
        { "]d",         function() vim.diagnostic.jump({ count = 1, float = true }) end,  desc = "Go to next diagnostic",     mode = "n" },
        { "K",          vim.lsp.buf.hover,                                                desc = "Show documentation",        mode = "n" },
        { "<leader>rs", ":LspRestart<CR>",                                                desc = "Restart LSP",               mode = "n" },
        { "<leader>F",  function() vim.lsp.buf.format({ async = true }) end,              desc = "Format buffer",             mode = { "n", "x" } },
    },
    config = function()
        local cmp_nvim_lsp = require("cmp_nvim_lsp")

        vim.diagnostic.config({
            virtual_text = true,
            underline = true,
            update_in_insert = false,
            severity_sort = true,
            float = { border = "rounded" },

            -- Nouveau mécanisme pour les signs (au lieu de sign_define)
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = " ",
                    [vim.diagnostic.severity.WARN]  = " ",
                    [vim.diagnostic.severity.HINT]  = "󰌵 ",
                    [vim.diagnostic.severity.INFO]  = " ",
                },
                -- optionnel :
                -- numhl = {},
                -- linehl = {},
            },
        })


        -- 2) Capabilities (cmp)
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
        capabilities.offsetEncoding = { "utf-16" }
        capabilities.general = {
            positionEncodings = { "utf-16" },
        }
        -- 3) Config serveur(s) via l'API Neovim 0.11+
        -- IMPORTANT: on n'utilise plus require("lspconfig").X.setup

        -- PYTHON: pylsp (autocomplete + mypy)
        vim.lsp.config("pylsp", {
            capabilities = capabilities,
            settings = {
                pylsp = {
                    plugins = {
                        black = { enabled = false },
                        autopep8 = { enabled = false },
                        yapf = { enabled = false },

                        pyflakes = { enabled = false },
                        pycodestyle = { enabled = false },
                        mccabe = { enabled = false },

                        pylsp_mypy = { enabled = true },
                        jedi_completion = { fuzzy = true },
                        pylsp_isort = { enabled = false },
                    },
                },
            },
        })

        -- PYTHON: ruff (lint/format). On coupe hover pour ne pas écraser pylsp.
        vim.lsp.config("ruff", {
            capabilities = capabilities,
            on_attach = function(client, bufnr)
                client.server_capabilities.hoverProvider = false
            end,
            init_options = {
                settings = {
                    args = { "--extend-select", "I" },
                },
            },
        })

        -- LUA
        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            settings = {
                Lua = {
                    diagnostics = { globals = { "vim" } },
                    workspace = { library = vim.api.nvim_get_runtime_file("", true) },
                },
            },
        })

        -- 4) Activer les serveurs
        -- (tu peux ajouter d'autres serveurs ici)
        vim.lsp.enable({ "pylsp", "ruff", "lua_ls" })

        -- 5) (Optionnel) Token autocmd: garde si tu l'utilises vraiment
        vim.api.nvim_create_autocmd("LspTokenUpdate", {
            callback = function(args)
                -- hook dispo si tu veux customiser, sinon tu peux supprimer tout ce bloc
            end,
        })
    end,
}
