return {
	"nickjvandyke/opencode.nvim",
	event = "VeryLazy",
	version = "*",
	config = function()
		vim.g.opencode_opts = {
			ask = { win = { position = "float", width = 0.4 } },
		}

		local map = vim.keymap.set
		map({ "n", "x" }, "<leader>oa", function()
			require("opencode").ask("@this: ")
		end, { desc = "OpenCode [A]sk" })
		map({ "n", "x" }, "<leader>os", function()
			require("opencode").select()
		end, { desc = "OpenCode [S]elect" })
		map({ "n", "x" }, "go", function()
			return require("opencode").operator("@this ")
		end, { desc = "OpenCode append range", expr = true })
		map("n", "goo", function()
			return require("opencode").operator("@this ") .. "_"
		end, { desc = "OpenCode append line", expr = true })
		map("n", "<leader>oc", function()
			require("opencode").command("prompt.clear")
		end, { desc = "OpenCode [C]lear prompt" })
		map("n", "<leader>on", function()
			require("opencode").command("session.new")
		end, { desc = "OpenCode [N]ew session" })
		map("n", "<leader>ore", "<cmd>checktime<cr>", { desc = "Check for external edits" })
	end,
}
