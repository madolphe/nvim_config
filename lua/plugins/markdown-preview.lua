-- lua/plugins/markdown-preview.lua
-- Live preview Markdown (GFM) in your browser.

return {
    "iamcco/markdown-preview.nvim",
    ft = { "markdown" },
    -- Install the Node app once (required by the plugin)
    build = "cd app && npm install",
    -- IMPORTANT: mkdp settings must be set BEFORE the plugin loads.
    init = function()
        -- Open preview automatically when you run :MarkdownPreview
        vim.g.mkdp_auto_start = 0
        -- Close preview when you close the buffer
        vim.g.mkdp_auto_close = 1
        -- Refresh preview when leaving insert mode
        vim.g.mkdp_refresh_slow = 0
        -- Use GitHub-flavored markdown renderer
        vim.g.mkdp_markdown_css = ""
        vim.g.mkdp_highlight_css = ""
        -- Pick a specific browser if you want (optional)
        -- Examples: "Google Chrome", "Firefox", "Safari"
        -- vim.g.mkdp_browser = "Google Chrome"
    end,
    config = function()
        -- Keymaps:
        -- <leader>mp : toggle preview (start if stopped, stop if running)
        -- <leader>mo : open/start preview
        -- <leader>ms : stop preview
        local function toggle_md_preview()
            -- The plugin doesn't expose a pure Lua API; we use its Vim commands.
            -- We detect if a preview is already open using its internal flag if present.
            if vim.g.mkdp_is_previewing == 1 then
                vim.cmd("MarkdownPreviewStop")
            else
                vim.cmd("MarkdownPreview")
            end
        end

        vim.keymap.set("n", "<leader>mp", toggle_md_preview, {
            desc = "Markdown Preview: toggle (browser)",
            silent = true,
        })

        vim.keymap.set("n", "<leader>mo", "<cmd>MarkdownPreview<CR>", {
            desc = "Markdown Preview: open/start (browser)",
            silent = true,
        })

        vim.keymap.set("n", "<leader>ms", "<cmd>MarkdownPreviewStop<CR>", {
            desc = "Markdown Preview: stop",
            silent = true,
        })
    end,
}
