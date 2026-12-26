return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.setup({})
		local languages = {
			"bash",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"json",
			"yaml",
			"toml",
			"markdown",
			"markdown_inline",
			"regex",
			"nix",
			"python",
			"javascript",
			"typescript",
		}
		ts.install(languages)

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
			callback = function(ev)
				local lang = vim.treesitter.language.get_lang(ev.match)
				if not vim.tbl_contains(languages, lang) or not vim.treesitter.language.add(lang) then
					return
				end
				vim.treesitter.start(ev.buf, lang)
				if vim.treesitter.query.get(lang, "indents") then
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
				if vim.treesitter.select then
					local function select_node(target)
						return function()
							vim.treesitter.select(target, vim.v.count1)
						end
					end
					vim.keymap.set(
						{ "n", "x" },
						"<C-Space>",
						select_node("parent"),
						{ buffer = ev.buf, desc = "Expand selection" }
					)
					vim.keymap.set(
						"x",
						"<M-Space>",
						select_node("child"),
						{ buffer = ev.buf, desc = "Shrink selection" }
					)
				end
			end,
		})
	end,
}
