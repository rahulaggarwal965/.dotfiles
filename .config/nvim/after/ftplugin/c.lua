vim.keymap.set("n", "gh", "<cmd>LspClangdSwitchSourceHeader<CR>", { buffer = true, silent = true, desc = "LSP: Switch source/header" })

vim.cmd("setlocal fo-=ro")
