return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",

        config = function()
            local ts = require("nvim-treesitter")

            -- Config "main" (nouvelle API)
            ts.setup({
                -- optionnel : où installer parsers + queries (prioritaire sur runtimepath)
                -- install_dir = vim.fn.stdpath("data") .. "/site",
            }) -- :contentReference[oaicite:1]{index=1}

            -- Installation des parsers (nouvelle API)
            -- (asynchrone ; TSUpdate reste recommandé)
            ts.install({
                "python",
                "lua",
                "bash",
                "c",
                "html",
                "javascript",
                "typescript",
                "vim",
                "vimdoc",
                "markdown",
            }) -- :contentReference[oaicite:2]{index=2}

            -- Activer treesitter par buffer (sinon textobjects ne “voit” rien)
            -- On protège avec pcall pour éviter les erreurs si parser manquant.
            vim.api.nvim_create_autocmd("FileType", {
                callback = function()
                    pcall(vim.treesitter.start)
                end,
            }) -- :contentReference[oaicite:3]{index=3}
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        lazy = false,
        dependencies = { "nvim-treesitter/nvim-treesitter" },

        config = function()
            require("nvim-treesitter-textobjects").setup({
                move = {
                    set_jumps = true,
                },
            }) -- :contentReference[oaicite:4]{index=4}

            -- Next/Prev function/class avec tes mappings
            local move = require("nvim-treesitter-textobjects.move")

            vim.keymap.set({ "n", "x", "o" }, "<leader>fn", function()
                move.goto_next_start("@function.outer", "textobjects")
            end, { desc = "Next function" })

            vim.keymap.set({ "n", "x", "o" }, "<leader>fN", function()
                move.goto_previous_start("@function.outer", "textobjects")
            end, { desc = "Prev function" })

            vim.keymap.set({ "n", "x", "o" }, "<leader>fc", function()
                move.goto_next_start("@class.outer", "textobjects")
            end, { desc = "Next class" })

            vim.keymap.set({ "n", "x", "o" }, "<leader>fC", function()
                move.goto_previous_start("@class.outer", "textobjects")
            end, { desc = "Prev class" })
        end,
    },
}
