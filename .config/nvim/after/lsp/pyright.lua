local function uv_find_python(args, cwd)
    if vim.fn.executable("uv") == 0 then return end
    local result = vim.system(vim.list_extend({ "uv", "python", "find" }, args), { text = true, cwd = cwd }):wait()
    if result.code == 0 then return vim.trim(result.stdout) end
end

return {
    before_init = function(_, config)
        local script = vim.api.nvim_buf_get_name(0)
        local python = uv_find_python({ "--script", script }, config.root_dir) or uv_find_python({}, config.root_dir)
        config.settings.python.pythonPath = python
    end,
}
