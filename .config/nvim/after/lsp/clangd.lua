return {
    cmd = {
        "clangd",
        "--background-index",
        "--header-insertion=iwyu",
        "--completion-style=bundled",
        "--malloc-trim",
    },
    filetypes = { "c", "cpp", "cuda", "objc", "objcpp" },
}
