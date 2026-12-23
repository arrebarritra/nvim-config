local overrides = require("configs.overrides")

return {
	{
		"neovim/nvim-lspconfig",
		config = function()
			require("configs.lsp")
		end,
	},

	-- override existing NvChad's plugins
	{
		"williamboman/mason.nvim",
		opts = overrides.mason,
	},

	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = { "neovim-treesitter/treesitter-parser-registry" },
		lazy = false,
		build = ":TSUpdate",
		opts = overrides.treesitter,
	},

	{
		"nvim-treesitter/nvim-treesitter-context",
		dependencies = "nvim-treesitter/nvim-treesitter",
		lazy = false,
	},

	{
		"nvim-tree/nvim-tree.lua",
		opts = overrides.nvimtree,
	},

	{
		"rcarriga/nvim-notify",
		config = function(_, opts)
			local notify = require("notify")
			notify.setup(opts)
			vim.notify = notify
		end,
		lazy = false,
	},

	{
		"nvim-telescope/telescope.nvim",
		opts = overrides.telescope,
		dependencies = {
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install",
				lazy = false,
				config = function()
					require("telescope").load_extension("fzf")
				end,
			},
			"nvim-lua/plenary.nvim",
		},
	},

	{
		"hrsh7th/nvim-cmp",
		opts = function(_, opts)
			opts = vim.tbl_deep_extend("force", opts, overrides.cmp)
			opts.sorting = opts.sorting or {}
			opts.sorting.comparators = opts.sorting.comparators or {}
			table.insert(opts.sorting.comparators, 1, require("clangd_extensions.cmp_scores"))
			return opts
		end,
	},

	{
		"stevearc/conform.nvim",
		event = "BufWritePre", -- required for format on save
		opts = overrides.conform,
	},

	-- Additional plugins

	-- escape using key combo (currently set to jk)
	{
		"max397574/better-escape.nvim",
		config = function()
			require("better_escape").setup()
		end,
		lazy = false,
	},

	{
		"mfussenegger/nvim-dap",
		config = function()
			require("configs.dap")
		end,
		lazy = false,
	},

	{
		"Weissle/persistent-breakpoints.nvim",
		opts = {
			load_breakpoints_event = "BufReadPost",
		},
		dependencies = { "mfussenegger/nvim-dap" },
		lazy = false,
	},

	{
		"rcarriga/nvim-dap-ui",
		config = function()
			require("dapui").setup()
		end,
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	},

	{
		"theHamsta/nvim-dap-virtual-text",
		config = function()
			require("nvim-dap-virtual-text").setup()
		end,
		dependencies = { "mfussenegger/nvim-dap", "nvim-dap-ui" },
	},

	{
		"mfussenegger/nvim-dap-python",
	},

	{
		"jay-babu/mason-nvim-dap.nvim",
		opts = overrides.masonnvimdap,
		lazy = false,
		dependencies = { "mfussenegger/nvim-dap", "williamboman/mason.nvim" },
	},

	-- better bdelete, close buffers without closing windows
	{
		"ojroques/nvim-bufdel",
		lazy = false,
	},

	{
		-- Setup happens in configs/server-settings/clangd.lua
		"p00f/clangd_extensions.nvim",
		lazy = true,
	},

	{
		"Civitasv/cmake-tools.nvim",
		dependencies = { "nvim-lua/plenary.nvim", "stevearc/overseer.nvim", "akinsho/toggleterm.nvim" },
		lazy = false,
		opts = {
			cmake_notifications = {
				runner = { enabled = false },
				executor = { enabled = false }, -- Stops raw stdout spam during builds
			},
			cmake_compile_commands_options = {
				action = "lsp", -- available options: soft_link, copy, lsp, none
			},
			cmake_executor = { -- executor to use
				name = "overseer", -- name of the executor
				opts = {
					new_task_opts = {
						strategy = "jobstart",
					},
					on_new_task = function(task)
						local env = vim.fn.environ()
						env.CMAKE_BUILD_PARALLEL_LEVEL = env.CMAKE_BUILD_PARALLEL_LEVEL or "8"
						task.env = vim.tbl_extend("force", task.env or {}, env)

						local notif_id = nil
						task:subscribe("on_output", function(_, lines)
							for _, line in ipairs(lines) do
								local normalised = line:gsub("\27%[K", "\n"):gsub("\r", "\n")
								normalised = normalised:sub(0, math.min(128, normalised:len()))
								for subline in normalised:gmatch("[^\n]+") do
									local clean = subline:gsub("\27%[[0-9;]*[a-zA-Z]", "")
									local progress = clean:match("^(%[%s*%d+[/%%]%d*%] .+)$")
									if progress then
										notif_id = vim.notify(progress, vim.log.levels.INFO, {
											title = "cmake-tools.nvim",
											replace = notif_id,
											hide_from_history = true,
											on_close = function()
												notif_id = nil
											end,
										})
									end
								end
							end
						end)
					end,
				},
			},
			cmake_dap_configuration = {},
		},
	},

	-- git stuff
	{
		"NeogitOrg/neogit",
		lazy = true,
		dependencies = {
			"nvim-lua/plenary.nvim", -- required
			"sindrets/diffview.nvim", -- optional - Diff integration
			"nvim-telescope/telescope.nvim", -- optional
		},
		cmd = "Neogit",
		keys = {
			{ "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
		},
	},

	{
		"danymat/neogen",
		config = true,
		lazy = false,
		-- Uncomment next line if you want to follow only stable versions
		-- version = "*"
	},

	{
		"rmagatti/auto-session",
		lazy = false,

		---enables autocomplete for opts
		---@module "auto-session"
		---@type AutoSession.Config
		opts = {
			suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
			-- log_level = 'debug',
		},
	},

	{
		"meanderingprogrammer/render-markdown.nvim",
		lazy = false,
	},

	-- To make a plugin not be loaded
	-- {
	--   "NvChad/nvim-colorizer.lua",
	--   enabled = false
	-- },

	-- All NvChad plugins are lazy-loaded by default
	-- For a plugin to be loaded, you will need to set either `ft`, `cmd`, `keys`, `event`, or set `lazy = false`
	-- If you want a plugin to load on startup, add `lazy = false` to a plugin spec, for example
	-- {
	--   "mg979/vim-visual-multi",
	--   lazy = false,
	-- }
}
