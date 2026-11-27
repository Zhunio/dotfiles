return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				theme = "tokyonight",
			},
		},
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			local colors = require("tokyonight.colors")
			local util = require("tokyonight.util")

			colors.styles.nightowl = function()
				---@type Palette
				local storm = vim.deepcopy(util.mod("tokyonight.colors.storm"))

				storm.bg = "#011627"
				storm.bg_dark = storm.bg

				storm.bg_highlight = "#021320"

				return storm
			end

			require("tokyonight").setup({
				style = "nightowl",
				on_highlights = function(hl, colors)
					hl.NeogitBranchHead = { fg = colors.red, bg = util.blend(colors.red, 0.18, colors.bg), bold = true }
					hl.NeogitBranch = { fg = colors.orange, bg = util.blend(colors.orange, 0.18, colors.bg), bold = true }
					hl.NeogitRemote = { fg = colors.orange, bg = util.blend(colors.orange, 0.18, colors.bg), bold = true }
					hl.NeogitGraphAuthor = { fg = colors.fg_dark, bold = true }
					hl.NeogitObjectId = { fg = colors.yellow, bold = true, italic = false }
					hl.NeogitLogDate = { fg = colors.dark5 }
					hl.NeogitLogMessage = { fg = colors.fg }
					for _, name in ipairs({ "Red", "Yellow", "Blue", "Purple", "Cyan", "Green", "White", "Gray" }) do
						hl["NeogitGraph" .. name] = { fg = "green1", bold = false }
						hl["NeogitGraphBold" .. name] = { fg = "green1", bold = false }
					end
				end,
				---@param c ColorScheme
				on_colors = function(c)
					c.diff.add = "#002800" -- delta plus-style
					c.diff.delete = "#3f0001" -- delta minus-style
					c.diff.change = "#002800" -- delta changed/new side matches plus-style
					c.diff.text = "#006000" -- delta plus-emph-style

					c.git.add = c.green -- gitsigns|diffview: added fg
					c.git.delete = c.red1 -- gitsigns|diffview: deleted fg
					c.git.change = c.blue -- gitsigns|diffview: changed fg
				end,
			})
			vim.cmd.colorscheme("tokyonight")
		end,
	},
}
