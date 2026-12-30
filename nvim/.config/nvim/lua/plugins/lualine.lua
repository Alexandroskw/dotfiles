return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local lualine = require("lualine")

            local palette = {
                gray = "#928374";
                blue = "#458588";
                orange = "#d65d0e";
                red = "#cc241d";
                yellow = "#d79921";
                bg = "#282828",
                grey2 = "#3c3836",
                grey3 = "#665c54",
            }

            local lualine_palette = {
                normal = {
                    a = { bg = palette.gray, fg = palette.bg, gui = "bold" },
                    b = { bg = palette.grey2 },
                    c = { bg = palette.bg },
                    z = { bg = palette.gray, fg = palette.bg, gui = "bold" }
                },
                insert = {
                    a = { bg = palette.blue, fg = palette.bg, gui = "bold" },
                    b = { bg = palette.grey2 },
                    c = { bg = palette.bg },
                    z = { bg = palette.blue, fg = palette.bg, gui = "bold" },
                },
                visual = {
                    a = { bg = palette.orange, fg = palette.bg, gui = "bold" },
                    z = { bg = palette.orange, fg = palette.bg, gui = "bold" },
                },
                replace = {
                    a = { bg = palette.red, fg = palette.bg, gui = "bold" },
                    z = { bg = palette.red, fg = palette.bg, gui = "bold" },
                },
                command = {
                    a = { bg = palette.yellow, fg = palette.bg, gui = "bold" },
                    z = { bg = palette.yellow, fg = palette.bg, gui = "bold" },
                },
            }

            lualine.setup({
                icons_enabled = true,
                options = {
                    theme = lualine_palette,
                    component_separators = { left = "", right = "" },
                    section_separators = { left = "", right = "" },
                    disabled_filetypes = {},
                    always_divide_middle = true,
                    refresh = {
                        statusline = 1000,
                        tabline = 1000,
                        winbar = 1000,
                    },
                },
                inactive_sections = {
                    lualine_a = {},
                    lualine_b = {},
                    lualine_c = { "filename" },
                    lualine_x = { "location" },
                    lualine_y = {},
                    lualine_z = {},
                },
                tabline = {},
            })
        end
    },
}
