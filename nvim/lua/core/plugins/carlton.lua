return {
	"AranBorkum/carlton.nvim",
	dev = true,
	config = function()
		require("carlton").setup({
			enabled = false, -- start playing right away
			volume = 0.6, -- 0.0 .. 1.0
			min_interval_ms = 90, -- ignore keys faster than this
			modes = { "i" }, -- modes to play in; { "*" } for all modes
			loop = true, -- loop the riff forever
		})
	end,
}
