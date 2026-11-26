return {
    {
        "coder/claudecode.nvim",
        opts = {
            terminal = { provider = "none" },
        },
        keys = {
            { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer to Claude" },
            { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
        },
    },
}
