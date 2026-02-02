return {
    {
        "mfussenegger/nvim-dap",
        event = "VeryLazy", -- or you can use "BufReadPre" if you debug often
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "jay-babu/mason-nvim-dap.nvim",
            "williamboman/mason.nvim",
            "nvim-neotest/nvim-nio",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            require("mason").setup()
            require("mason-nvim-dap").setup({
                ensure_installed = { "codelldb" },
                automatic_installation = true,
                handlers = {}, -- you can auto-setup adapters here if you like
            })

            dapui.setup()

            -- codelldb adapter setup
            local codelldb_path = vim.fn.stdpath("data") .. "/mason/bin/codelldb"
            dap.adapters.codelldb = {
                type = "server",
                port = "${port}",
                executable = {
                    command = codelldb_path,
                    args = { "--port", "${port}" },
                },
            }

            dap.configurations.cpp = {
                {
                    name = "Launch file",
                    type = "codelldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                },
            }
            dap.configurations.c = dap.configurations.cpp

            -- Keymaps (will auto-load dap on use)
            vim.keymap.set("n", "<leader>db", function()
                require("lazy").load({ plugins = { "nvim-dap" } })
                dap.toggle_breakpoint()
            end, { desc = "Toggle breakpoint" })

            vim.keymap.set("n", "<leader>dr", function()
                require("lazy").load({ plugins = { "nvim-dap" } })
                dap.continue()
            end, { desc = "Start/Continue debugging" })

            -- Auto open/close UI
            dap.listeners.before.attach.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.launch.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated.dapui_config = function()
                dapui.close()
            end
            dap.listeners.before.event_exited.dapui_config = function()
                dapui.close()
            end
        end,
    },

    {
        "karb94/neoscroll.nvim",
        event = "WinScrolled",
        config = function()
            local neoscroll = require("neoscroll")
            neoscroll.setup({
                easing_function = "linear", -- smooth scrolling
                hide_cursor = false, -- optional
                duration_multiplier = 0.1,
                stop_eof = true,
                performance_mode = true,
            })
            local keymap = {
                -- Use the "sine" easing function
                ["<C-u>"] = function()
                    neoscroll.ctrl_u({ duration = 800, easing = "sine" })
                end,
                ["<C-d>"] = function()
                    neoscroll.ctrl_d({ duration = 800, easing = "sine" })
                end,
                -- Use the "circular" easing function
                ["<C-b>"] = function()
                    neoscroll.ctrl_b({ duration = 1300, easing = "linear" })
                end,
                ["<C-f>"] = function()
                    neoscroll.ctrl_f({ duration = 1300, easing = "linear" })
                end,
                -- When no value is passed the `easing` option supplied in `setup()` is used
                ["<C-y>"] = function()
                    neoscroll.scroll(-0.1, { move_cursor = false, duration = 400, easing = "sine" })
                end,
                ["<C-e>"] = function()
                    neoscroll.scroll(0.1, { move_cursor = false, duration = 400, easing = "sine" })
                end,
                -- Mouse/TouchPad scroll
                ["<ScrollWheelUp>"] = function()
                    neoscroll.scroll(-0.15, { move_cursor = true, duration = 350, easing = "sine" })
                end,
                ["<ScrollWheelDown>"] = function()
                    neoscroll.scroll(0.15, { move_cursor = true, duration = 350, easing = "sine" })
                end,
            }
            local modes = { "n", "v", "x" }
            for key, func in pairs(keymap) do
                vim.keymap.set(modes, key, func)
            end

            -- local t = {}
            -- t["<ScrollWheelUp>"] = { "scroll", { "-0.15", "true", "350" } }
            -- t["<ScrollWheelDown>"] = { "scroll", { "0.15", "true", "350" } }
            -- require("neoscroll.config").set_mappings(t)
        end,
        --lazy = false;
    },

    {
        "nvim-treesitter/nvim-treesitter",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("configs.treesitter")
        end,
    },

    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("nvchad.configs.lspconfig").defaults()
            require("configs.lspconfig")
        end,
    },

    {
        "williamboman/mason-lspconfig.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-lspconfig" },
        config = function()
            require("configs.mason-lspconfig")
        end,
    },

    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("configs.lint")
        end,
    },

    {
        "rshkarin/mason-nvim-lint",
        event = "VeryLazy",
        dependencies = { "nvim-lint" },
        config = function()
            require("configs.mason-lint")
        end,
    },

    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        config = function()
            require("configs.conform")
        end,
    },

    {
        "zapling/mason-conform.nvim",
        event = "VeryLazy",
        dependencies = { "conform.nvim" },
        config = function()
            require("configs.mason-conform")
        end,
    },
}
