return {
	{
		"stevearc/overseer.nvim",
		cmd = {
			"OverseerOpen",
			"OverseerClose",
			"OverseerToggle",
			"OverseerSaveBundle",
			"OverseerLoadBundle",
			"OverseerDeleteBundle",
			"OverseerRunCmd",
			"OverseerRun",
			"OverseerInfo",
			"OverseerBuild",
			"OverseerQuickAction",
			"OverseerTaskAction",
			"OverseerClearCache",
		},
        init = function ()
            require("config.keybindings").mapOverseer()
        end,
        config = function()
            local overseer = require("overseer")
            overseer.setup({
                dap = false,
                task_list = {
                    -- overseer 的设置项是 keymaps，写成 bindings 会被忽略
                    keymaps = {
                        ["<C-u>"] = false,
                        ["<C-d>"] = false,
                        ["<C-h>"] = false,
                        ["<C-j>"] = false,
                        ["<C-k>"] = false,
                        ["<C-l>"] = false,
                    },
                },
            })
        end
	},
}
