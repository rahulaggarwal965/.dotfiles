vim.keymap.set("n", "<leader>lo", "<cmd>LspPyrightOrganizeImports<CR>", { buffer = true, silent = true, desc = "LSP: Organize imports" })

vim.keymap.set("n", "<leader>lp", function()
    local yank = vim.fn.getreg("+")
    yank = yank:gsub('"', '\\"')

    -- Get current line's indentation
    local current_line = vim.api.nvim_get_current_line()
    local indent = current_line:match("^(%s*)") or ""

    -- Create the line with the same indentation
    local line = indent .. string.format('print(f"{%s = }")', yank)

    -- Insert the line below the current one
    vim.api.nvim_put({ line }, "l", true, true)
end, { buffer = true, desc = "Insert Python f-string debug print of last yank with indentation" })
