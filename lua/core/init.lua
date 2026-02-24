require("core.options")
require("core.keymaps")

-- To avoid unknown filetypes:
vim.filetype.add({
    extension = {
        jsx = "javascriptreact",
        tsx = "typescriptreact",
    },
})

vim.filetype.add({
    pattern = {
        ["docker%-compose.*%.ya?ml"] = "yaml.docker-compose",
        [".*gitlab.*%.ya?ml"] = "yaml.gitlab",
    },
})
