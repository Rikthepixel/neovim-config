local excluded_filetypes = {
	"gitcommit",
	"harpoon",
	"NvimTree",
	"snacks_dashboard",
}

--- @module "lazy"
--- @type LazyPluginSpec[]
return {
	{
		"okuuva/auto-save.nvim",
		version = "^1.0.0",
		cmd = "ASToggle",
		event = { "InsertLeave", "TextChanged" },

		opts = function()
			local group = vim.api.nvim_create_augroup("autosave", {})

			vim.api.nvim_create_autocmd("User", {
				pattern = "AutoSaveWritePost",
				group = group,
				callback = function(opts)
					if opts.data.saved_buffer ~= nil then
						local filename = vim.api.nvim_buf_get_name(opts.data.saved_buffer)
						filename = vim.fs.relpath(vim.fn.getcwd(), filename)
						vim.notify("AutoSave: saved " .. filename .. " at " .. vim.fn.strftime("%H:%M:%S"), vim.log.levels.INFO)
					end
				end,
			})

			return {
				condition = function(buf)
					return not vim.tbl_contains(excluded_filetypes, vim.fn.getbufvar(buf, "&filetype"))
				end,
			}
		end,
	},
	{
		"stevearc/conform.nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
			"williamboman/mason.nvim",
		},

		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>fd",
				function()
					require("conform").format({ async = true })
				end,
				mode = "",
				desc = "[F]ormat [D]ocument",
			},
		},
		init = function()
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
		end,
		opts = function()
			require("utils.mason").install_missing("prettierd", "stylua", "pint")
			--- @type conform.FiletypeFormatterInternal
			local js_like = { "standardjs", "prettierd", "prettier" }
			--- @type conform.FiletypeFormatterInternal
			local ts_like = { "standardts", "prettierd", "prettier" }

			---@module "conform"
			---@type conform.setupOpts
			return {
				notify_no_formatters = false,
				notify_on_error = false,
				default_format_opts = {
					stop_after_first = true,
					lsp_format = "fallback",
				},
				formatters = {
					standardts = require("fmt.standardts"),
					dotnet_fmt = require("fmt.dotnet_fmt"),
					caddy_fmt = require("fmt.caddy_fmt"),
				},
				formatters_by_ft = {
					lua = { "stylua" },
					php = { "pint" },
					javascript = js_like,
					javascriptreact = js_like,
					typescript = ts_like,
					typescriptreact = ts_like,
					svelte = ts_like,
					json = { "prettierd", "prettier" },
					yaml = { "prettierd", "prettier" },
					cs = { "dotnet_fmt" },
					terraform = { "terraform_fmt" },
					caddy = { "caddy_fmt" },
					_ = { "trim_whitespace" },
				},
				-- format_on_save = {
				-- 	timeout_ms = 3000,
				-- 	async = true,
				-- },
			}
		end,
	},
	{
		"numToStr/Comment.nvim",
		keys = {
			{
				"<leader>/",
				function()
					require("Comment.api").toggle.linewise.current()
				end,
				desc = "Toggle comment line",
			},
			{
				"<leader>/",
				"<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>",
				desc = "Toggle comment",
				mode = "v",
			},
		},
		opts = function()
			return {
				pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
			}
		end,
		dependencies = {
			{
				"JoosepAlviste/nvim-ts-context-commentstring",
				config = function()
					vim.g.skip_ts_context_commentstring_module = true
					require("ts_context_commentstring").setup({ enable_autocmd = false })
				end,
			},
		},
	},
}
