-- On définit notre touche leader sur espace
vim.g.mapleader = " "

-- Raccourci pour la fonction set
local keymap = vim.keymap.set

-- on utilise ;; pour sortir du monde insertion
keymap("i", ";;", "<ESC>", { desc = "Get out of insert mode ;;" })

-- Visual: déplacer le bloc sélectionné vers le bas / haut, garder la sélection
keymap("v", "<C-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap("v", "<C-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Changement de fenêtre, notamment utile pour nvim-tree
keymap("n", "<C-h>", "<C-w>h", { desc = "Déplace le curseur dans la fenêtre de gauche" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Déplace le curseur dans la fenêtre du bas" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Déplace le curseur dans la fenêtre du haut" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Déplace le curseur dans la fenêtre droite" })

-- Gestion des fenêtres (Splits)
keymap('n', '<leader>wv', '<C-w>v', { desc = "Split Vertical" })
keymap('n', '<leader>wh', '<C-w>s', { desc = "Split Horizontal" })
keymap('n', '<leader>we', '<C-w>=', { desc = "Équilibrer les fenêtres" }) -- Redimensionne 50/50
keymap('n', '<leader>wx', ':close<CR>', { desc = "Fermer la fenêtre" })

-- Passer au buffer suivant/précédent
keymap('n', '<Tab>', ':bnext<CR>')
keymap('n', '<S-Tab>', ':bprevious<CR>')
-- Fermer le buffer actuel (sans fermer la fenêtre/split)
-- Astuce : utiliser :bp|bd # permet de ne pas casser ton layout de fenêtres
-- :bp|bd = buffer previous puis buffer delete le #CR dernier buffer
keymap('n', '<leader>x', ':bp|bd #<CR>', { desc = "Fermer le buffer" })

-- Sauvegarder le fichier (Ctrl+s ou Cmd+s selon le terminal)
-- Dans beaucoup de terminaux, <D-s> correspond à Command+S
keymap({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Sauvegarder le fichier" })
keymap({ "n", "i", "v" }, "<D-s>", "<cmd>w<cr><esc>", { desc = "Sauvegarder le fichier" })

-- Appuyer sur Échap pour retirer le surlignage de la recherche
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Nettoyer le surlignage de la recherche" })

-- Recharger la configuration sans quitter (peut ne pas tout rafraîchir selon les plugins)
keymap("n", "<leader>sv", "<cmd>source $MYVIMRC<cr>", { desc = "Sourcer la configuration" })

-- Ouvre un terminal dans un nouvel onglet (et réutilise l'onglet si déjà ouvert)
keymap("n", "<leader>T", function()
    -- Cherche un buffer terminal existant
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(bufnr) and vim.bo[bufnr].buftype == "terminal" then
            -- Aller sur une fenêtre qui affiche ce buffer, sinon l'afficher dans un nouvel onglet
            local wins = vim.fn.win_findbuf(bufnr)
            if #wins > 0 then
                vim.api.nvim_set_current_win(wins[1])
            else
                vim.cmd("tabnew")
                vim.api.nvim_set_current_buf(bufnr)
            end
            vim.cmd("startinsert")
            return
        end
    end

    -- Sinon, créer un nouveau terminal
    vim.cmd("tabnew | terminal")
    vim.cmd("startinsert")
end, { desc = "Terminal in new tab" })

keymap("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal: normal mode" })

-- Resize vertical splits easily
keymap("n", "<leader>w<Left>", function()
    vim.cmd("vertical resize -5")
end, { desc = "Resize window left" })

keymap("n", "<leader>w<Right>", function()
    vim.cmd("vertical resize +5")
end, { desc = "Resize window right" })

keymap("n", "<leader>qq", function()
    local current = vim.api.nvim_get_current_buf()
    -- Trouver un autre buffer listé qui n'est pas NvimTree
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if buf ~= current
            and vim.bo[buf].buflisted
            and vim.bo[buf].filetype ~= "NvimTree" then
            vim.cmd("buffer " .. buf)
            vim.cmd("bdelete " .. current)
            return
        end
    end
    -- Fallback : juste supprimer
    vim.cmd("bdelete " .. current)
end)

-- Make diffs easier:
-- Diff navigation
keymap("n", "<leader>dj", "]c", { desc = "Diff: next hunk" })
keymap("n", "<leader>dk", "[c", { desc = "Diff: prev hunk" })
-- Merge helpers
keymap("n", "<leader>do", ":diffget<CR>", { desc = "Diff: get from other" })
keymap("n", "<leader>dp", ":diffput<CR>", { desc = "Diff: put to other" })


