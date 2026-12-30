return {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,

    config = function()
        require("oil").setup({
            default_file_explorer = true,
            columns = { "icon" },
            keymaps = {
                ["g?"] = { "actions.show_help", mode = "n" },
                ["M-h"] = { "actions.select_split", mode = "n" },
            },
            view_options = {
                show_hidden = true,
            },
            delete_to_trash = true,
        })

        vim.keymap.set("n", "<leader>fo", require("oil").toggle_float, { desc = "Toggle float Oil" })
    end
}
