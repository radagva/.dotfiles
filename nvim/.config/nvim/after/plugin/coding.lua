require("mason").setup({
	ensure_installed = { "http", "c", "css-lsp" },
	ui = {
		border = "rounded",
	},
})

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettierd" },
		javascriptreact = { "prettierd" },
		typescript = { "prettierd", "biome" },
		typescriptreact = { "prettierd", "biome" },
		astro = { "prettierd" },
		css = { "prettierd" },
		html = { "prettierd", "biome" },
		htmlangular = { "prettierd", "biome" },
		json = { "prettierd" },
		yaml = { "prettierd" },
		markdown = { "prettierd" },
		python = { "ruff_format", "ruff_fix", "isort" },
		dart = { "dart_format" },
		swift = { "swift_format" },
	},
	notify_on_error = false,
	format_on_save = function(bufnr)
		return {
			timeout_ms = 3000,
			lsp_format = "never",
		}
	end,
})

require("nvim-treesitter").setup({
	modules = {},
	ensure_installed = {
		"lua",
		"go",
		"bash",
		"html",
		"css",
		"typescript",
		"tsx",
		"http",
		"sql",
		"json",
		"yaml",
		"toml",
		"c",
		"markdown",
	},
	sync_install = false,
	auto_install = true,
	ignore_install = { "some_parser" },
	highlight = {
		enable = true,
		disable = { "help" },
		additional_vim_regex_highlighting = false,
	},
	indent = { enable = true },
	incremental_selection = { enable = true },
	textobjects = { enable = true },
})

require("blink.cmp").setup({
	keymap = { preset = "default" },
	appearance = {
		nerd_font_variant = "mono",
	},
	completion = {
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 500,
			window = {
				border = "rounded",
			},
		},
		menu = {
			border = "rounded",
			draw = {
				columns = {
					{ "kind_icon", "label", gap = 1 },
					{ "kind" },
				},
			},
		},
	},
	sources = {
		default = { "lsp", "path" },
		per_filetype = {
			sql = { "dadbod" },
		},
		providers = {
			dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
			path = {
				enabled = function()
					return vim.bo.filetype ~= "copilot-chat"
				end,
			},
		},
	},
	fuzzy = { implementation = "lua" },
})

vim.filetype.add({ extension = { ["http"] = "http", } })

require("flutter-tools").setup({
	debugger = {
		enabled = true,
		run_via_dap = true,
	},
	-- debugger = {
	-- 	register_configurations = function()
	-- 		require("dap.ext.vscode").load_launchjs()
	-- 	end,
	-- },
	decorations = {
		statusline = {
			-- set to true to be able use the 'flutter_tools_decorations.app_version' in your statusline
			-- this will show the current version of the flutter app from the pubspec.yaml file
			app_version = true,
			-- set to true to be able use the 'flutter_tools_decorations.device' in your statusline
			-- this will show the currently running device if an application was started with a specific
			-- device
			device = true,
			-- set to true to be able use the 'flutter_tools_decorations.project_config' in your statusline
			-- this will show the currently selected project configuration
			project_config = false,
		},
	},
	widget_guides = {
		enabled = true,
	},
	dev_log = {
		open_cmd = "botright split",
	},
	lsp = {
		on_attach = function()
			vim.lsp.inlay_hint.enable(false)
			local map = vim.keymap.set

			map("n", "<leader>cf", "<Nop>", { desc = "Flutter" })

			map("n", "<leader>cff", function()
				vim.keymap.set("n", "<space>cf", function()
					vim.lsp.buf.format({ async = true })
				end, { desc = "Format file" })
			end, { desc = "Format file" })

			map("n", "<leader>cfr", ":FlutterRestart<cr>", { desc = "Flutter restart", silent = true })
			map("n", "<leader>cfd", ":FlutterDebug<cr>", { desc = "Flutter debug", silent = true })
			map("n", "<leader>cfx", ":FlutterRun<cr>", { desc = "Flutter run", silent = true })
			map("n", "<leader>cflt", ":FlutterLogToggle<cr>", { desc = "Flutter log toggle", silent = true })
			map("n", "<leader>cflc", ":FlutterLogClear<cr>", { desc = "Flutter log clear", silent = true })
			map("n", "<leader>cft", ":FlutterDevTools<cr>", { desc = "Flutter dev tools", silent = true })
			map("n", "<leader>cfo", ":FlutterOutlineToggle<cr>", { desc = "Flutter outline toggle", silent = true })
		end,
	},
})

require("tsc").setup({
	use_trouble_qflist = true,
})

require("nvim-ts-autotag").setup({
	opts = {
		enable_close = true, -- Auto close tags
		enable_rename = true, -- Auto rename pairs of tags
		enable_close_on_slash = false, -- Auto close on trailing </
	},
	per_filetype = {
		["html"] = {
			enable_close = false,
		},
	},
})
