return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local treesitter = require("nvim-treesitter")

      treesitter.setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      treesitter.install({
        "bash",
        "markdown",
        "markdown_inline",
        "ruby",
        "html",
        "css",
        "scss",
        "javascript",
        "java",
        "kotlin",
        "typescript",
        "tsx",
        "json",
        "lua",
        "go",
        "gomod",
        "gowork",
      })
    end,
  },
}
