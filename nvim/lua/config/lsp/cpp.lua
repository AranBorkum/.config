---@type ToolingConfig
return {
	formatters = {},
	linters = {},
	debuggers = {},
	lsp_servers = {
		{
			name = "clangd",
			settings = {
				filetypes = { "c", "cpp", "objc", "objcpp", "h", "hpp" },
				root_markers = {
					"compile_commands.json",
					".git",
				},
			},
		},
	},
}
