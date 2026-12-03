---@type ToolingConfig
return {
	formatters = { "ruff" },
	linters = {},
	debuggers = { "debugpy" },
	lsp_servers = {
		{
			name = "zuban",
			settings = {
				cmd_env = { VIRTUAL_ENV = ".venv" },
				on_attach = function(client)
					client.server_capabilities.documentFormattingProvider = false
					client.server_capabilities.documentRangeFormattingProvider = false
					client.server_capabilities.referencesProvider = false
					client.server_capabilities.renameProvider = false
				end,
			},
		},
		{
			name = "ty",
			settings = {
				cmd_env = { VIRTUAL_ENV = ".venv" },
				handlers = {
					-- ty is used for references and renaming only; zuban does the type checking.
					["textDocument/publishDiagnostics"] = function() end,
					["client/registerCapability"] = function(err, result, ctx)
						result.registrations = vim.tbl_filter(function(reg)
							return reg.method ~= "textDocument/diagnostic"
						end, result.registrations)
						return vim.lsp.handlers["client/registerCapability"](err, result, ctx)
					end,
				},
				on_attach = function(client)
					client.server_capabilities = {
						textDocumentSync = client.server_capabilities.textDocumentSync,
						referencesProvider = true,
						renameProvider = true,
					}
				end,
			},
		},
		{
			name = "ruff",
			settings = {
				cmd_env = { VIRTUAL_ENV = ".venv" },
				init_options = {
					settings = {
						format = { enable = true },
					},
				},
				on_attach = function(client)
					client.server_capabilities.completionProvider = nil
					client.server_capabilities.hoverProvider = false
				end,
			},
		},
	},
}
