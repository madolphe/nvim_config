return {
    -- Core DAP
    {
        "mfussenegger/nvim-dap",
        config = function()
            -- Rendre les breakpoints bien visibles (icônes + highlights)
            -- Tu peux changer les symboles si tu veux (●/⛔/◆ etc.)
            vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError", linehl = "", numhl = "" })
            vim.fn.sign_define("DapBreakpointCondition",
                { text = "◆", texthl = "DiagnosticWarn", linehl = "", numhl = "" })
            vim.fn.sign_define("DapLogPoint", { text = "◉", texthl = "DiagnosticInfo", linehl = "", numhl = "" })
            vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual", numhl = "" })
        end,
        keys = {
            -- Lancer / continuer
            { "<leader>bc", function() require("dap").continue() end,          desc = "DAP: Continue" },
            {
                "<leader>bj",
                function() require("dap").focus_frame() end,
                desc = "DAP: Jump to current frame",
            },
            -- Pas à pas
            { "<leader>bn", function() require("dap").step_over() end,         desc = "DAP: Step over" },
            { "<leader>bi", function() require("dap").step_into() end,         desc = "DAP: Step into" },
            { "<leader>bo", function() require("dap").step_out() end,          desc = "DAP: Step out" },

            -- Breakpoints
            { "<leader>bb", function() require("dap").toggle_breakpoint() end, desc = "DAP: Toggle breakpoint" },
            {
                "<leader>bB",
                function()
                    require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
                end,
                desc = "DAP: Conditional breakpoint",
            },
            {
                "<leader>bL",
                function()
                    require("dap").set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
                end,
                desc = "DAP: Log point",
            },

            -- Exécution / fin
            { "<leader>br", function() require("dap").repl.open() end,                          desc = "DAP: Open REPL" },
            { "<leader>bl", function() require("dap").run_last() end,                           desc = "DAP: Run last" },
            { "<leader>bt", function() require("dap").terminate() end,                          desc = "DAP: Terminate" },
            { "<leader>bd", function() require("dap").disconnect() end,                         desc = "DAP: Disconnect" },

            -- Utilitaires
            { "<leader>bh", function() require("dap").hover() end,                              desc = "DAP: Hover" },
            { "<leader>bE", function() require("dap").set_exception_breakpoints({ "all" }) end, desc = "DAP: Break on exceptions" },
        },
    },

    -- UI (facultatif mais top)
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
        },
        keys = {
            { "<leader>bu", function() require("dapui").toggle() end, desc = "DAP UI: Toggle" },
            {
                "<leader>be",
                function() require("dapui").eval() end,
                mode = { "n", "v" },
                desc = "DAP UI: Eval (cursor/selection)",
            },
        },
        config = function()
            local dap, dapui = require("dap"), require("dapui")

            -- UI avec un panneau Breakpoints explicite
            dapui.setup({
                layouts = {
                    -- Colonne gauche (de haut en bas) : Scopes (40%) / Stacks (30%) / Watches (30%)
                    {
                        position = "left",
                        size = 50, -- largeur (en colonnes). Ajuste 40-55 selon ton écran.
                        elements = {
                            { id = "scopes",  size = 0.40 },
                            { id = "stacks",  size = 0.30 },
                            { id = "watches", size = 0.30 },
                        },
                    },

                    -- Bas : REPL uniquement, pas de console
                    {
                        position = "bottom",
                        size = 15, -- hauteur (en lignes). Ajuste 10-20 selon préférence.
                        elements = {
                            { id = "repl", size = 1.0 },
                        },
                    },
                },
            })

            -- Ouvre/ferme l’UI automatiquement
            dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
            dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
        end,
    },
    {
        "Willem-J-an/visidata.nvim",
        dependencies = {
            "mfussenegger/nvim-dap",
            "rcarriga/nvim-dap-ui",
        },
        config = function()
            -- visidata.nvim a besoin d'un terminal externe pour nvim-dap
            require("dap").defaults.fallback.external_terminal = {
                command = "alacritty", -- <-- remplace par ton terminal (ex: "alacritty", "kitty", "wezterm", "gnome-terminal", etc.)
                args = { "-e" },       -- <-- args selon ton terminal
            }

            -- Keymap: en VISUAL, surligner la variable dans DAP Scopes puis lancer VisiData
            vim.keymap.set("v", "<leader>bv", require("visidata").visualize_pandas_df,
                { desc = "DAP: Visualize pandas DataFrame (VisiData)" }
            )
        end,
    },
    -- Python helper
    {
        "mfussenegger/nvim-dap-python",
        dependencies = { "mfussenegger/nvim-dap" },
        config = function()
            local mason_path = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
            require("dap-python").setup(mason_path)

            -- Toujours lancer le fichier Python courant
            local dap = require("dap")
            dap.configurations.python = {
                {
                    type = "python",
                    request = "launch",
                    name = "Launch current file",
                    program = "${file}", -- <-- fichier courant
                    console = "integratedTerminal",
                    justMyCode = true,
                    env = {
                        PYDEVD_WARN_EVALUATION_TIMEOUT = "30", -- augmente le timeout (par défaut ~3s)
                        PYDEVD_UNBLOCK_THREADS_TIMEOUT = "3",  -- optionnel: débloque d'autres threads si besoin
                    },
                },
            }
        end,
    },

    -- Virtual text (optionnel)
    {
        "theHamsta/nvim-dap-virtual-text",
        dependencies = { "mfussenegger/nvim-dap" },
        keys = {
            {
                "<leader>bv",
                function()
                    require("nvim-dap-virtual-text").toggle()
                end,
                desc = "DAP: Toggle virtual text",
            },
        },
        config = function()
            require("nvim-dap-virtual-text").setup({
                enabled = false, -- démarre désactivé (moins de bruit)
            })
        end,
    },

    -- Installer facilement les adapters via Mason
    {
        "jay-babu/mason-nvim-dap.nvim",
        dependencies = { "williamboman/mason.nvim", "mfussenegger/nvim-dap" },
        opts = {
            ensure_installed = { "python" },
            automatic_installation = true,
        },
    },
}
