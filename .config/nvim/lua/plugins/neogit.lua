return {
	{
		"NeogitOrg/neogit",
		cmd = { "Neogit" },
    --stylua: ignore
		keys = {
			{ "gn", function() require("neogit").open({ kind = "auto" }) end },
		},
		config = function()
			local neogit = require("neogit")

			neogit.setup({
				graph_style = "kitty",
				signs = {
					hunk = { "", "" },
					item = { "", "" },
					section = { "", "" },
				},
				disable_insert_on_commit = true,
				commit_editor = {
					staged_diff_split_kind = "auto",
					spell_check = false,
				},
				sections = {
					recent = {
            folded = false,
						hidden = false,
					},
				},
			})

			-- Scope the log palette to its window; never change Special globally.
			local function set_log_colors()
				for _, win in ipairs(vim.api.nvim_list_wins()) do
					local buf = vim.api.nvim_win_get_buf(win)
					if vim.bo[buf].filetype == "NeogitLogView" then
						local ns = vim.api.nvim_get_hl_ns({ winid = win })
						if ns > 0 then
							local date_color = vim.api.nvim_get_hl(0, { name = "NeogitLogDate", link = false })
							vim.api.nvim_set_hl(ns, "Special", { fg = date_color.fg })
							local normal = vim.api.nvim_get_hl(0, { name = "NeogitNormal", link = false })
							normal.fg = vim.api.nvim_get_hl(0, { name = "NeogitLogMessage", link = false }).fg
							vim.api.nvim_set_hl(ns, "Normal", normal)
						end
					end
				end
			end

			vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter", "ColorScheme" }, {
				group = vim.api.nvim_create_augroup("NeogitLogDateColor", { clear = true }),
				callback = function()
					vim.schedule(set_log_colors)
				end,
			})
		end,
	},
}
