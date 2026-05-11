return {
	'nvim-treesitter/nvim-treesitter',
	build = ":TSUpdate",
	config = function()
	    local config = require("nvim-treesitter.config")
	    config.setup({
	    highlight = { enable = true },
	    indent = { enable = true },
	    autotage = { enable = true },
	    ensure_installed = {
		"lua",
		"vimdoc",
		"c",
	    },
	    auto_install = true, 
	    })
	end
}
