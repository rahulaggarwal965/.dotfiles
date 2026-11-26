return {
    -- not lazy: its lsp/*.lua server definitions must be on the runtimepath for vim.lsp.enable
    { "neovim/nvim-lspconfig", lazy = false },
    { "ray-x/lsp_signature.nvim", lazy = true },
}
