local opt = vim.opt -- raccourci pour un peu plus de concision

-- numéros de ligne
opt.relativenumber = true -- affichage des numéros de ligne relatives à la position actuelle du curseur
opt.number = true         -- affiche le numéro absolu de la ligne active lorsque que relativenumber est activé

-- tabs & indentation
opt.tabstop = 4       -- 4 espaces pour les tabulations
opt.softtabstop = 4
opt.shiftwidth = 4    -- 4 espaces pour la taille des indentations
opt.expandtab = true  -- change les tabulations en espaces
opt.autoindent = true -- on garde l'indentation actuelle à la prochaine ligne

-- recherche
opt.ignorecase = true -- ignore la casse quand on recherche
opt.smartcase = true  -- sauf quand on fait une recherche avec des majuscules, on rebascule en sensible à la casse
opt.hlsearch = true   -- surlignage de toutes les occurences de la recherche en cours

-- ligne du curseur:
opt.cursorline = true -- surlignage de la ligne active

-- apparence
opt.termguicolors = true -- active couleurs 24 bits indisp pour highligts, LSP...

-- presse papier
opt.clipboard = "unnamedplus"      -- on utilise le presse papier du système par défaut

opt.undofile = true                -- on autorise l'undo à l'infini (même quand on revient sur un fichier qu'on avait fermé)

opt.backspace = "indent,eol,start" -- autorise backspace à suppr l'indentation auto, passer les fins de ligne

-- affichage de caractères invisibles:
opt.list = true
opt.listchars:append({
    nbsp = "␣", --espace insécable
    trail = "•", -- espace fin de ligne
    precedes = "«",
    extends = "»",
    tab = "> ",
})


-- FOLDING TREE-SITTER
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
