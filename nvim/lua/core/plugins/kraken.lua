return {
	"octoenergy/kraken.nvim",
	-- branch = "add-paste-import-statement-command",
	keys = {
		{
			"<leader>lt",
			"<cmd>KLocateTests<cr>",
			desc = "Locate test file(s)",
		},
	},
	cond = function()
		-- Repositories where this plugin should be enabled.
		-- Add repository (directory) names to this list as needed.
		local repos = {
			"kraken-core",
			"kraken-quick",
		}

		local cwd = vim.fn.getcwd()
		for _, repo in ipairs(repos) do
			-- Match the repo name as a path segment (avoids partial matches
			-- like "kraken-core-foo" unless intended).
			if cwd:find("/" .. vim.pesc(repo) .. "$") or cwd:find("/" .. vim.pesc(repo) .. "/") then
				return true
			end
		end
		return false
	end,
	lazy = false,
	opts = {
		commands = {
			locate_tests = {
				open_command = "lefta vsp",
			},
		},
	},
}
