-- Force un rendu visible pour les imports Python
-- (s'applique après le colorscheme)
local function apply()
    -- Keywords d'import

    vim.api.nvim_set_hl(0, "@keyword.import", { bold = true })
    vim.api.nvim_set_hl(0, "@keyword.import.python", { bold = true })
    vim.api.nvim_set_hl(0, "@keyword", { bold = true })
    vim.api.nvim_set_hl(0, "@keyword.python", { bold = true })


    -- Modules / namespaces (optionnel, pour mieux distinguer)
    vim.api.nvim_set_hl(0, "@module", { link = "Include" })
    vim.api.nvim_set_hl(0, "@module.python", { link = "Include" })
    vim.api.nvim_set_hl(0, "@namespace", { link = "Include" })
    vim.api.nvim_set_hl(0, "@namespace.python", { link = "Include" })
end

apply()

-- Re-applique après chaque changement de colorscheme
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = apply,
})
