return {
    {
        "saghen/blink.cmp",
        dependencies = { "rafamadriz/friendly-snippets"  },

        version = '1.*',

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            keymap = { preset = "default" },

            appearance = {
                nerd_font_variant = "mono"
            },

            completion = { documentation = { auto_show = true } },

            sources = {
                default = { "lsp", "path", "snippets", "buffer" },
            },

            fuzzy = { implementation = "prefer_rust_with_warning" }
        },
        opts_extend = { "sources.default" },
    },
    {
        "rachartier/tiny-cmdline.nvim",
        config = function()
            require("vim._core.ui2").enable({})
            vim.o.cmdheight = 0
            local tiny = require("tiny-cmdline")

            tiny.setup({
                on_reposition = tiny.adapters.blink,
                width = {
                    value = "70%",
                },
            })
        end,
    },
}
