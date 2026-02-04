return {
	{
		"RRethy/base16-nvim",
		priority = 1000,
		config = function()
			require('base16-colorscheme').setup({
				base00 = '#19120d',
				base01 = '#19120d',
				base02 = '#2e2e2e',
				base03 = '#2e2e2e',
				base04 = '#1a1a1a',
				base05 = '#1a1a1a',
				base06 = '#1a1a1a',
				base07 = '#1a1a1a',
				base08 = '#a52053',
				base09 = '#a52053',
				base0A = '#a6581d',
				base0B = '#438c13',
				base0C = '#ffef59',
				base0D = '#a6581d',
				base0E = '#ff6e3f',
				base0F = '#ff6e3f',
			})

			vim.api.nvim_set_hl(0, 'Visual', {
				bg = '#2e2e2e',
				fg = '#1a1a1a',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Statusline', {
				bg = '#a6581d',
				fg = '#19120d',
			})
			vim.api.nvim_set_hl(0, 'LineNr', { fg = '#2e2e2e' })
			vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#ffef59', bold = true })

			vim.api.nvim_set_hl(0, 'Statement', {
				fg = '#ff6e3f',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Keyword', { link = 'Statement' })
			vim.api.nvim_set_hl(0, 'Repeat', { link = 'Statement' })
			vim.api.nvim_set_hl(0, 'Conditional', { link = 'Statement' })

			vim.api.nvim_set_hl(0, 'Function', {
				fg = '#a6581d',
				bold = true
			})
			vim.api.nvim_set_hl(0, 'Macro', {
				fg = '#a6581d',
				italic = true
			})
			vim.api.nvim_set_hl(0, '@function.macro', { link = 'Macro' })

			vim.api.nvim_set_hl(0, 'Type', {
				fg = '#ffef59',
				bold = true,
				italic = true
			})
			vim.api.nvim_set_hl(0, 'Structure', { link = 'Type' })

			vim.api.nvim_set_hl(0, 'String', {
				fg = '#438c13',
				italic = true
			})

			vim.api.nvim_set_hl(0, 'Operator', { fg = '#1a1a1a' })
			vim.api.nvim_set_hl(0, 'Delimiter', { fg = '#1a1a1a' })
			vim.api.nvim_set_hl(0, '@punctuation.bracket', { link = 'Delimiter' })
			vim.api.nvim_set_hl(0, '@punctuation.delimiter', { link = 'Delimiter' })

			vim.api.nvim_set_hl(0, 'Comment', {
				fg = '#2e2e2e',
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
