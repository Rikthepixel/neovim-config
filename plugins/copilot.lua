---@diagnostic disable: missing-fields
--- @module "lazy"
---@type LazyPluginSpec[]
return {
	{
		"zbirenbaum/copilot.lua",
		-- enabled = false,
		cmd = "Copilot",
		build = ":Copilot auth",
		event = "InsertEnter",

		--- @module "copilot"
		--- @type CopilotConfig
		opts = {
			debug = true,
			suggestion = { enabled = false },
			panel = { enabled = false },
			server_opts_overrides = {
				settings = {
					telemetry = { telemetryLevel = "off" },
					advanced = { inlineSuggestCount = 3 },
				},
			},
			workspace_folders = { "~/Documents/Repositories" },
			filetypes = { markdown = true },
		},
	},
	{
		"ravitemer/mcphub.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		build = "bundled_build.lua",
		cmd = { "MCPHub" },
		--- @module "mcphub"
		--- @type mcphub.Config
		opts = {
			use_bundled_binary = true, -- Use local `mcp-hub` binary
		},
	},
	{
		"olimorris/codecompanion.nvim",
		cmd = {
			"CodeCompanion",
			"CodeCompanionActions",
			"CodeCompanionChat",
			"CodeCompanionCmd",
		},
		opts = function()
			return {
				ignore_warnings = true,
				display = { chat = { show_token_count = false } },
				memory = { opts = { chat = { enabled = true } } },
				prompt_library = {
					markdown = {
						dirs = {
							vim.fn.getcwd() .. "/.prompts", -- Can be relative
							"~/.dotfiles/.config/prompts", -- Or absolute paths
						},
					},
				},
				interactions = {
					chat = {
						opts = {
							system_prompt = function(ctx)
								return ctx.default_system_prompt
									.. "\nUnless specified otherwise the user wants you to respond 80% of the way to ASD-STE100 (AeroSpace and Defense Industries Association of Europe, Simplified Technical English). You are allowed to use technical terms used in software engineering"
							end,
							context_management = {
								enabled = true,
								editing = {
									trigger = 0.65,
									exclude_tools = { "memory" },
									keep_cycles = 3,
								},
								compaction = {
									trigger = 0.85,
								},
							},
						},
					},
				},
				extensions = {
					mcphub = {
						callback = "mcphub.extensions.codecompanion",
						opts = {
							make_vars = false,
						},
					},
				},
				log_level = "DEBUG",
			}
		end,
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-lua/plenary.nvim",
			"ravitemer/mcphub.nvim",
		},
	},
}
