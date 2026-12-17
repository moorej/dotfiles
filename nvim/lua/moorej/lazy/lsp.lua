return {
	"williamboman/mason-lspconfig.nvim",

	dependencies = {
		"williamboman/mason.nvim",
		"neovim/nvim-lspconfig",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/nvim-cmp",
		"L3MON4D3/LuaSnip",
	},

	config = function()
		-- ThePrimeagen Keymaps YMMV
		vim.keymap.set("n", "gd", function()
			vim.lsp.buf.definition()
		end, { desc = "Jump to the definition" })

		vim.keymap.set("n", "K", function()
			vim.lsp.buf.hover()
		end, { desc = "Displays information about symbol" })

		vim.keymap.set("n", "<leader>vws", function()
			vim.lsp.buf.workspace_symbol()
		end, { desc = "List symbols in the current workspace" })

		vim.keymap.set("n", "<leader>vd", function()
			vim.diagnostic.open_float()
		end, { desc = "Show diagnostics in a floating window." })

		vim.keymap.set("n", "[d", function()
			vim.diagnostic.goto_prev()
		end, { desc = "Move to the previous diagnostic" })

		vim.keymap.set("n", "]d", function()
			vim.diagnostic.goto_next()
		end, { desc = "Move to the next diagnostic" })

		vim.keymap.set("n", "<leader>vca", function()
			vim.lsp.buf.code_action()
		end, { desc = "Show code actions" })

		vim.keymap.set("n", "<leader>vrr", function()
			vim.lsp.buf.references()
		end, { desc = "List references in quickfix" })

		vim.keymap.set("n", "<leader>vrn", function()
			vim.lsp.buf.rename()
		end, { desc = "Rename symbol" })

		vim.keymap.set("i", "<C-h>", function()
			vim.lsp.buf.signature_help()
		end, { desc = "Displays signature information" })

		-- Configure a server via `vim.lsp.config()` or `{after/}lsp/lua_ls.lua`
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					diagnostics = {
						globals = {
							"vim",
							"require",
						},
					},
				},
			},
		})

		require("mason").setup({
			pip = {
				install_args = { "--use-feature=truststore" },
			},
		})
		require("mason-lspconfig").setup()
	end,
}
