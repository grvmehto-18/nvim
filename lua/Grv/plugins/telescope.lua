return {
    "nvim-telescope/telescope.nvim",
    branch = "master", -- using master to fix deprecated warnings
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        "nvim-tree/nvim-web-devicons",
        "andrew-george/telescope-themes",
    },

    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")

        telescope.setup({
            defaults = {
                path_display = { "smart" },
                mappings = {
                    i = {
                        ["<C-k>"] = actions.move_selection_previous,
                        ["<C-j>"] = actions.move_selection_next,
                    },
                },
            },
            extensions = {
                themes = {
                    enable_previewer = true,
                    enable_live_preview = true,
                    persist = {
                        enabled = true,
                        path = vim.fn.stdpath("config") .. "/lua/colorscheme.lua",
                    },
                },
            },
        })

        telescope.load_extension("fzf")
        telescope.load_extension("themes")

        local map = vim.keymap.set

        -- =========================
        -- FILE SEARCH
        -- =========================

        map("n", "<leader>ff", function()
            require("telescope.builtin").find_files({
                hidden = true,
                follow = true,
            })
        end, { desc = "[F]ind [F]iles (hidden)" })

        -- =========================
        -- LIVE GREP
        -- =========================

        map("n", "<leader>fg", function()
            require("telescope.builtin").live_grep({
                additional_args = function()
                    return { "--hidden", "--no-ignore" }
                end,
            })
        end, { desc = "[F]ind by [G]rep (hidden)" })

        -- =========================
        -- DIAGNOSTICS
        -- =========================

        map("n", "<leader>fd", function()
            require("telescope.builtin").diagnostics()
        end, { desc = "[F]ind [D]iagnostics" })

        -- =========================
        -- RESUME
        -- =========================

        map("n", "<leader>fr", function()
            require("telescope.builtin").resume()
        end, { desc = "[F]inder [R]esume" })

        -- =========================
        -- RECENT FILES
        -- =========================

        map("n", "<leader>f.", function()
            require("telescope.builtin").oldfiles()
        end, { desc = "[F]ind Recent Files" })

        map("n", "<leader>pr", function()
            require("telescope.builtin").oldfiles()
        end, { desc = "Fuzzy find recent files" })

        -- =========================
        -- BUFFERS
        -- =========================

        map("n", "<leader>fb", function()
            require("telescope.builtin").buffers()
        end, { desc = "[F]ind Existing [B]uffers" })

        -- =========================
        -- WORD UNDER CURSOR
        -- =========================

        map("n", "<leader>pWs", function()
            local word = vim.fn.expand("<cWORD>")
            require("telescope.builtin").grep_string({ search = word })
        end, { desc = "Find Connected Words under cursor" })

        -- =========================
        -- THEME SWITCHER
        -- =========================

        map(
            "n",
            "<leader>ths",
            "<cmd>Telescope themes<CR>",
            { noremap = true, silent = true, desc = "Theme Switcher" }
        )
    end,
}
