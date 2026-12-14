--- @module "lazy"
--- @type LazyPluginSpec[]
return {
	{
		"folke/todo-comments.nvim",
		event = "BufEnter",
		--- @module "todo-comments"
		--- @type TodoOptions
		--- @diagnostic disable-next-line: missing-fields
		opts = { signs = false },
	},
	{
		"nvim-treesitter/nvim-treesitter",
		-- event = "BufEnter",
		lazy = false,
		branch = "main",

		build = ":TSUpdate",
		--- @type TSConfig
		opts = {},
		init = function()
			vim.api.nvim_create_autocmd("FileType", {
				callback = function()
					pcall(vim.treesitter.start)
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					local treesitter = require("nvim-treesitter")
					local filetype = vim.bo.filetype

					if not vim.tbl_contains(treesitter.get_available(), filetype) then
						return
					end

					treesitter.install({ filetype })
				end,
			})
		end,
		config = function()
			local ensure_installed = {
				"html",
				"css",
				"lua",
				"luadoc",
				"vim",
				"vimdoc",
				"rust",
				"php",
				"phpdoc",
				"blade",
				"c",
				"c_sharp",
				"yaml",
				"json",
				"toml",
				"python",
				"gdscript",
				"tsx",
				"typescript",
				"javascript",
				"jsdoc",
				"astro",
				"svelte",
				"markdown",
				"markdown_inline",
				"gitattributes",
				"gitignore",
				"caddy",
				"ssh_config",
				"dockerfile",
				"terraform",
			}

			local treesitter = require("nvim-treesitter")

			treesitter.setup()
			treesitter.install(ensure_installed)
		end,
	},
	{
		"jxnblk/vim-mdx-js",
		ft = "markdown.mdx",
	},
	{
		"isobit/vim-caddyfile",
		ft = { "Caddyfile" },
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "codecompanion" },
	},
}