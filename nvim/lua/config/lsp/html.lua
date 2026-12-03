---@type ToolingConfig
return {
	formatters = {},
	linters = {},
	debuggers = {},
	lsp_servers = {
		{
			name = "html",
			settings = {
				filetypes = { "html", "htmldjango" },
			},
		},
	},
}
