return {
    {
        "lervag/vimtex",
        lazy = false, -- vimtex lazy-loads itself, lazy-loading it with ft breaks inverse search
        init = function()
            -- vimtex reads these when it loads, so they cannot live in after/ftplugin
            vim.g.vimtex_view_method = "zathura"
            vim.g.vimtex_quickfix_mode = 0
            vim.g.vimtex_compiler_latexmk = { out_dir = "build" }
        end,
    },
}
