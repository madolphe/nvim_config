return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")
        local action_state = require("telescope.actions.state")

        -- Ouvre toutes les entrées marquées (multi-selection)
        local function open_marked(prompt_bufnr)
            local picker = action_state.get_current_picker(prompt_bufnr)
            local selections = picker:get_multi_selection()

            -- Si rien n'est marqué : ouvre juste l'entrée courante
            if vim.tbl_isempty(selections) then
                actions.select_default(prompt_bufnr)
                return
            end

            actions.close(prompt_bufnr)

            -- Ouvre chaque fichier marqué
            for _, entry in ipairs(selections) do
                -- selon le picker, le chemin peut être dans path / filename
                local path = entry.path or entry.filename or entry[1]
                if path then
                    vim.cmd("edit " .. vim.fn.fnameescape(path))
                end
            end
        end

        telescope.setup({
            defaults = {
                prompt_prefix = " ",
                selection_caret = " ",
                path_display = { "smart" },
                file_ignore_patterns = { ".git/", "node_modules" },

                mappings = {
                    i = {
                        ["<C-j>"] = actions.move_selection_next,
                        ["<C-k>"] = actions.move_selection_previous,

                        -- Marquage multi-fichiers
                        ["<Tab>"] = actions.toggle_selection + actions.move_selection_next,
                        ["<S-Tab>"] = actions.toggle_selection + actions.move_selection_previous,

                        -- Ouvrir tous les marqués
                        ["<C-o>"] = open_marked,
                    },
                    n = {
                        ["<Tab>"] = actions.toggle_selection + actions.move_selection_next,
                        ["<S-Tab>"] = actions.toggle_selection + actions.move_selection_previous,
                        ["<C-o>"] = open_marked,
                    },
                },
            },
        })

        telescope.load_extension("fzf")

        local keymap = vim.keymap
        keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>",
            { desc = "Recherche de chaînes de caractères dans les noms de fichiers" })
        keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",
            { desc = "Recherche de chaînes de caractères dans le contenu des fichiers" })
        keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>",
            { desc = "Recherche de chaînes de caractères dans les noms de buffers" })
        keymap.set("n", "<leader>fx", "<cmd>Telescope grep_string<cr>",
            { desc = "Recherche de la chaîne de caractères sous le curseur" })
        keymap.set("n", "<leader>sk", require('telescope.builtin').keymaps, { desc = "[S]earch [K]eymaps" })
    end,
}
