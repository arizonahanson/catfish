-- neovim configuration lua file
vim.wo.number = true
vim.bo.tabstop = 4
vim.bo.shiftwidth = 4
vim.bo.softtabstop = 4
-- plugins
vim.pack.add {
		{
			src = "https://github.com/catppuccin/nvim",
			name = "catppuccin"
		},
		'https://github.com/milanglacier/minuet-ai.nvim',
}
-- minuet setup
require('minuet').setup {
	provider = 'openai_fim_compatible',
	n_completions = 1,
	context_window = 1024,
	context_ratio = 0.66,
	provider_options = {
		openai_fim_compatible = {
			api_key = 'TERM',
			name = 'local',
			end_point = 'http://10.0.1.1:1234/v1/completions',
			model = 'qwen2.5-coder-3b',
			stream = true,
			optional = {
				max_tokens = 256,
				top_p = 0.9,
				stop = { '\n\n' },
			},
		},
	},
    virtualtext = {
        auto_trigger_ft = { '*' },
        keymap = {
            -- accept all
            accept = '<A-k>',
            -- accept line
            accept_line = '<A-e>',
            -- accept word
            accept_word = '<A-w>',
            -- accept n lines (prompts for number)
            accept_n_lines = '<A-n>',
            -- Cycle to prev completion item, or manually invoke completion
            prev = '<A-[>',
            -- Cycle to next completion item, or manually invoke completion
            next = '<A-]>',
        },
    },
	template = {
		prompt = function(context_before_cursor, context_after_cursor, _)
			return '<|fim_prefix|>'
				.. context_before_cursor
				.. '<|fim_suffix|>'
				.. context_after_cursor
				.. '<|fim_middle|>'
		end,
		suffix = false,
	},
}
-- colorscheme
vim.cmd.colorscheme "catppuccin-mocha"
