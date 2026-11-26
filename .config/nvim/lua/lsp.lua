-- Server definitions come from nvim-lspconfig's lsp/*.lua, overrides live in after/lsp/*.lua
local servers = { "clangd", "pyright", "lua_ls", "gopls", "rust_analyzer", "bashls", "texlab" }

local function on_attach(client, bufnr)
    require("lsp_signature").on_attach({
        bind = true,
        hint_enable = true,
        fix_pos = false,
        hint_prefix = "󰌵 ",
        hint_scheme = "String",
        handler_opts = { border = "single" },
    }, bufnr)

    local function map(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc }) end

    map("n", "gd", vim.lsp.buf.definition, "LSP: Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "LSP: Go to declaration")
    map("n", "gi", vim.lsp.buf.implementation, "LSP: Go to implementation")
    map("n", "gt", vim.lsp.buf.type_definition, "LSP: Go to type definition")
    map("n", "gr", vim.lsp.buf.references, "LSP: Go to references")
    map("n", "K", vim.lsp.buf.hover, "LSP: Show definition")
    map("n", "gR", vim.lsp.buf.rename, "LSP: Rename symbol")
    map("n", "<leader>lR", vim.lsp.buf.rename, "LSP: Rename Symbol")
    map({ "n", "x" }, "<leader>la", vim.lsp.buf.code_action, "LSP: Code Action")

    map("n", "[e", function() vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR }) end, "LSP: Previous Error")
    map("n", "]e", function() vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR }) end, "LSP: Next Error")
    map("n", "<leader>lc", function() vim.diagnostic.hide(nil, 0) end, "LSP: Clear diagnostics")
    map("n", "<leader>ll", vim.diagnostic.open_float, "LSP: Show line diagnostics")
    map("n", "<leader>lQ", vim.diagnostic.setloclist, "LSP: Add diagnostics to quickfix list")

    local telescope = require("telescope.builtin")
    map("n", "<leader>lr", telescope.lsp_references, "Search: references for symbol")
    map("n", "<leader>ld", telescope.lsp_definitions, "Search: definitions for symbol")
    map("n", "<leader>li", telescope.lsp_implementations, "Search: implementations for symbols")
    map("n", "<leader>ls", telescope.lsp_document_symbols, "Search: file symbols")
    map("n", "<leader>lS", telescope.lsp_dynamic_workspace_symbols, "Search: project symbols")
    map("n", "<leader>lg", function() telescope.diagnostics({ bufnr = 0 }) end, "Search: buffer diagnostics")
    map("n", "<leader>lG", telescope.diagnostics, "Search: project diagnostics")
end

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client then on_attach(client, args.buf) end
    end,
})

vim.keymap.set("n", "<leader>lx", "<cmd>lsp stop<CR>", { silent = true, desc = "LSP: Stop LSP" })
vim.keymap.set("n", "<leader>lX", "<cmd>lsp enable<CR>", { silent = true, desc = "LSP: Start LSP" })

local capabilities = vim.lsp.protocol.make_client_capabilities()
local completion_item = capabilities.textDocument.completion.completionItem
completion_item.snippetSupport = true
completion_item.preselectSupport = true
completion_item.insertReplaceSupport = false
completion_item.labelDetailsSupport = true
completion_item.deprecatedSupport = true
completion_item.commitCharactersSupport = true
completion_item.tagSupport = { valueSet = { 1 } }
completion_item.resolveSupport = {
    properties = {
        "documentation",
        "detail",
        "additionalTextEdits",
    },
}

vim.lsp.config("*", {
    capabilities = capabilities,
    flags = { debounce_text_changes = 100 },
})

-- servers whose executable is missing are skipped (and logged to :LspLog) instead of erroring
vim.lsp.enable(servers)

vim.diagnostic.config({
    virtual_text = true,
    underline = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "󰅙",
            [vim.diagnostic.severity.WARN] = "",
            [vim.diagnostic.severity.INFO] = "󰋼",
            [vim.diagnostic.severity.HINT] = "󰌵",
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
            [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
            [vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
            [vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
        },
    },
    jump = { float = true, wrap = true },
    float = { border = "rounded", source = "if_many" },
    severity_sort = true,
})
