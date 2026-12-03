-- ~/.config/nvim/lua/plugins/colorscheme.lua
return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000, -- load before all other start plugins
    config = function()
      require("gruvbox").setup({
        contrast = "hard", -- can be "hard", "soft" or empty string
        transparent_mode = true,
      })
      vim.o.background = "dark" -- or "light"
      vim.cmd.colorscheme("gruvbox")
    end,
  },
}
