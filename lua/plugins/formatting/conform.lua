return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({
					async = true,
					lsp_format = "fallback",
				})
			end,
			desc = "[C]ode [F]ormat",
		},
	},

	opts = {
		notify_on_error = true,

		format_on_save = {
			timeout_ms = 1000,
			lsp_format = "fallback",
		},

		formatters_by_ft = {
			lua = { "stylua" },
			nix = { "nixfmt" },
			kdl = { "kdlfmt" },

			c = { "clang-format" },
			cpp = { "clang-format" },

			python = { "ruff_organize_imports", "ruff_format" },

			javascript = { "prettierd", "prettier", stop_after_first = true },
			typescript = { "prettierd", "prettier", stop_after_first = true },

			sh = { "shfmt" },
			bash = { "shfmt" },
		},
	},
}
