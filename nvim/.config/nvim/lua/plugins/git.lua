return {
    {
        "tpope/vim-fugitive",
        config = function()
            vim.keymap.set("n", "<leader>gd", "<CMD>git diff %<CR>", { desc = "Diff the actual file" })
            vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "Status of the actual repository" })
        end
    },
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup()

            vim.keymap.set("n", "}h", "<CMD>Gitsigns nav_hunk next<CR>", { desc = "Navigate to the next hunk in Gitsigns" })
            vim.keymap.set("n", "<leader>p", "<CMD>Gitsigns preview_hunk<CR>", { desc = "Preview hunk in Gitsigns" })
            vim.keymap.set("n", "<leader>tb", "<CMD>Gitsigns toggle_current_line_blame<CR>", { desc = "Toggle the current lines in Gitsigns" })
        end

    },
}
