-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  checker = { enabled = false },
  {
      rtp = {
	"netrw",
	"netrwPlugin",
      },
  }
})

require("mason").setup()

require('bufferline').setup {
    options = {
        -- Display buffers, not tabs
        mode = "buffers",
        -- Enable LSP diagnostics in the buffer line
        diagnostics = "nvim_lsp",
        -- Reserve space for nvim-tree
        offsets = {
            {
                filetype = "NvimTree",
                text = "File Explorer",
                text_align = "left"
            }
        },
        -- Custom icons and separators
        buffer_close_icon = 'x',
        modified_icon = '●',
        close_icon = '',
        left_trunc_marker = '',
        right_trunc_marker = '',
        separator_style = "slant",
        -- Enable buffer icons and close icons
        show_buffer_icons = true,
        show_buffer_close_icons = true,
        show_close_icon = true,
        -- Persist buffer sort order
        persist_buffer_sort = true,
        -- Sort buffers by insertion after current
        sort_by = 'insert_after_current'
    }
}
