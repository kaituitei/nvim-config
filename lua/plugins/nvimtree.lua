return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup({
      -- Optional: Configure filters, view, etc.
      filters = {
        dotfiles = true, -- Show hidden files
      },
    })
  end,
}   
