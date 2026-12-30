return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        local ts = require("nvim-treesitter")

        -- ensure these language parsers are installed
        local ensure_installed = {
            "rust",
            "json",
            "yaml",
            "html",
            "css",
            "bash",
            "lua",
            "vim",
            "c",
            "cpp",
            "toml"
        }

        ts.install(ensure_installed)

        -- enable syntax highlighting
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "<filetype>" },
            callback = function (args)
                local buf = args.buf
                local ft = vim.bo[buf].filetype

                local lang = vim.treesitter.language.get_lang(ft)
                if not lang then
                    return
                end

                local ok_add = pcall(vim.treesitter.language.add, lang)
                if not ok_add then
                    return
                end

                pcall(vim.treesitter.start(), buf, lang)
            end,
        })
    end
}
