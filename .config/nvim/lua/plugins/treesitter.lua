return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false, -- the main branch does not support lazy-loading
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install({
                "c",
                "cpp",
                "cuda",
                "go",
                "lua",
                "javascript",
                "python",
                "bash",
                "comment",
                "rust",
                "yaml",
                "java",
                "glsl",
                "vim",
                "vimdoc",
                "query",
                "markdown",
                "markdown_inline",
            })

            -- highlighting is no longer enabled by the plugin, start it for any filetype that has a parser
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
                callback = function(args) pcall(vim.treesitter.start, args.buf) end,
            })
        end,
    },
    { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
}
