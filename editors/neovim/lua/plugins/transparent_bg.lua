
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        vim.cmd.colorscheme("tokyonight")
      end,
    },
  },
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat",
          "NvimTreeNormal",
          "NeoTreeNormal",
          "TelescopeNormal",
          "TelescopeBorder",
        },
        exclude_groups = {},
      })

      vim.cmd("TransparentEnable")
    end,
  },
}
