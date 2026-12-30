return {
    "EdenEast/nightfox.nvim",
    priority = 1000,
    config = function()
        require("nightfox").setup({
            options = {
                terminal_colors = true,
                dim_inactive = true,
                styles = {
                    comments = "italic",
                    keywords = "italic",
                    functions = "bold",
                },
            }
        })
        vim.cmd("colorscheme nightfox")
    end,
}
