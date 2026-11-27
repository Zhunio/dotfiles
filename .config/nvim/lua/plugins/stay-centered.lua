return {
	{
		"arnamak/stay-centered.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			skip_filetypes = { "neo-tree", "copilot-chat" },
		},
	},
}
