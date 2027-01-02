return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	opts = {
		formatters_by_ft = {
			c = { "clang_format" },
			cpp = { "clang_format" },
			cmake = { "cmake_format" },
			lua = { "stylua" },
			rust = { "rustfmt" },
			sh = { "shfmt" },
			ps1 = { lsp_format = "prefer" },
		},

		default_format_opts = {
			lsp_format = "fallback",
		},

		notify_on_error = true,
		notify_no_formatters = true,
	},
}
