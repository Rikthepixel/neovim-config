--- @module "lazy"
---@type LazyPluginSpec[]
return {
	-- Should always be installed but doesn't need to be loaded eagerly
	{ "nvim-lua/plenary.nvim" },

	{
		"m4xshen/hardtime.nvim",
		lazy = false,
		dependencies = { "MunifTanjim/nui.nvim" },
		opts = {},
	},
	{
		"kiyoon/jupynium.nvim",
		build = "pip install --user .",
		ft = { "python" },
		cmd = { "JupyniumStartAndAttachToServer" },
		opts = {
            jupyter_command  = { "python", "-m", "jupyter" },
            python_host = 'python',
            auto_start_server = {
                enable = true
            }
        },
	},
}