return {
	{
		"RRethy/base16-nvim",
		priority = 1000,
		config = function()
			require('base16-colorscheme').setup({
				base00 = '#19120d',
				base01 = '#19120d',
				base02 = '#757270',
				base03 = '#757270',
				base04 = '#262524',
				base05 = '#cfcbc8',
				base06 = '#cfcbc8',
				base07 = '#cfcbc8',
				base08 = '#c0463b',
				base09 = '#c0463b',
				base0A = '#a75c20',
				base0B = '#2e9718',
				base0C = '#b38d6f',
				base0D = '#a75c20',
				base0E = '#f4d3b8',
				base0F = '#f4d3b8',
			})

			vim.api.nvim_set_hl(0, 'Visual', {
				bg = '#757270',
				fg = '#cfcbc8',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Statusline', {
				bg = '#a75c20',
				fg = '#19120d',
			})
			vim.api.nvim_set_hl(0, 'LineNr', { fg = '#757270' })
			vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#b38d6f', bold = true })

			vim.api.nvim_set_hl(0, 'Statement', {
				fg = '#f4d3b8',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Keyword', { link = 'Statement' })
			vim.api.nvim_set_hl(0, 'Repeat', { link = 'Statement' })
			vim.api.nvim_set_hl(0, 'Conditional', { link = 'Statement' })

			vim.api.nvim_set_hl(0, 'Function', {
				fg = '#a75c20',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Macro', {
				fg = '#a75c20',
				italic = true
			})
			vim.api.nvim_set_hl(0, '@function.macro', { link = 'Macro' })

			vim.api.nvim_set_hl(0, 'Type', {
				fg = '#b38d6f',
				bold = true,
				italic = true
			})
			vim.api.nvim_set_hl(0, 'Structure', { link = 'Type' })

			vim.api.nvim_set_hl(0, 'String', {
				fg = '#2e9718',
				italic = true
			})

			vim.api.nvim_set_hl(0, 'Operator', { fg = '#262524' })
			vim.api.nvim_set_hl(0, 'Delimiter', { fg = '#262524' })
			vim.api.nvim_set_hl(0, '@punctuation.bracket', { link = 'Delimiter' })
			vim.api.nvim_set_hl(0, '@punctuation.delimiter', { link = 'Delimiter' })

			vim.api.nvim_set_hl(0, 'Comment', {
				fg = '#757270',
				italic = true
			})

			local current_file_path = vim.fn.stdpath("config") .. "/lua/plugins/dankcolors.lua"
			if not _G._matugen_theme_watcher then
				local uv = vim.uv or vim.loop
				_G._matugen_theme_watcher = uv.new_fs_event()
				_G._matugen_theme_watcher:start(current_file_path, {}, vim.schedule_wrap(function()
					local new_spec = dofile(current_file_path)
					if new_spec and new_spec[1] and new_spec[1].config then
						new_spec[1].config()
						print("Theme reload")
					end
				end))
			end
		end
	}
}
