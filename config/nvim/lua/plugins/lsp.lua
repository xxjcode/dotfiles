return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup()
		end,
	},
	{
		"neovim/nvim-lspconfig",
        dependencies = {
            "saghen/blink.cmp"
        },
        opts = {
            servers = {
                lua_ls = {},
                gopls = {},
                pylsp = {
                    --[[settings = {
                        pylsp = {
                            plugins = {
                                rope_completion = {
                                    enabled = false
                                },
                                jedi_completion = {
                                    enabled = true,
                                    eager = true,
                                    include_class_objects = true,
                                    include_function_objects = true
                                }
                            }
                        }
                    }]]
                },
                -- ruff与basedpyright协同，ruff主做lint和format，basedpyright关闭lint主做类型检查
                ruff = {
                    init_options = {
                        settings = {
                            lint = { enable = true },
                            format = { enable = false }, -- 关闭ruff格式化，交给conform插件接管
                        },
                    },
                    -- init_params.capabilities 在 before_init 之前就已生成，
                    -- 必须修改第一个参数 params；改第二个参数 config.capabilities 不会生效
                    before_init = function(params)
                        params.capabilities.textDocument.completion = nil -- 关闭补全，交给basedpyright
                    end,
                },
                basedpyright = {
                    settings = {
                        basedpyright = {
                            analysis = {
                                -- 关闭所有风格检查(lint)，交给ruff
                                diagnosticSeverityOverrides = {
                                    reportUnusedImport = "none",
                                    reportUnusedVariable = "none",
                                    reportDuplicateImport = "none",
                                    reportUnusedFunction = "none",
                                    reportUnusedClass = "none",
                                },
                            }
                        }
                    }
                },
                pyright = {},
                clangd = {},
                tinymist = {
                    on_attach = function(client, bufnr)
                        vim.keymap.set("n", "<leader>Tp", function()
                            client:exec_cmd({
                                title = "pin",
                                command = "tinymist.pinMain",
                                arguments = { vim.api.nvim_buf_get_name(0) },
                            }, { bufnr = bufnr })
                        end, { desc = "[T]inymist [P]in", noremap = true })

                        vim.keymap.set("n", "<leader>Tu", function()
                            client:exec_cmd({
                                title = "unpin",
                                command = "tinymist.pinMain",
                                arguments = { vim.v.null },
                            }, { bufnr = bufnr })
                        end, { desc = "[T]inymist [U]npin", noremap = true })
                    end,
                },
            }
        },
        config = function(_,opts)
            for server, config in pairs(opts.servers) do
                -- print(server,type(config))

                if (config ~= nil and (config == true or type(config)=="table")) then
                    -- 先注册配置再启用：enable 时若缓冲区已存在，会立即用默认配置启动客户端
                    if (type(config)=="table") then
                        config.capabilities = require('blink.cmp').get_lsp_capabilities(config.capabilities)
                        vim.lsp.config(server,config)
                    end

                    vim.lsp.enable(server)
                end
                -- passing config.capabilities to blink.cmp merges with the capabilities in your
                -- `opts[server].capabilities, if you've defined it
            end
            --[[
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            -- lua
			vim.lsp.enable("lua_ls")
            vim.lsp.config("lua_ls", {
                capabilities = capabilities
            })
            --require'lspconfig'.lua_ls.setup{}

            -- golang
			vim.lsp.enable("gopls")
            vim.lsp.config("gopls", {
                capabilities = capabilities
            })

            -- python
			vim.lsp.enable("pylsp")
            vim.lsp.config("pylsp", {
                capabilities = capabilities
            })
			vim.lsp.enable("ruff")
        ]]
		end,
	},
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		dependencies = {
			--"nvim-treesitter/nvim-treesitter", -- optional
            "nvim-tree/nvim-web-devicons", -- optional
			-- "neovim/nvim-lspconfig",
		},
		config = function()
            require("lspsaga").setup({
                lightbulb = {   -- 告警灯泡提示，由nvim的sign-column功能提供
                    enable = true,            -- 是否启用               
                    virtual_text = true,   -- 是否展示告警灯泡到行末的virtual text
                    sign = false    -- 是否告警灯泡到sign-column行
                },
                --signature_help = {
                --    bind = true,        -- 自动绑定快捷键
                --    handler_opts = {
                --        border = 'single' -- 窗口边框
                --    }
                --}
            })
            local bufnr = false
            require("config.keybindings").mapLsp(bufnr)
		end,
	},
}
