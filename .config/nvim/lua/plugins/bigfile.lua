return {
    {
        "folke/snacks.nvim",
        -- must load at startup for bigfile, otherwise the gitbrowse key in git.lua makes the plugin lazy
        lazy = false,
        priority = 1000,
        opts = {
            bigfile = {},
        },
    },
}
