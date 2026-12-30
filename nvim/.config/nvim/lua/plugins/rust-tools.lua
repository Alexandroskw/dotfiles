return {
    {
        "rust-lang/rust.vim",
    },
    {
        "mrcjkb/rustaceanvim",
        version = '^9',
        lazy = false,

        config = function ()
            vim.g.rustaceanvim = {
                tools = {}
            }
        end
    },
}
