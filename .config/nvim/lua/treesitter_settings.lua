-- nvim-treesitter (main branch) only installs parsers and queries; highlighting is Neovim's own,
-- started per buffer below. Building parsers needs the tree-sitter CLI and a C compiler
-- (both in configuration.nix).
local languages = {
	"bash",
	"c",
	"css",
	"go",
	"graphql",
	"html",
	"javascript",
	"json",
	"lua",
	"markdown",
	"markdown_inline",
	"nix",
	"python",
	"rust",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
	"zig",
}

-- a no-op for parsers already installed; runs in the background
if vim.fn.executable("tree-sitter") == 1 then
	require("nvim-treesitter").install(languages)
end

-- highlight with treesitter wherever a parser is installed; other filetypes keep regex syntax
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
