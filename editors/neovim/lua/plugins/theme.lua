return {
  {
    "patstockwell/vim-monokai-tasty",
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.vim_monokai_tasty_italic = 1
      vim.g.vim_monokai_tasty_machine_tint = 1
      vim.g.vim_monokai_tasty_highlight_active_window = 1

      vim.cmd.colorscheme("vim-monokai-tasty")
    end,
  },
}
