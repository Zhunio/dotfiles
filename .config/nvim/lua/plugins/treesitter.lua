local function executable(bin)
	return vim.fn.executable(bin) == 1
end

return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	enabled = function()
		return executable("tree-sitter")
	end,
	config = function()
		local ensure_installed = {
			"bash",
			"css",
			"diff",
			"go",
			"gitcommit",
			"gitignore",
			"html",
			"java",
			"javascript",
			"json",
			"lua",
			"luadoc",
			"markdown",
			"markdown_inline",
			"python",
			"query",
			"regex",
			"sql",
			"terraform",
			"typescript",
			"vim",
			"vimdoc",
			"vue",
			"xml",
			"yaml",
		}
		local treesitter_filetypes = vim.list_extend(vim.deepcopy(ensure_installed), {
			"copilot-chat",
			"javascriptreact",
			"typescriptreact",
			"hcl",
		})

		local treesitter = require("nvim-treesitter")
		treesitter.setup({
			install_dir = vim.fn.stdpath("data") .. "/nvim-treesitter",
		})

		local installed = treesitter.get_installed("parsers")
		local missing = vim.tbl_filter(function(parser)
			return not vim.tbl_contains(installed, parser)
		end, ensure_installed)
		if #missing > 0 then
			treesitter.install(missing)
		end

		vim.treesitter.language.register("markdown", { "copilot-chat" })
		vim.treesitter.language.register("terraform", "hcl")

		vim.api.nvim_create_autocmd("FileType", {
			pattern = treesitter_filetypes,
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
