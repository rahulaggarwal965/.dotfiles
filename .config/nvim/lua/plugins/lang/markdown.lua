return {
    {
        "preservim/vim-markdown",
        ft = "markdown",
        init = function()
            -- vim-markdown reads these when its ftplugin/syntax loads, so they cannot live in after/ftplugin
            vim.g.vim_markdown_strikethrough = 1
            vim.g.vim_markdown_auto_insert_bullets = 0
            vim.g.vim_markdown_new_list_item_indent = 0
        end,
    },
    {
        "toppair/peek.nvim",
        build = "deno task --quiet build:fast",
        opts = function()
            vim.api.nvim_create_user_command("PeekOpen", require("peek").open, {})
            vim.api.nvim_create_user_command("PeekClose", require("peek").close, {})
            return {
                app = "browser",
            }
        end,
        keys = {
            {
                "\\ll",
                function()
                    local peek = require("peek")
                    if peek.is_open() then
                        peek.close()
                    else
                        peek.open()
                    end
                end,
                ft = "markdown",
                desc = "Preview Markdown File",
            },
        },
    },
}
