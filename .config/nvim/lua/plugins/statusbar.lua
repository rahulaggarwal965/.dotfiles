local function diff_source()
    local gitsigns = vim.b.gitsigns_status_dict
    if gitsigns then
        return {
            added = gitsigns.added,
            modified = gitsigns.changed,
            removed = gitsigns.removed,
        }
    end
end

local filename = {
    "filename",
    path = 2,
    fmt = function(absolute_path)
        if vim.startswith(absolute_path, vim.uv.cwd() .. "/") then
            -- TODO(rahul): make this relative?
            return vim.fs.basename(absolute_path)
        else
            return absolute_path
        end
    end,
}

local branch = {
    "b:gitsigns_head",
    icon = "",
    color = { gui = "bold" },
    on_click = function() require("telescope.builtin").git_branches() end,
}

local lsp = {
    function()
        local status = ""
        local bufnr = vim.api.nvim_get_current_buf()
        local clients = vim.lsp.get_clients({ bufnr = bufnr })
        if not next(clients) then
            return status
        else
            local _, client = next(clients)
            return client.name
        end
    end,
    color = { gui = "bold" },
    on_click = function() vim.cmd("checkhealth vim.lsp") end,
}

-- `python --version` is cached per virtualenv, the statusline is redrawn far too often to spawn a process each time
local python_versions = {}
local python_env = {
    function()
        local venv = vim.env.VIRTUAL_ENV
        local key = venv or ""
        if python_versions[key] == nil then
            local ok, result = pcall(function() return vim.system({ "python", "--version" }, { text = true }):wait() end)
            python_versions[key] = ok and result.code == 0 and vim.split(vim.trim(result.stdout), " ")[2] or ""
        end
        local version = python_versions[key]
        if venv then return string.format("%s (%s)", version, vim.fs.basename(venv)) end
        return version
    end,
    padding = { left = 0, right = 1 },
    cond = function() return vim.bo.filetype == "python" end,
}

return {
    {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                theme = "tokyonight",
                component_separators = "",
                section_separators = "",
                ignore_focus = { "TelescopePrompt", "NvimTree", "lspinfo", "packer" },
                disabled_filetypes = {
                    statusline = { "NvimTree", "packer" },
                },
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { branch },
                lualine_c = { filename, { "diff", source = diff_source } },
                lualine_x = { "diagnostics", lsp },
                lualine_y = { "filetype", python_env },
                lualine_z = { "location" },
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { filename },
                lualine_x = { "location" },
                lualine_y = {},
                lualine_z = {},
            },
        },
    },
}
